# Warehouse Receipt OCR Processing

## Purpose

Warehouse Receipt OCR extracts data from PDF and image attachments on a warehouse receipt. Foundry only extracts values. Business Central validates the result, asks the user for confirmation, updates the warehouse receipt header, retrieves source-document lines, and sets `Qty. to Receive`. The process never posts the warehouse receipt.

## Objects

| Object | Responsibility |
| --- | --- |
| `BET FN Warehouse Receipt OCR` (5581075) | Entry point `SendToOCR`: queues all requests, runs the header phase while the line batches are still extracted, commits, applies the lines, downloads the diagnostic JSON. |
| `BET FN Whse. Rcpt. OCR Client` (5581067) | Runs `prebuilt-layout` through AI Foundation once per attachment, builds one header request per attachment and line batches over the table rows, starts and pumps the background sessions, validates and converts the responses. |
| `BET FN Whse. Rcpt. OCR Prompt` (5581068) | `BuildHeaderRequest`, `BuildLineBatchRequest`: extraction instructions, evidence, and the JSON output schemas included in the system prompts. |
| `BET FN Whse. Rcpt. OCR Page` (5581070) | Background session per request (header or line batch): sends the request, validates the response, retries up to three times, stores response, warning, error, attempts, and duration in the buffer. |
| `BET FN Whse. Rcpt. OCR Buffer` (table 5581079) | Exchanges requests and responses between the OCR session and the request sessions; rows are deleted when the run ends and, after aborted runs, at the next run start when older than 24 hours. |
| `BET FN Whse. Rcpt. OCR Apply` (5581069) | `TryReadHeader`, `ApplyHeader`, `ApplyLines`: header values, purchase-order validation, source documents, line matching, printed-total check, over-receipt limit, quantities to receive. |
| AI Foundation provider | Model endpoint, deployment, Document Intelligence endpoint, and shared secret of the default provider, configured on the AI Foundation Provider Setups page. |

## Processing flow

The header (purchase orders, vendor shipment and invoice numbers, expected receipt date) is extracted with a small separate request and applied while the item lines are still extracted in parallel batches. The time the user spends in confirmation dialogs and the source-document retrieval therefore overlap with the line extraction.

