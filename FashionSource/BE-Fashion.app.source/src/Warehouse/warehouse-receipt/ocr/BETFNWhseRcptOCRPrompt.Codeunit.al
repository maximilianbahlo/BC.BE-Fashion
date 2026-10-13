namespace BeTerna.Fashion.Warehouse;

/// <summary>
/// Builds the Foundry Responses API request: extraction prompt, layout evidence, and strict JSON schema.
/// Keep in sync with docu/OCR/warehouse-receipt-extraction-prompt.md and warehouse-receipt-extraction.schema.json.
/// </summary>
codeunit 5581068 "BET FN Whse. Rcpt. OCR Prompt"
{
    Access = Internal;

    var
        LayoutEvidenceLbl: Label 'This is page %2 of %3 of attachment %1, analyzed by Azure Document Intelligence. The JSON contains the text lines (content) and the detected tables of this page only. The tables are the authoritative source for item rows: return every item row of every table on this page, each with the quantity from the same detected row, and never stop before the last row. Never shift values between rows or replace them with text order. Return the header values printed on this page even when they repeat on other pages. Layout JSON: %4', Comment = '%1 = attachment file name, %2 = page number, %3 = page count, %4 = layout JSON', Locked = true;

    /// <summary>Builds the Responses API request for one page of an attachment.</summary>
    /// <param name="ModelDeployment">Configured Foundry model deployment.</param>
    /// <param name="FileName">Attachment file name.</param>
    /// <param name="PageNumber">One-based page number.</param>
    /// <param name="PageCount">Number of pages of the attachment.</param>
    /// <param name="PageEvidence">Document Intelligence text lines and tables of the page.</param>
    /// <returns>The complete request body.</returns>
    procedure BuildRequest(ModelDeployment: Text; FileName: Text; PageNumber: Integer; PageCount: Integer; PageEvidence: Text): JsonObject
    var
        RequestJson: JsonObject;
        InputMessage: JsonObject;
        TextConfiguration: JsonObject;
        FormatConfiguration: JsonObject;
        Input: JsonArray;
        Content: JsonArray;
    begin
        Content.Add(InputText(GetExtractionPrompt()));
        Content.Add(InputText(StrSubstNo(LayoutEvidenceLbl, FileName, PageNumber, PageCount, PageEvidence)));
        InputMessage.Add('role', 'user');
        InputMessage.Add('content', Content);
        Input.Add(InputMessage);

        FormatConfiguration.Add('type', 'json_schema');
        FormatConfiguration.Add('name', 'warehouse_receipt_extraction');
        FormatConfiguration.Add('schema', BuildExtractionSchema());
        FormatConfiguration.Add('strict', true);
        TextConfiguration.Add('format', FormatConfiguration);

        RequestJson.Add('model', ModelDeployment);
        RequestJson.Add('input', Input);
        RequestJson.Add('text', TextConfiguration);
        exit(RequestJson);
    end;

    local procedure GetExtractionPrompt(): Text
    var
        Prompt: TextBuilder;
    begin
        Prompt.AppendLine('Extract structured data from this warehouse receipt attachment for Business Central.');
        Prompt.AppendLine('Extract only explicitly visible values. Never invent, complete, translate, reconcile, or infer identifiers.');
        Prompt.AppendLine('Return null for missing, empty, or placeholder values. Preserve identifiers as strings and retain leading zeroes.');
        Prompt.AppendLine('Normalize a complete unambiguous date to YYYY-MM-DD; otherwise retain the visible value.');
        Prompt.AppendLine('Every returned item line must have a numeric quantity. Read it only from the quantity cell visually aligned with that same item row, never from PDF text order, and interpret German decimal commas correctly. Use 0 only when the visual quantity cell for that row is clearly present and blank; add a warning when the cell or alignment is unreadable or ambiguous.');
        Prompt.AppendLine('quantity is always the delivered quantity (Delivered, Geliefert, Liefermenge, Qty delivered). When a table also shows an ordered quantity (Ordered, Bestellt, Bestellmenge), never use the ordered column for quantity, even when headers overlap or are garbled. Return the ordered value as orderedQuantity and a printed difference column (Variance, Delta, Abweichung, Differenz) as varianceQuantity with its sign; a dash in the difference column means 0. Delivered = ordered + variance identifies the delivered column. Return null for orderedQuantity or varianceQuantity when that column is not printed.');
        Prompt.AppendLine('Extract printedTotalQuantity only from an explicitly printed, labelled total of the whole document or consignment such as Gesamtmenge, Total quantity, Consignment total, or Total ... pieces/pcs. Never use page subtotals, page reconciliations, carry-forward totals (Übertrag), per-order subtotals, or ordered quantities, and never calculate it from the extracted lines; return null when no such total is printed on this page or its meaning is ambiguous.');
        Prompt.AppendLine('Keep descriptions, sizes, colors, and units as printed. Do not infer Business Central item or purchase line numbers.');
        Prompt.AppendLine('For each line, extract the explicitly printed item number, size run, size, colour code, colour description, and GTIN into their separate fields. Return null for each value that is not printed.');
        Prompt.AppendLine('A column headed GG, Größengang, Größenleiste, or Size run is the size run. Whenever such a column exists, return its row value as sizeRun for every line, for example "DG"; never leave sizeRun null when that cell is filled.');
        Prompt.AppendLine('Do not translate colour descriptions or combine the colour code with colorDescription. The legacy color field may retain the complete printed colour value.');
        Prompt.AppendLine('When no separate colour column exists but the description contains a clearly delimited colour segment such as "Sapporo skirt / 001 White", the printed code is explicitly visible: return colorCode "001", colorDescription "White", and color "001 White". Do not derive a colour code from a colour name alone.');
        Prompt.AppendLine('Associate lines only with explicitly printed purchase order numbers; otherwise use null.');
        Prompt.AppendLine('Keep multiple documents on this page separate and in source order. Set sourcePage to the page number stated with the layout JSON.');
        Prompt.AppendLine('Add short warnings for ambiguous, contradictory, unreadable, or incomplete data.');
        Prompt.AppendLine('For forms, associate values by their visual row and column, not by PDF text extraction order. A blank line next to a label means that field is null.');
        Prompt.AppendLine('Map Kred.-Liefernummer to vendorShipmentNumber, Kred.-Rechnungsnummer or Supplier invoice no. to vendorInvoiceNumber, Lieferscheinnummer to documentNumber, and Erwarteter Wareneingang, Expected goods receipt, or Receipt date to expectedReceiptDate. Never substitute one identifier for another.');
        Prompt.AppendLine('A value visually aligned with Kred.-Liefernummer is vendorShipmentNumber even when extracted text places it near Lieferscheinnummer. If Lieferscheinnummer itself is blank, documentNumber is null.');
        Prompt.AppendLine('Extract expectedReceiptDate only when an expected delivery or goods receipt date is explicitly stated; otherwise return null.');
        Prompt.Append('Return only JSON conforming to the supplied schema.');
        exit(Prompt.ToText());
    end;

    local procedure BuildExtractionSchema(): JsonObject
    var
        RootProperties: JsonObject;
        DocumentProperties: JsonObject;
        LineProperties: JsonObject;
        RootRequired: JsonArray;
        DocumentRequired: JsonArray;
        LineRequired: JsonArray;
    begin
        AddField(LineProperties, LineRequired, 'sourcePosition', NullableType('string'));
        AddField(LineProperties, LineRequired, 'purchaseOrderNumber', NullableType('string'));
        AddField(LineProperties, LineRequired, 'itemNumber', NullableType('string'));
        AddField(LineProperties, LineRequired, 'description', SimpleType('string'));
        AddField(LineProperties, LineRequired, 'sizeRun', NullableType('string'));
        AddField(LineProperties, LineRequired, 'size', NullableType('string'));
        AddField(LineProperties, LineRequired, 'color', NullableType('string'));
        AddField(LineProperties, LineRequired, 'colorCode', NullableType('string'));
        AddField(LineProperties, LineRequired, 'colorDescription', NullableType('string'));
        AddField(LineProperties, LineRequired, 'gtin', NullableType('string'));
        AddField(LineProperties, LineRequired, 'quantity', SimpleType('number'));
        AddField(LineProperties, LineRequired, 'orderedQuantity', NullableType('number'));
        AddField(LineProperties, LineRequired, 'varianceQuantity', NullableType('number'));
        AddField(LineProperties, LineRequired, 'unit', NullableType('string'));
        AddField(LineProperties, LineRequired, 'sourcePage', NullableType('integer'));

        AddField(DocumentProperties, DocumentRequired, 'documentType', EnumType('delivery_note,packing_list,goods_receipt,transport_document,purchase_order,unknown'));
        AddField(DocumentProperties, DocumentRequired, 'documentNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'documentDate', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'expectedReceiptDate', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorName', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorShipmentNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'vendorInvoiceNumber', NullableType('string'));
        AddField(DocumentProperties, DocumentRequired, 'printedTotalQuantity', NullableType('number'));
        AddField(DocumentProperties, DocumentRequired, 'purchaseOrderNumbers', ArrayType(SimpleType('string')));
        AddField(DocumentProperties, DocumentRequired, 'lines', ArrayType(ObjectType(LineProperties, LineRequired)));
        AddField(DocumentProperties, DocumentRequired, 'warnings', ArrayType(SimpleType('string')));

        AddField(RootProperties, RootRequired, 'schemaVersion', EnumType('1.4'));
        AddField(RootProperties, RootRequired, 'documents', ArrayType(ObjectType(DocumentProperties, DocumentRequired)));
        exit(ObjectType(RootProperties, RootRequired));
    end;

    // Strict structured output requires every property to be listed as required.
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

    local procedure InputText(Value: Text): JsonObject
    var
        Content: JsonObject;
    begin
        Content.Add('type', 'input_text');
        Content.Add('text', Value);
        exit(Content);
    end;
}
