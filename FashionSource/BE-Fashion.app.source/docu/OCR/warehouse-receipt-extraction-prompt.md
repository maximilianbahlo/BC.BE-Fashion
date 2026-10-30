# Warehouse Receipt Extraction Prompts

The extraction runs two kinds of requests against the AI Foundation default provider with JSON mode enabled. Both receive Azure Document Intelligence layout evidence; the output schema is included in the system prompt. JSON mode ensures a JSON object response but does not strictly enforce the schema, so Business Central validates every response.

| Request | Count | Evidence | Output contract |
| --- | --- | --- | --- |
| Header | One per attachment | Text lines outside item tables per page, small tables, column headers and last 3 rows of every item table | `warehouse-receipt-extraction.schema.json` (`schemaVersion` 2.0) |
| Line batch | Table rows spread over 5 parallel requests (20-100 rows each), plus one per page without an item table | Table segments with numbered rows, or one page segment with text lines and tables | `warehouse-receipt-line-batch.schema.json` |

## Shared value rules

1. Extract only values that are explicitly visible. Never invent, complete, translate, reconcile, or infer identifiers.
2. Return `null` for a missing value, an empty field, or a placeholder such as `-` or an em dash. Keep identifiers as strings and preserve leading zeroes.
3. Normalize a date to `YYYY-MM-DD` only when the complete date is unambiguous; otherwise return the visible value unchanged.
4. Add a short warning for ambiguous, contradictory, unreadable, or incomplete data.
5. Interpret numbers in the format of the document: in German documents `.` separates thousands and `,` decimals (`455.516` = 455516, `1.000,00` = 1000). Return JSON numbers without thousands separators. Test 2026-10-28 returned the total `Gesamtliefermenge: 455.516` as 455.516 without this rule.

## Header prompt

Extracts the header data of one attachment and never returns item lines.

1. List in `purchaseOrderNumbers` every purchase order number explicitly printed in the evidence (document header, section headings, or a purchase order column of the supplied table rows). Never use another identifier as a purchase order number. Purchase orders printed only in item rows outside the evidence are found by the line batches.
2. Extract `printedTotalQuantity` only from an explicitly printed, labelled total of the whole document or consignment such as `Gesamtmenge`, `Total quantity`, `Consignment total`, or `Total ... pieces/pcs`. Never use page subtotals, page reconciliations, carry-forward totals (`Übertrag`), per-order subtotals, or ordered quantities, and never calculate it.
3. Keep multiple documents of the attachment separate and in source order; return each document once, even when its header repeats on several pages.
4. For forms, associate values by their visual row and column, not by PDF text extraction order. A blank line next to a label means that field is `null`.
5. Map `Kred.-Liefernummer` to `vendorShipmentNumber`, `Kred.-Rechnungsnummer` or `Supplier invoice no.` to `vendorInvoiceNumber`, `Lieferscheinnummer` or `Lieferscheinnr.` to `documentNumber`, and `Erwarteter Wareneingang`, `Expected goods receipt`, or `Receipt date` to `expectedReceiptDate`. Never substitute one identifier for another.
6. Take `documentNumber` only from a labelled delivery-note number field. Never take it from a document title, running page header, or footer such as `Lieferschein 106047`.
7. A value visually aligned with `Kred.-Liefernummer` is `vendorShipmentNumber` even when extracted text places it near `Lieferscheinnummer`. If `Lieferscheinnummer` itself is blank, `documentNumber` is `null`.
8. Extract `expectedReceiptDate` only when an expected delivery or goods receipt date is explicitly stated.

## Line batch prompt

Extracts the items of a slice of the attachment. A table segment contains `pageNumber`, `columns` (column header texts), and `rows` with a numeric `id` and the cell texts (`cells`) in column order. A page segment contains `pageNumber`, the page text lines (`content`), and the page tables. A table segment with empty column headers continues the item table with a different column split (for example after a section heading); the model infers the cell meaning from the values. The optional `precedingHeadings` lists the last section headings printed before the first row of the slice, oldest first; they apply to the rows of the slice until a new heading appears in the slice.