1. Find PDF, PNG, JPG, and JPEG attachments for the warehouse receipt. Delete and commit buffer rows of aborted runs that are older than 24 hours.
2. Analyze every attachment once through the AI Foundation Document Intelligence API (`prebuilt-layout`).
3. Remove the Document Intelligence selection-mark tokens `:selected:` and `:unselected:` from all cell and line texts (they are not printed text; test 2026-10-28 returned size `XL :selected:`). Reduce every detected table to its page, column headers (rows with `kind = columnHeader`; a table without header rows inherits the headers of the previous table with the same column count), and non-empty data rows with the page of their cells (a table can continue on the next page). A table with at least 3 columns is an item table when Document Intelligence detected column headers for it, or when it has no headers but inherited the columns of the previous item table (continuation, even with one row on the last page), or when it has no headers and directly follows an item table (test 2026-10-30: a purchase order heading in the middle of page 5 split the item table into a headerless 8-column table; it was not an item table on an item-table page, so its 10 rows were lost without a coverage error). Label/value forms such as the `Bestellnr./Kred.-Nr.` block repeated on every page have no column headers and stay in the header evidence (test 2026-10-28: with a 5-row threshold this block was classified as item table on all 23 pages, caused coverage retries, removed `Kred.-Nr.` from the header evidence, and made the 2-row item table on the last page look like a non-item table, so its rows were lost). Only when no table of the attachment has detected column headers, a table needs at least 5 data rows. A table with a label column (at least two filled cells, more than half of them ending with `:` such as `Bestellnr.:`) is a form and never an item table, independent of the column headers detected by Document Intelligence. Every page with a row of an item table is an item-table page.
4. Queue one **header request** per attachment. Its evidence contains, per page, the text lines outside item tables (by Document Intelligence span offsets), all small tables, and the column headers, the last 3 rows, and all section heading rows (`headingRows`) of every item table, where printed totals and purchase order headings usually are.
5. Queue the **line batches**: all data rows of all item tables are numbered consecutively (row IDs) and split into batches. The batch size spreads the rows over the 5 parallel slots (`GetLineBatchSize`: rows / 5, at least 20, at most 100), so documents up to 500 rows run in one wave. A batch can span tables and pages; each table segment covers one page and carries its column headers. A data row with exactly one filled cell of at least 4 characters that is not only digits and punctuation is a section heading (for example `Purchase Order No.: 106048`). Each batch receives the last 2 section headings printed before its first row as `precedingHeadings`, because such a heading applies to all following rows, also those of later batches (test 2026-10-30: only the batch containing the heading returned the purchase order number). Other tables (header forms such as `Bestellnr./Kred.-Nr.`) are not part of the batches; they are in the header evidence. Every page without an item table gets one **page request** with its text lines and tables (no row coverage check).
6. Commit the buffer and start the background sessions, header requests first. Business Central runs at most 5 child sessions of a session at a time and queues the others (max. 100); the OCR session keeps at most 50 started but unfinished requests and starts more while it waits. A run only times out when no request finishes for 10 minutes.
7. Each request session tries up to 3 times (3 s, 6 s back-off; also covers HTTP 429 of the deployment). A line batch response must return every row ID of the batch either as `rowId` of an item or in `skippedRowIds`; otherwise the batch is retried. When rows are still missing after the last attempt, the last structurally valid response is kept with a warning.
8. Wait for the header requests only. Combine scalar header values across all documents; reject conflicting non-empty values. When no vendor shipment number is printed and all documents share exactly one delivery-note number (`documentNumber`), that number becomes the vendor shipment number, because the vendor's delivery-note number is the vendor shipment number in Business Central (test 2026-10-30: `Delivery No.: LS-106048-050-09` was returned as `documentNumber` and the field stayed empty). Collect unique purchase order numbers. A missing purchase order number is allowed at this point because the lines can still provide one.
9. Validate every purchase order against an open warehouse request for the receipt vendor, location, and currency, and validate the lengths and ISO date of the header values. Nothing has been written yet; a failure removes the run from the buffer.
10. Ask the user to confirm processing. Rejecting removes the run from the buffer, applies nothing, and still downloads the diagnostic JSON.
11. Retrieve source lines through `BET FN Warehouse Receipt Funcs.GetSourceDocument_FN` for every purchase order, set `Qty. to Receive` to 0 on all receipt lines, and write the available header values. **Commit**: the header and source lines persist; nothing can be received until the lines are applied.
12. Wait for all line requests. Ask once for confirmation when rows of any batch are still missing; rejecting stops processing without changing receipt quantities. Convert the positional line arrays into line objects with a source position (`file, page, table row`).
13. Retrieve source documents for purchase orders printed only in the lines and rewrite the header values afterwards (advice retrieval may overwrite the vendor shipment number). Stop when no purchase order is known at all.
14. Match every extracted line to exactly one warehouse receipt line and sum quantities per receipt line. When no line matches and the colour code contains a space (the model returned code and name such as `009 Rot`), the match is repeated with the first segment. When still no line matches, the size run is empty, and the size contains a space (merged columns such as `DG 40`), the match is repeated with the first segment as size run and the rest as size. A line without a purchase order number uses the purchase order when exactly one is known; otherwise it is matched across all purchase orders of the receipt and must still be unambiguous.
15. When every extracted header document prints a total quantity, compare the sum of the printed totals with the sum of all extracted line quantities and require explicit confirmation when they differ. Lines are not assigned to documents, so the check is skipped when any document has no printed total.
16. Collect all lines above the configured over-receipt maximum and ask once for all of them. When the delivered quantity is a whole number, the maximum is rounded down to a whole number (10 % on 5 pieces allows 5, not 5.5).
17. Set `Qty. to Receive` on every receipt line (0 for lines not on the delivery note).
18. Download the diagnostic JSON (`extraction.build` identifies the published code; `extraction.attachments[].tables` lists page, columns, rows, `hasColumnHeaders`, `isForm`, and `isItemTable` per detected table), also when the header check or the line phase fails (with `error`). The line phase runs through `Codeunit.Run` on the client and apply instances for that reason: `timings` (`requestsStarted`, `headerExtracted`, `headerApplyDuration` including dialogs, `linesExtracted`, `linesApplyDuration`, `total`), the header documents, the converted lines, and `extraction` with the layout duration and batch size per attachment, and per request its type, rows or page, attempts, duration, `attemptLog` (reason and duration of every retried attempt), warning, and response.

