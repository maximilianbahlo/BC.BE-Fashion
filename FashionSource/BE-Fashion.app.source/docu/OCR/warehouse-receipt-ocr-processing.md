# Warehouse Receipt OCR Processing

## Purpose

Warehouse Receipt OCR extracts data from PDF and image attachments on a warehouse receipt. Foundry only extracts values. Business Central validates the result, asks the user for confirmation, updates the warehouse receipt header, retrieves source-document lines, and sets `Qty. to Receive`. The process never posts the warehouse receipt.

## Objects

| Object | Responsibility |
| --- | --- |
| `BET FN Warehouse Receipt OCR` (5581075) | Entry point `SendToOCR`: reads attachments, calls the client per attachment, passes all extracted documents to the apply codeunit, downloads the diagnostic JSON. |
| `BET FN Whse. Rcpt. OCR Client` (5581067) | `ExtractDocument`: runs `prebuilt-layout` through AI Foundation once per attachment, then calls the AI Foundation Raw Prompt API once per page using the configured default provider. |
| `BET FN Whse. Rcpt. OCR Prompt` (5581068) | `BuildRequest`: extraction instructions, page evidence, and the JSON output schema included in the system prompt. |
| `BET FN Whse. Rcpt. OCR Page` (5581070) | Background session per page: sends the prepared request and stores response, error, and duration in the buffer. |
| `BET FN Whse. Rcpt. OCR Buffer` (table 5581079) | Exchanges page requests and responses between the OCR session and the page sessions; rows are deleted after each attachment. |
| `BET FN Whse. Rcpt. OCR Apply` (5581069) | `Apply`: header values, purchase-order validation, source documents, line matching, printed-total check, over-receipt limit, quantities to receive. |
| AI Foundation provider | Model endpoint, deployment, Document Intelligence endpoint, and shared secret of the default provider, configured on the AI Foundation Provider Setups page. |

## Processing flow

1. Find PDF, PNG, JPG, and JPEG attachments for the warehouse receipt.
2. Analyze every attachment once through the AI Foundation Document Intelligence API, which calls Azure `prebuilt-layout` with the Document Intelligence endpoint and secret of the default provider.
3. For every page, send only that page's text lines and compact tables (row, column, kind, content) to the AI Foundation Raw Prompt API using the configured default provider. JSON mode is enabled and the extraction schema is included in the system prompt. A single call for a long document stopped returning lines after the first table (20 of 189 lines on a 10-page delivery advice); per-page calls keep each output small. The page requests run in parallel background sessions (max. 5 at a time, 5-minute session limit) and exchange data through `BET FN Whse. Rcpt. OCR Buffer`. The buffer is committed before the sessions start; no other data has been written at that point. The Foundation HTTP client uses its standard timeout. Sequential calls took ~9 s per page (~90 s for 10 pages).
4. Parse the extraction JSON of every page and retain the attachment filename with its page results.
5. Combine scalar header values across all extracted documents and pages. Reject conflicting non-empty values.
6. Collect unique purchase order numbers without truncating identifiers.
7. Validate every purchase order against an open warehouse request for the receipt vendor, location, and currency.
8. Validate the vendor shipment number, vendor invoice number, and ISO expected receipt date when they were extracted.
9. Ask the user to confirm processing the extraction result.
10. Retrieve source lines through `BET FN Warehouse Receipt Funcs.GetSourceDocument_FN` for every purchase order.
11. Match every extracted line to exactly one warehouse receipt line and sum quantities per receipt line. A line without a purchase order number uses the purchase order only when exactly one was extracted across all documents; otherwise it stops with an error.
12. Group extracted documents by `documentNumber` (pages of the same document repeat it). Pages without `documentNumber` belong to the delivery note when exactly one `documentNumber` was extracted across all pages. When exactly one printed total was extracted, it is compared with the sum of all extracted lines regardless of `documentNumber`, because the model does not return the delivery-note number reliably on continuation pages. Compare each document's printed total with the sum of all its line quantities across pages. Require explicit confirmation when they differ; different printed totals for the same document stop processing.
13. Collect all lines above the configured over-receipt maximum and ask once for all of them.
14. Set `Qty. to Receive` on every receipt line (0 for lines not on the delivery note).
15. Write available values to `Vendor Shipment No.`, `BET FN Vendor Invoice No`, and `BET FN Expected Receipt Date`; leave existing fields unchanged when OCR returned `null`. This runs last because advice processing may copy its own vendor shipment number to the receipt.
16. Download the combined extraction JSON for diagnostics, including `durations.layout`, `durations.pages[]` per attachment, and `applyDuration` (includes time spent in confirmation dialogs).

If the user rejects the first confirmation, nothing is applied. The diagnostic JSON is still downloaded.

## Method map

