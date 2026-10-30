namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Builds the AI Foundation raw prompt requests: one header request per attachment and one request per line batch.
/// Keep in sync with docu/OCR/warehouse-receipt-extraction-prompt.md, warehouse-receipt-extraction.schema.json,
/// and warehouse-receipt-line-batch.schema.json.
/// </summary>
codeunit 5581068 "BET FN Whse. Rcpt. OCR Prompt"
{
    Access = Internal;

    var
        HeaderEvidenceLbl: Label 'This is attachment %1 with %2 page(s), analyzed by Azure Document Intelligence. The JSON contains, per page, the text lines outside the large item tables, the small tables, and for every large item table its column headers and its last rows, which may contain printed totals. Item rows are extracted in separate requests. Layout JSON: %3', Comment = '%1 = attachment file name, %2 = page count, %3 = layout JSON', Locked = true;
        LineBatchEvidenceLbl: Label 'This is a slice of attachment %1, analyzed by Azure Document Intelligence. Return the items of every supplied row and never stop before the last row. Layout JSON: %2', Comment = '%1 = attachment file name, %2 = layout JSON', Locked = true;
        LineColumnsTok: Label 'rowId,purchaseOrderNumber,itemNumber,sizeRun,size,colorCode,gtin,quantity', Locked = true;
        GermanNumbersLbl: Label 'Interpret numbers in the format of the document. In German documents "." separates thousands and "," separates decimals: "455.516" is 455516, "1.000,00" is 1000, and "12,5" is 12.5. Return JSON numbers without thousands separators.', Locked = true;

    /// <summary>Builds the system and user messages that extract the header values of one attachment.</summary>
    /// <param name="FileName">Attachment file name.</param>
    /// <param name="PageCount">Number of pages of the attachment.</param>
    /// <param name="HeaderEvidence">Text lines outside large item tables, small tables, and the last rows of large item tables.</param>
    /// <returns>The prepared system prompt and user message.</returns>
    procedure BuildHeaderRequest(FileName: Text; PageCount: Integer; HeaderEvidence: Text): JsonObject
    begin
        exit(BuildRequest(GetHeaderPrompt(), StrSubstNo(HeaderEvidenceLbl, FileName, PageCount, HeaderEvidence)));
    end;

    /// <summary>Builds the system and user messages that extract the item lines of one batch of table rows or one page.</summary>
    /// <param name="FileName">Attachment file name.</param>
    /// <param name="BatchEvidence">Table segments with numbered rows, or a page segment without a large item table.</param>
    /// <returns>The prepared system prompt and user message.</returns>
    procedure BuildLineBatchRequest(FileName: Text; BatchEvidence: Text): JsonObject
    begin
        exit(BuildRequest(GetLineBatchPrompt(), StrSubstNo(LineBatchEvidenceLbl, FileName, BatchEvidence)));
    end;

    /// <summary>Gets the value order of one returned line array; the line objects passed to the apply codeunit use these names.</summary>
    /// <returns>The value names in array order, starting with rowId and ending with quantity.</returns>
    procedure GetLineColumns(): List of [Text]
    var
        LineColumns: Text;
    begin
        LineColumns := LineColumnsTok;
        exit(LineColumns.Split(','));
    end;

    local procedure BuildRequest(SystemPrompt: Text; UserMessage: Text): JsonObject
    var
        RequestJson: JsonObject;
    begin
        RequestJson.Add('systemPrompt', SystemPrompt);
        RequestJson.Add('userMessage', UserMessage);
        exit(RequestJson);
    end;

    local procedure GetHeaderPrompt(): Text
    var
        Prompt: TextBuilder;
        SchemaText: Text;
    begin
        Prompt.AppendLine('Extract the header data of this warehouse receipt attachment for Business Central. Item lines are extracted in separate requests; never return item lines.');
        AppendValueRules(Prompt);
        Prompt.AppendLine('List in purchaseOrderNumbers every purchase order number that is explicitly printed in the evidence, for example in the document header, in section headings, or in a purchase order column of the supplied table rows. Never use another identifier as a purchase order number.');
        Prompt.AppendLine('Extract printedTotalQuantity only from an explicitly printed, labelled total of the whole document or consignment such as Gesamtmenge, Gesamtliefermenge, Total quantity, Consignment total, or Total ... pieces/pcs. Never use page subtotals, page reconciliations, carry-forward totals (Übertrag), per-order subtotals, or ordered quantities, and never calculate it; return null when no such total is printed or its meaning is ambiguous.');
        Prompt.AppendLine(GermanNumbersLbl);
        Prompt.AppendLine('Keep multiple documents of this attachment separate and in source order. Return each document once, even when its header repeats on several pages.');
        Prompt.AppendLine('For forms, associate values by their visual row and column, not by PDF text extraction order. A blank line next to a label means that field is null.');
        Prompt.AppendLine('Map Kred.-Liefernummer to vendorShipmentNumber, Kred.-Rechnungsnummer or Supplier invoice no. to vendorInvoiceNumber, Lieferscheinnummer or Lieferscheinnr. to documentNumber, and Erwarteter Wareneingang, Expected goods receipt, or Receipt date to expectedReceiptDate. Never substitute one identifier for another.');
        Prompt.AppendLine('Take documentNumber only from a labelled delivery-note number field such as Lieferscheinnummer, Lieferscheinnr., or Delivery note no. Never take it from a document title, running page header, or footer such as "Lieferschein 106047"; return null when no such labelled field is printed.');
        Prompt.AppendLine('A value visually aligned with Kred.-Liefernummer is vendorShipmentNumber even when extracted text places it near Lieferscheinnummer. If Lieferscheinnummer itself is blank, documentNumber is null.');
        Prompt.AppendLine('Extract expectedReceiptDate only when an expected delivery or goods receipt date is explicitly stated; otherwise return null.');
        Prompt.AppendLine('Add short warnings for ambiguous, contradictory, unreadable, or incomplete data.');
        Prompt.AppendLine('Return only a JSON object conforming to this schema:');
        BuildHeaderSchema().WriteTo(SchemaText);
        Prompt.Append(SchemaText);
        exit(Prompt.ToText());
    end;

    local procedure GetLineBatchPrompt(): Text
    var
        Prompt: TextBuilder;
        SchemaText: Text;
    begin
        Prompt.AppendLine('Extract the item lines of a slice of a warehouse receipt attachment for Business Central. Header values are extracted in a separate request.');
        Prompt.AppendLine('The layout JSON contains segments. A table segment has the pageNumber, the column headers (columns), and rows, each with a numeric id and its cell texts (cells) in column order. A page segment has the pageNumber, the text lines of a page without a large item table (content), and the tables of that page.');
        Prompt.AppendLine('A table segment with empty column headers continues the item table with a different column split, for example after a section heading; infer the meaning of each cell from its values and the other segments.');
        Prompt.AppendLine('precedingHeadings, when present, lists the last section headings printed before the first row of this slice, oldest first. They apply to the rows of this slice until a new heading appears in the slice.');
        Prompt.AppendLine('Return every item as one JSON array with exactly these 8 values in this order: [rowId, purchaseOrderNumber, itemNumber, sizeRun, size, colorCode, gtin, quantity]. rowId is the id of the source row of a table segment and null for page segments. quantity is a number; all other values are strings or null.');
        Prompt.AppendLine('Every row id of every table segment must appear either as rowId of at least one returned item or in skippedRowIds. Put rows without an item into skippedRowIds, for example repeated column headers, subtotals, carry-forward rows (Übertrag), totals, blank rows, section headings, and rows that only continue an identifier of the previous row.');
        Prompt.AppendLine('A row can contain several items, for example a size matrix with one quantity column per size. Return one item per size with a filled quantity cell, all with the same rowId, and take the size from the column header.');
        AppendValueRules(Prompt);
        Prompt.AppendLine('Every returned item must have a numeric quantity. Read it only from the quantity cell of the same row, never from PDF text order. When a table shows both ordered and delivered quantities, use the delivered quantity. Use 0 only when the quantity cell of that row is clearly present and blank; add a warning when the cell is unreadable or ambiguous.');
        Prompt.AppendLine(GermanNumbersLbl);
        Prompt.AppendLine('Keep sizes as printed. Do not infer Business Central item or purchase line numbers.');
        Prompt.AppendLine('For each item, extract the explicitly printed item number, size run, size, colour code, and GTIN into their separate values. Return null for each value that is not printed.');
        Prompt.AppendLine('An identifier can wrap onto the next row, for example item number "FN500000" followed by a row that only contains "2" in the same column. Join such fragments without spaces ("FN5000002"), never return a truncated identifier, and put the id of the continuation row into skippedRowIds.');
        Prompt.AppendLine('A column headed GG, Größengang, Größenleiste, or Size run is the size run. Whenever such a column exists, return its row value as sizeRun, for example "DG"; never return null when that cell is filled.');
        Prompt.AppendLine('Table recognition can merge the size-run and size columns into one cell, for example a header "GG Size" with the value "DG 40". Split such a value: sizeRun "DG", size "40".');
        Prompt.AppendLine('When the colour cell contains a code followed by a name, such as "009 Rot" or "106 Black Stoned", return only the code ("009", "106") as colorCode.');
        Prompt.AppendLine('When no separate colour column exists but the description contains a clearly delimited colour segment such as "Sapporo skirt / 001 White", the printed code is explicitly visible: return colorCode "001". Do not derive a colour code from a colour name alone.');
        Prompt.AppendLine('Set purchaseOrderNumber only when it is printed in the same row, in a section heading of this slice that applies to the row, or in the latest purchase order heading of precedingHeadings that is not replaced by a heading in this slice; otherwise return null.');
        Prompt.AppendLine('Add short warnings for ambiguous, contradictory, unreadable, or incomplete data.');
        Prompt.AppendLine('Return only a JSON object conforming to this schema:');
        BuildLineBatchSchema().WriteTo(SchemaText);
        Prompt.Append(SchemaText);
        exit(Prompt.ToText());
    end;

    local procedure AppendValueRules(var Prompt: TextBuilder)
    begin
        Prompt.AppendLine('Extract only explicitly visible values. Never invent, complete, translate, reconcile, or infer identifiers.');
        Prompt.AppendLine('Return null for missing, empty, or placeholder values. Preserve identifiers as strings and retain leading zeroes.');
        Prompt.AppendLine('Normalize a complete unambiguous date to YYYY-MM-DD; otherwise retain the visible value.');
    end;

    local procedure BuildHeaderSchema(): JsonObject
    var
        RootProperties: JsonObject;
        DocumentProperties: JsonObject;
        RootRequired: JsonArray;
        DocumentRequired: JsonArray;
    begin
        AddField(DocumentProperties, DocumentRequired, 'documentType', EnumType('delivery_note,packing_list,goods_receipt,transport_document,purchase_order,unknown'));
        AddField(DocumentProperties, DocumentRequired, 'documentNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'expectedReceiptDate', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorShipmentNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorInvoiceNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'printedTotalQuantity', NullableType('number'));
        AddField(DocumentProperties, DocumentRequired, 'purchaseOrderNumbers', ArrayType(SimpleType('string')));
        AddField(DocumentProperties, DocumentRequired, 'warnings', ArrayType(SimpleType('string')));

        AddField(RootProperties, RootRequired, 'schemaVersion', EnumType('2.0'));
        AddField(RootProperties, RootRequired, 'documents', ArrayType(ObjectType(DocumentProperties, DocumentRequired)));
        exit(ObjectType(RootProperties, RootRequired));
    end;

    // Positional line arrays instead of objects: output length dominates the response time.
    local procedure BuildLineBatchSchema(): JsonObject
    var
        RootProperties: JsonObject;
        RootRequired: JsonArray;
        LineSchema: JsonObject;
        ValueSchema: JsonObject;
        ValueTypes: JsonArray;
    begin
        ValueTypes.Add('string');
        ValueTypes.Add('number');
        ValueTypes.Add('null');
        ValueSchema.Add('type', ValueTypes);
        LineSchema := ArrayType(ValueSchema);
        LineSchema.Add('minItems', GetLineColumns().Count());
        LineSchema.Add('maxItems', GetLineColumns().Count());
        LineSchema.Add('description', LineColumnsTok);

        AddField(RootProperties, RootRequired, 'lines', ArrayType(LineSchema));
        AddField(RootProperties, RootRequired, 'skippedRowIds', ArrayType(SimpleType('integer')));
        AddField(RootProperties, RootRequired, 'warnings', ArrayType(SimpleType('string')));
        exit(ObjectType(RootProperties, RootRequired));
    end;

    // Listing every property as required makes the output contract explicit to the model.
    local procedure AddField(var Properties: JsonObject; var Required: JsonArray; Name: Text; Schema: JsonObject)
    begin
        Properties.Add(Name, Schema);
        Required.Add(Name);
    end;

    local procedure SimpleType(TypeName: Text): JsonObject
    var
        Schema: JsonObject;
    begin
        Schema.Add('type', TypeName);
        exit(Schema);
    end;

    local procedure NullableType(TypeName: Text): JsonObject
    var
        Schema: JsonObject;
        Types: JsonArray;
    begin
        Types.Add(TypeName);
        Types.Add('null');
        Schema.Add('type', Types);
        exit(Schema);
    end;

    local procedure EnumType(CommaSeparatedValues: Text): JsonObject
    var
        Schema: JsonObject;
        EnumValues: JsonArray;
        Value: Text;
    begin
        foreach Value in CommaSeparatedValues.Split(',') do
            EnumValues.Add(Value);
        Schema.Add('type', 'string');
        Schema.Add('enum', EnumValues);
        exit(Schema);
    end;

    local procedure ArrayType(Items: JsonObject): JsonObject
    var
        Schema: JsonObject;
    begin
        Schema.Add('type', 'array');
        Schema.Add('items', Items);
        exit(Schema);
    end;

    local procedure ObjectType(Properties: JsonObject; Required: JsonArray): JsonObject
    var
        Schema: JsonObject;
    begin
        Schema.Add('type', 'object');
        Schema.Add('properties', Properties);
        Schema.Add('required', Required);
        Schema.Add('additionalProperties', false);
        exit(Schema);
    end;

}