## Batch size and scaling

At most 5 requests run at the same time per OCR session. The model latency varies strongly between runs (test 2026-10-27, 215 rows in batches of 100: one 100-row batch took 34 s in one run and 9 s in the next; a batch that needed a second attempt took 54 s). The slowest batch determines the run time, so fixed batches of 100 rows left slots unused and made every retry expensive. With 5 batches of 43 rows the same document took 4 s per batch and 22 s in total, including layout analysis and header phase (test 2026-10-28). `GetLineBatchSize` now divides the rows of an attachment by the 5 slots (`MaxParallelRequests`), bounded by `MinLineBatchSize` (20) and `MaxLineBatchSize` (100); only documents above 500 rows run in several waves. Compare `timings.linesExtracted` and the request durations in the diagnostic JSON when changing the batch size. The tokens-per-minute quota of the model deployment must cover the parallel requests; HTTP 429 responses are retried by the request sessions.

The line batch output uses positional arrays instead of objects because the output length dominates the response time.

## Method map

| Codeunit | Method | Responsibility |
| --- | --- | --- |
| OCR | `SendToOCR` | Coordinates the run: queue requests, header phase, commit, line phase, diagnostic download. |
| Client | `StartRun`, `AddAttachment`, `StartRequests` | New run ID and stale-row cleanup, layout analysis, header request and line batches per attachment, commit and session start. |
| Client | `WaitForHeaders`, `WaitForLines`, `Cleanup` | Waits while pumping the session queue, reads and converts the results, removes the run from the buffer. |
| Client | `SendExtractionRequest`, `ValidateResponse`, `CheckRowCoverage` | Called by `BET FN Whse. Rcpt. OCR Page`: one model call, structural validation, row coverage of a line batch. |
| Client | `PrepareTables`, `BuildHeaderEvidence`, `AddTableRowBatches`, `AddPageRequests` | Reduces the layout result to tables, header evidence, numbered row batches, and page requests. |
| Client | `GetLineBatchSize`, `MaxParallelRequests`, `MinLineBatchSize`, `MaxLineBatchSize`, `MinItemTableRows`, `MinItemTableColumns`, `MaxQueuedSessions`, `StallTimeout` | Tuning constants for batching and session handling. |
| AI Foundation `AIF Document Intelligence` | `AnalyzeLayout` | Document Intelligence `prebuilt-layout` with bounded polling (max. 30 s); returns the layout result to the Fashion OCR client. |
| Prompt | `BuildHeaderRequest`, `BuildLineBatchRequest`, `GetLineColumns` | AI Foundation system/user prompts, output contracts, and the value order of the line arrays. |
| Apply | `TryReadHeader` | Merges header values across documents, collects unique purchase orders and printed totals, checks lengths, date, and purchase orders without writing. |
| Apply | `ApplyHeader` | Confirmation, source documents, `Qty. to Receive` reset, header values. |
| Apply | `ApplyLines`, `AddLinePurchaseOrders` | Source documents for purchase orders found only in the lines, then the line phase. |
| Apply | `BuildLineQuantities`, `AddLineQuantity`, `FindWarehouseReceiptLine` | Line matching and quantity plan. |
| Apply | `CheckPrintedTotalQuantity` | Printed totals versus extracted line sum. |
| Apply | `LimitOverReceiptQuantities`, `GetMaxOverReceiptQuantity` | One confirmation for all lines above the over-receipt maximum. |
| Apply | `SetQuantitiesToReceive`, `SetHeaderValues` | Writes the confirmed result. |