| Codeunit | Method | Responsibility |
| --- | --- | --- |
| OCR | `SendToOCR` | Coordinates extraction, apply, and diagnostic download. |
| Client | `ExtractDocument`, `BuildPageRequest`, `ExtractPagesInParallel` | One layout analysis per attachment, one model call per page in parallel background sessions. |
| Client | `SendExtractionRequest` | Sends one prepared page request; called by `BET FN Whse. Rcpt. OCR Page`. |
| AI Foundation `AIF Document Intelligence` | `AnalyzeLayout` | Document Intelligence `prebuilt-layout` with bounded polling (max. 30 s); returns the layout result to the Fashion OCR client. |
| Client | `BuildPageEvidence`, `CompactTable` | Reduces the layout result to page text lines and compact tables. |
| Prompt | `BuildRequest`, `GetExtractionPrompt`, `BuildExtractionSchema` | AI Foundation system/user prompt and extraction output contract. |
| Apply | `ReadHeaderValues` | Merges header values across documents, collects unique purchase orders, checks lengths and date. |
| Apply | `ValidatePurchaseOrders`, `GetSourceDocuments` | Existing Fashion validation and source-document retrieval. |
| Apply | `BuildLineQuantities`, `AddLineQuantity`, `FindWarehouseReceiptLine` | Line matching and quantity plan. |
| Apply | `CheckPrintedTotalQuantity` | Printed total versus extracted line sum per document number. |
| Apply | `LimitOverReceiptQuantities`, `GetMaxOverReceiptQuantity` | One confirmation for all lines above the over-receipt maximum. |
| Apply | `SetQuantitiesToReceive`, `SetHeaderValues` | Writes the confirmed result. |

## Validation rules

- At least one purchase order number must be extracted.
- Purchase order numbers must fit `Code[20]`; values are never silently truncated.
- Every purchase order must have a matching open, released warehouse request.
- Vendor shipment number is optional. When extracted, it must fit the target field.
- Vendor invoice number is optional. When extracted, it must fit `BET FN Vendor Invoice No`.
- Expected receipt date is optional. When extracted, it must be a valid `YYYY-MM-DD` value.
- Missing optional header values leave existing warehouse receipt values unchanged.
- Multiple attachments may repeat the same scalar value, but conflicting values stop processing.
- Header values and source lines are only applied after user confirmation.
- `printedTotalQuantity` is nullable and may only contain an explicitly labelled total of the whole document or consignment. Page subtotals, page reconciliations, carry-forward totals, and ordered quantities are never used. When it differs from the extracted line sum of that document, the user must explicitly confirm use of the line quantities; rejecting the prompt leaves receipt quantities unchanged.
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
| `printedTotalQuantity` | None | Validated against the extracted line sum when available |
| `documentNumber` | None | Groups pages for the printed-total check; diagnostic otherwise |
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

All extracted lines are matched before any receipt quantity is changed. Document Intelligence table rows are authoritative for associating each item identity with its quantity; Foundry normalizes those rows into the extraction schema. Every returned item line must contain a numeric quantity. Zero is valid only when the detected quantity cell for that row is clearly present and blank; unreadable or ambiguous alignment must produce a warning. When a document contains an explicitly printed total quantity and that total differs from the extracted line sum, Business Central asks whether to continue with the delivery-note line quantities. This comparison is independent of purchase-order quantities. Repeated extracted rows that identify the same warehouse receipt line are summed. Quantities exceeding the configured maximum require confirmation and are limited to that maximum before any write. After the complete plan succeeds, `Qty. to Receive` is reset to zero on the receipt and set to the resulting delivery quantity on each matched line by field validation. No item, variant, source, or posting field is changed, and the receipt is not posted automatically.

## Layout validation: 2026-10-13

Azure Document Intelligence `prebuilt-layout` was tested against `Delivery_Note_106048_Layout_05_Varying_Quantities.pdf` on the existing `bc-dev-ai-foundry-std-swc` AI Services resource. It returned all 47 table rows with quantities attached to their visual rows, including the values that appear detached in the PDF text stream. The visible line quantities total 4,534 pieces while the document prints 4,544 pieces; this intentional test discrepancy is handled by the printed-total confirmation.

## Maintenance checklist

Whenever the OCR codeunits are changed or extended:

1. Update the affected XML method comments in the OCR codeunits under `src/Warehouse/warehouse-receipt/ocr`.
2. Update this processing document when control flow, validation, field mapping, or side effects change.
3. Keep `BuildExtractionSchema` and `GetExtractionPrompt` in `BET FN Whse. Rcpt. OCR Prompt`, `warehouse-receipt-extraction.schema.json`, and `warehouse-receipt-extraction-prompt.md` synchronized when the extraction contract changes.
4. Document new target fields and whether they are required, nullable, merged, or conflict-checked.
5. Build the main AL application after every documentation-related code edit.
6. Test at least one attachment, multiple attachments with matching values, conflicting values, invalid purchase orders, and user cancellation after behavioral changes.