1. Return every item as a positional array `[rowId, purchaseOrderNumber, itemNumber, sizeRun, size, colorCode, gtin, quantity]`. `rowId` is the id of the source table row and `null` for page segments; `quantity` is a number; all other values are strings or `null`. Positional arrays keep the output short, which dominates the response time.
2. Every row id of every table segment must appear either as `rowId` of at least one item or in `skippedRowIds` (repeated column headers, subtotals, carry-forward rows, totals, blank rows, section headings, identifier continuation rows). Business Central retries a batch up to three times when rows are missing.
3. A row can contain several items, for example a size matrix with one quantity column per size. Return one item per size with a filled quantity cell, all with the same `rowId`, and take the size from the column header.
4. Read the quantity only from the quantity cell of the same row, never from PDF text order, and interpret German decimal commas correctly. When a table shows both ordered and delivered quantities, use the delivered quantity. Use `0` only when the quantity cell is clearly present and blank.
5. Keep sizes as printed. Do not infer Business Central item or purchase line numbers. Return `null` for each identifier that is not printed.
6. An identifier can wrap onto the next row (e.g. item number `FN500000` followed by a row that only contains `2`). Join the fragments without spaces (`FN5000002`) and put the continuation row into `skippedRowIds`.
7. A column headed `GG`, `Größengang`, `Größenleiste`, or `Size run` is the size run; return its row value as `sizeRun` whenever the cell is filled. When table recognition merges the size-run and size columns into one cell such as `DG 40` (header `GG Size`), split it into `sizeRun` `DG` and `size` `40`.
8. When the colour cell contains a code followed by a name, such as `009 Rot` or `106 Black Stoned`, return only the code (`009`, `106`). When no separate colour column exists but the description contains a clearly delimited colour segment such as `Sapporo skirt / 001 White`, return `colorCode` `001`. Never derive a colour code from a colour name alone.
9. Set `purchaseOrderNumber` only when it is printed in the same row, in a section heading of the slice that applies to the row, or in the latest purchase order heading of `precedingHeadings` (section headings printed before the first row of the slice, supplied by Business Central) that is not replaced by a heading in the slice; otherwise return `null`. Business Central then uses the only known purchase order or matches the line across all purchase orders of the receipt.

## Deterministic validation after extraction

The consumer must validate the result against Business Central. The model result is not permission to modify or post records.

- Verify that every purchase order has an open warehouse request for the receipt vendor, location, and currency.
- Match lines against warehouse receipt lines using purchase order number, item number, colour code, size, and size run (or a unique GTIN).
- Do not accept a match solely from semantic similarity when multiple purchase lines remain possible.
- Present missing, duplicate, or conflicting matches for user review.
- When the explicitly printed totals differ from the extracted line sum, require user confirmation before applying the line quantities. The delivery-note line quantities remain independent of purchase-order quantities.

## Expected result for test document EL-0001

Header request:

```json
{
  "schemaVersion": "2.0",
  "documents": [
    {
      "documentType": "delivery_note",
      "documentNumber": "EL-0001",
      "expectedReceiptDate": null,
      "vendorNumber": "70004",
      "vendorShipmentNumber": "KL-2026-0001",
      "vendorInvoiceNumber": "KR-2026-0001",
      "printedTotalQuantity": 155,
      "purchaseOrderNumbers": ["106030", "106037"],
      "warnings": []
    }
  ]
}
```

Line batch over row ids 1 to 6 (row 6 is the total row):

```json
{
  "lines": [
    [1, "106030", "FN5000001", "DG", "28", "001", null, 50],
    [2, "106030", "FN5000001", "DG", "29", "001", null, 40],
    [3, "106030", "FN5000004", "DG", "42", "002", null, 30],
    [4, "106037", "FN5000002", "DG", "34", "001", null, 20],
    [5, "106037", "FN5000002", "DG", "36", "001", null, 15]
  ],
  "skippedRowIds": [6],
  "warnings": []
}
```