## Validation rules

- At least one purchase order number must be extracted from the header or the lines.
- Purchase order numbers must fit `Code[20]`; values are never silently truncated.
- Every purchase order must have a matching open, released warehouse request.
- Vendor shipment number is optional. When extracted, it must fit the target field.
- Vendor invoice number is optional. When extracted, it must fit `BET FN Vendor Invoice No`.
- Expected receipt date is optional. When extracted, it must be a valid `YYYY-MM-DD` value.
- Missing optional header values leave existing warehouse receipt values unchanged.
- Multiple attachments may repeat the same scalar value, but conflicting values stop processing.
- Header values and source lines are only applied after user confirmation.
- Every line batch must return every row ID as item or skipped row. Rows still missing after three attempts require explicit confirmation.
- `printedTotalQuantity` is nullable and may only contain an explicitly labelled total of the whole document or consignment. Page subtotals, page reconciliations, carry-forward totals, and ordered quantities are never used. When the printed totals of all documents differ from the extracted line sum, the user must explicitly confirm use of the line quantities; rejecting the prompt leaves receipt quantities at 0.
- Before receipt quantities are changed, OCR checks quantities above the outstanding quantity against the maximum calculated by the existing Fashion over-receipt setup.
- A single confirmation lists every affected line with item, colour, size run, size, delivery quantity, and maximum quantity. When accepted, OCR limits those lines to their maximum and continues. When rejected, processing stops and no receipt quantities are changed.
- The subsequent `Qty. to Receive` field validation remains authoritative and continues to execute the existing Fashion over- and under-receipt logic.

## Current field application

| Extraction field | Business Central target | Status |
| --- | --- | --- |
| `purchaseOrderNumbers` | Warehouse receipt source documents and lines | Applied |
| `vendorShipmentNumber` | `Vendor Shipment No.` | Applied when available; never derived from `documentNumber` |
| `vendorInvoiceNumber` | `BET FN Vendor Invoice No` | Applied when available |
| `expectedReceiptDate` | `BET FN Expected Receipt Date` | Applied when available |
| `printedTotalQuantity` | None | Summed across documents and validated against the extracted line sum when every document prints a total |
| `documentNumber` | None | Diagnostic; named in the printed-total confirmation |
| `vendorNumber` | None | Diagnostic only |

The extracted vendor number is not validated separately. Each extracted purchase order is already validated against an open warehouse request for the warehouse receipt vendor, location, and currency. This existing validation is the authoritative vendor check and prevents orders from another vendor from being retrieved. OCR vendor fields remain diagnostic and must not block an otherwise valid purchase-order result.

## Manual validation: 2026-10-12

Five English delivery notes with identical business data and different layouts were processed independently against warehouse receipt `EING000021`.

All five layouts produced the required current-stage result:

- Purchase order `106048` was identified and its warehouse receipt lines were retrieved.
- Vendor shipment number `LS-106048-01` was extracted and applied.
- Expected receipt date `2027-01-04` was extracted and applied.
- Exactly 47 document lines were extracted.
- Extracted line quantities totalled 4,544 pieces.
- Re-running source-document retrieval on a receipt whose lines already exist reports that the warehouse receipt lines were already created and makes no changes.

Observed differences that do not affect the current header/source-document stage:

- Layouts 01 and 02 returned the ship-to customer `CRONUS International Ltd.` as `vendorName` instead of the supplier. `vendorName` is not currently applied or used for validation.
- Layout 04 returned `color = null` for all 47 lines although colour remained present in `description` (`Sapporo skirt / 001 White`). Line matching requires `colorCode`, so the extraction prompt now explicitly splits a delimited colour segment in the description into `colorCode` and `colorDescription`.
- Layout 05 returned `LS-106048-01` as both `documentNumber` and `vendorShipmentNumber`; both values were explicitly printed on that layout.
- `vendorInvoiceNumber` was `null` in every layout because no vendor invoice number was printed.

The extraction contract includes separate line fields for item number, size run, size, colour code, colour description, and GTIN. Supplier name extraction does not need to be hardened unless it later becomes part of business validation.

Duplicate source-line prevention remains the responsibility of the existing `BET FN Warehouse Receipt Funcs.GetSourceDocument_FN` and standard source-document retrieval logic. OCR processing must not add a separate pre-check that skips extraction, because a later attachment may still provide missing header values.

## Line matching and quantity update

The complete Fashion identity of a warehouse receipt line is:

`purchaseOrderNumber + itemNumber + colourCode + sizeRun + size`

Size run must be part of the target identity because the same item, colour, and size can occur under different size runs. It must not be guessed when it is absent from the delivery note.

Matching priority:

1. Use an explicitly printed or scanned GTIN when it uniquely identifies a warehouse receipt line.
2. Otherwise use the complete Fashion identity when the delivery note explicitly provides the size run.
3. If the delivery note provides only purchase order, item, colour, and size, find candidates using those values. Accept the match only when exactly one warehouse receipt line remains; its size run may then be taken from Business Central.
4. When several size runs remain possible, stop with an ambiguity error. Do not select a line from description similarity or quantity alone.

A GTIN stored only in Business Central does not add a comparison value when no GTIN is present on the delivery note or item scan. Missing GTINs on some variants therefore require the composite-key fallback above. Quantity is used only after identity matching, not as an identity key.

All extracted lines are matched before any receipt quantity is changed. Document Intelligence table rows are authoritative for associating each item identity with its quantity; Foundry normalizes those rows into the line batch contract. Every returned item line must contain a numeric quantity. Zero is valid only when the detected quantity cell for that row is clearly present and blank; unreadable or ambiguous alignment must produce a warning. When every document contains an explicitly printed total quantity and their sum differs from the extracted line sum, Business Central asks whether to continue with the delivery-note line quantities. This comparison is independent of purchase-order quantities. Repeated extracted rows that identify the same warehouse receipt line are summed. Quantities exceeding the configured maximum require confirmation and are limited to that maximum before any write. `Qty. to Receive` is reset to zero in the committed header phase and, after the complete plan succeeds, set to the resulting delivery quantity on each matched line by field validation. No item, variant, source, or posting field is changed, and the receipt is not posted automatically.

## Layout validation: 2026-10-13

Azure Document Intelligence `prebuilt-layout` was tested against `Delivery_Note_106048_Layout_05_Varying_Quantities.pdf` on the existing `bc-dev-ai-foundry-std-swc` AI Services resource. It returned all 47 table rows with quantities attached to their visual rows, including the values that appear detached in the PDF text stream. The visible line quantities total 4,534 pieces while the document prints 4,544 pieces; this intentional test discrepancy is handled by the printed-total confirmation.

## Maintenance checklist

Whenever the OCR codeunits are changed or extended:

1. Update the affected XML method comments in the OCR codeunits under `src/Warehouse/warehouse-receipt/ocr`.
2. Update this processing document when control flow, validation, field mapping, or side effects change.
3. Keep `GetHeaderPrompt`, `GetLineBatchPrompt`, `BuildHeaderSchema`, and `BuildLineBatchSchema` in `BET FN Whse. Rcpt. OCR Prompt`, `warehouse-receipt-extraction-prompt.md`, `warehouse-receipt-extraction.schema.json` (header), and `warehouse-receipt-line-batch.schema.json` synchronized when the extraction contract changes.
4. Document new target fields and whether they are required, nullable, merged, or conflict-checked.
5. Build the main AL application after every documentation-related code edit.
6. Test at least one attachment, multiple attachments with matching values, conflicting values, invalid purchase orders, user cancellation, a document with more than 500 table rows, a header form table on an item page, and purchase orders printed only in the lines after behavioral changes.