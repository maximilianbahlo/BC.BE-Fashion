namespace BeTerna.Fashion.Warehouse;

using Microsoft.Foundation.UOM;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Request;
using System.Utilities;

/// <summary>
/// Applies extracted delivery-note documents to a warehouse receipt: header values, source documents, and quantities to receive.
/// </summary>
codeunit 5581069 "BET FN Whse. Rcpt. OCR Apply"
{
    Access = Internal;

    var
        ConfirmManagement: Codeunit "Confirm Management";
        ApplyExtractionQst: Label 'Process the OCR result for warehouse receipt %1? Available header values will be applied and the source documents will be retrieved.', Comment = '%1 = warehouse receipt number';
        ConflictingValuesErr: Label 'Conflicting values were extracted for %1: %2 and %3.', Comment = '%1 = field, %2/%3 = values';
        ValueTooLongErr: Label 'The extracted %1 %2 exceeds the maximum length of %3 characters.', Comment = '%1 = field name, %2 = value, %3 = maximum length';
        InvalidExpectedReceiptDateErr: Label 'The extracted expected receipt date %1 is not a valid ISO date.', Comment = '%1 = extracted date';
        PurchaseOrderNoMissingErr: Label 'No purchase order number was extracted.';
        MissingLineValueErr: Label 'No %1 was extracted for delivery-note line %2.', Comment = '%1 = field name, %2 = source position';
        NegativeLineQuantityErr: Label 'The quantity for delivery-note line %1 cannot be negative.', Comment = '%1 = source position';
        NoMatchingReceiptLineErr: Label 'No warehouse receipt line matches delivery-note line %1 (purchase order %2, item %3, colour %4, size run %5, size %6, GTIN %7).', Comment = '%1 = source position, %2 = purchase order, %3 = item, %4 = colour, %5 = size run, %6 = size, %7 = GTIN';
        AmbiguousReceiptLineErr: Label 'More than one warehouse receipt line matches delivery-note line %1 (purchase order %2, item %3, colour %4, size run %5, size %6, GTIN %7).', Comment = '%1 = source position, %2 = purchase order, %3 = item, %4 = colour, %5 = size run, %6 = size, %7 = GTIN';
        PrintedTotalQuantityMismatchQst: Label 'Document %1 prints a total quantity of %2, but its extracted delivery-note lines total %3. Continue with the extracted line quantities?', Comment = '%1 = document number, %2 = printed total quantity, %3 = extracted line total';
        PrintedTotalQuantityMismatchErr: Label 'Document %1 prints a total quantity of %2, but its extracted lines total %3. No receipt quantities were changed.', Comment = '%1 = document number, %2 = printed total quantity, %3 = extracted line total';
        LimitOverReceiptQst: Label 'The following delivery quantities exceed the maximum allowed over-receipt quantity:\%1\Set these lines to the maximum allowed quantity and continue?', Comment = '%1 = one line per affected receipt line';
        OverReceiptLineLbl: Label 'Item %1, colour %2, size run %3, size %4: delivered %5, maximum %6', Comment = '%1 = item, %2 = colour, %3 = size run, %4 = size, %5 = delivered quantity, %6 = maximum quantity';
        OverReceiptNotAcceptedErr: Label 'OCR processing was canceled because delivery quantities exceed the maximum allowed over-receipt quantity.';
        VendorShipmentNumberFieldLbl: Label 'vendor shipment number';
        VendorInvoiceNumberFieldLbl: Label 'vendor invoice number';
        ExpectedReceiptDateFieldLbl: Label 'expected receipt date';
        PrintedTotalFieldLbl: Label 'printed total quantity';
        PurchaseOrderFieldLbl: Label 'purchase order number';
        ItemNumberFieldLbl: Label 'item number';
        ColourCodeFieldLbl: Label 'colour code';
        SizeRunFieldLbl: Label 'size run';
        SizeFieldLbl: Label 'size';
        GTINFieldLbl: Label 'GTIN';

    /// <summary>
    /// Validates the extracted documents, asks for confirmation, retrieves the source documents,
    /// and sets quantities to receive and header values. Nothing is written before every line is matched.
    /// </summary>
    /// <param name="WarehouseReceiptNo">Target warehouse receipt.</param>
    /// <param name="Documents">Extracted documents of all attachments.</param>
    procedure Apply(WarehouseReceiptNo: Code[20]; Documents: JsonArray)
    var
        PurchaseOrderNumbers: List of [Code[20]];
        LineQuantities: Dictionary of [Integer, Decimal];
        VendorShipmentNo: Text;
        VendorInvoiceNo: Text;
        ExpectedReceiptDate: Date;
    begin
        ReadHeaderValues(Documents, VendorShipmentNo, VendorInvoiceNo, ExpectedReceiptDate, PurchaseOrderNumbers);
        ValidatePurchaseOrders(WarehouseReceiptNo, PurchaseOrderNumbers);
        if not ConfirmManagement.GetResponse(StrSubstNo(ApplyExtractionQst, WarehouseReceiptNo), false) then
            exit;

        GetSourceDocuments(WarehouseReceiptNo, PurchaseOrderNumbers);
        BuildLineQuantities(WarehouseReceiptNo, Documents, PurchaseOrderNumbers, LineQuantities);
        LimitOverReceiptQuantities(WarehouseReceiptNo, LineQuantities);
        SetQuantitiesToReceive(WarehouseReceiptNo, LineQuantities);
        // Written last because source-document retrieval from advices may overwrite the vendor shipment number.
        SetHeaderValues(WarehouseReceiptNo, VendorShipmentNo, VendorInvoiceNo, ExpectedReceiptDate);
    end;

    #region Header
    local procedure ReadHeaderValues(Documents: JsonArray; var VendorShipmentNo: Text; var VendorInvoiceNo: Text; var ExpectedReceiptDate: Date; var PurchaseOrderNumbers: List of [Code[20]])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        DocumentToken: JsonToken;
        PurchaseOrderNumbersToken: JsonToken;
        PurchaseOrderNumberToken: JsonToken;
        PurchaseOrderNo: Code[20];
        ExpectedReceiptDateText: Text;
    begin
        foreach DocumentToken in Documents do begin
            MergeValue(VendorShipmentNo, GetText(DocumentToken.AsObject(), 'vendorShipmentNumber'), VendorShipmentNumberFieldLbl);
            MergeValue(VendorInvoiceNo, GetText(DocumentToken.AsObject(), 'vendorInvoiceNumber'), VendorInvoiceNumberFieldLbl);
            MergeValue(ExpectedReceiptDateText, GetText(DocumentToken.AsObject(), 'expectedReceiptDate'), ExpectedReceiptDateFieldLbl);

            DocumentToken.AsObject().Get('purchaseOrderNumbers', PurchaseOrderNumbersToken);
            foreach PurchaseOrderNumberToken in PurchaseOrderNumbersToken.AsArray() do begin
                PurchaseOrderNo := CopyStr(CheckLength(PurchaseOrderNumberToken.AsValue().AsText(), PurchaseOrderFieldLbl, MaxStrLen(PurchaseOrderNo)), 1, MaxStrLen(PurchaseOrderNo));
                if (PurchaseOrderNo <> '') and not PurchaseOrderNumbers.Contains(PurchaseOrderNo) then
                    PurchaseOrderNumbers.Add(PurchaseOrderNo);
            end;
        end;

        if PurchaseOrderNumbers.Count() = 0 then
            Error(PurchaseOrderNoMissingErr);
        CheckLength(VendorShipmentNo, VendorShipmentNumberFieldLbl, MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No."));
        CheckLength(VendorInvoiceNo, VendorInvoiceNumberFieldLbl, MaxStrLen(WarehouseReceiptHeader."BET FN Vendor Invoice No"));
        if (ExpectedReceiptDateText <> '') and not Evaluate(ExpectedReceiptDate, ExpectedReceiptDateText, 9) then
            Error(InvalidExpectedReceiptDateErr, ExpectedReceiptDateText);
    end;

    local procedure ValidatePurchaseOrders(WarehouseReceiptNo: Code[20]; PurchaseOrderNumbers: List of [Code[20]])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseRequest: Record "Warehouse Request";
        WarehouseReceiptFunctions: Codeunit "BET FN Warehouse Receipt Funcs";
        PurchaseOrderNo: Code[20];
        PurchaseOrderNoToValidate: Code[20];
    begin
        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        foreach PurchaseOrderNo in PurchaseOrderNumbers do begin
            PurchaseOrderNoToValidate := PurchaseOrderNo;
            WarehouseReceiptFunctions.ValidatePurchOrderNo(WarehouseReceiptHeader, WarehouseRequest, PurchaseOrderNoToValidate);
        end;
    end;

    local procedure GetSourceDocuments(WarehouseReceiptNo: Code[20]; PurchaseOrderNumbers: List of [Code[20]])
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptFunctions: Codeunit "BET FN Warehouse Receipt Funcs";
        PurchaseOrderNo: Code[20];
        PurchaseOrderNoToGet: Code[20];
    begin
        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        foreach PurchaseOrderNo in PurchaseOrderNumbers do begin
            PurchaseOrderNoToGet := PurchaseOrderNo;
            WarehouseReceiptFunctions.GetSourceDocument_FN(WarehouseReceiptHeader, PurchaseOrderNoToGet);
        end;
    end;

    local procedure SetHeaderValues(WarehouseReceiptNo: Code[20]; VendorShipmentNo: Text; VendorInvoiceNo: Text; ExpectedReceiptDate: Date)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        if (VendorShipmentNo = '') and (VendorInvoiceNo = '') and (ExpectedReceiptDate = 0D) then
            exit;

        WarehouseReceiptHeader.Get(WarehouseReceiptNo);
        if VendorShipmentNo <> '' then
            WarehouseReceiptHeader.Validate("Vendor Shipment No.", CopyStr(VendorShipmentNo, 1, MaxStrLen(WarehouseReceiptHeader."Vendor Shipment No.")));
        if VendorInvoiceNo <> '' then
            WarehouseReceiptHeader.Validate("BET FN Vendor Invoice No", CopyStr(VendorInvoiceNo, 1, MaxStrLen(WarehouseReceiptHeader."BET FN Vendor Invoice No")));
        if ExpectedReceiptDate <> 0D then
            WarehouseReceiptHeader.Validate("BET FN Expected Receipt Date", ExpectedReceiptDate);
        WarehouseReceiptHeader.Modify(true);
    end;
    #endregion Header

    #region Lines
    // Pages of one document are extracted separately, so line sums and printed totals are grouped by document number.
    local procedure BuildLineQuantities(WarehouseReceiptNo: Code[20]; Documents: JsonArray; PurchaseOrderNumbers: List of [Code[20]]; var LineQuantities: Dictionary of [Integer, Decimal])
    var
        DocumentToken: JsonToken;
        LinesToken: JsonToken;
        LineToken: JsonToken;
        PrintedTotalToken: JsonToken;
        LineTotals: Dictionary of [Text, Decimal];
        PrintedTotals: Dictionary of [Text, Decimal];
        DocumentNo: Text;
        SingleDocumentNo: Text;
        DefaultPurchaseOrderNo: Code[20];
        LineTotal: Decimal;
        AllLinesTotal: Decimal;
        PrintedTotal: Decimal;
    begin
        // Delivery notes for a single order often print the order number only in the header, not per line.
        if PurchaseOrderNumbers.Count() = 1 then
            DefaultPurchaseOrderNo := PurchaseOrderNumbers.Get(1);
        // Continuation pages often lack the labelled delivery-note number.
        SingleDocumentNo := GetSingleDocumentNo(Documents);

        foreach DocumentToken in Documents do begin
            DocumentNo := GetText(DocumentToken.AsObject(), 'documentNumber');
            if DocumentNo = '' then
                DocumentNo := SingleDocumentNo;
            if not LineTotals.Get(DocumentNo, LineTotal) then
                LineTotal := 0;
            DocumentToken.AsObject().Get('lines', LinesToken);
            foreach LineToken in LinesToken.AsArray() do
                LineTotal += AddLineQuantity(WarehouseReceiptNo, LineToken.AsObject(), DefaultPurchaseOrderNo, LineQuantities);
            LineTotals.Set(DocumentNo, LineTotal);

            DocumentToken.AsObject().Get('printedTotalQuantity', PrintedTotalToken);
            if not PrintedTotalToken.AsValue().IsNull() then begin
                if PrintedTotals.Get(DocumentNo, PrintedTotal) then
                    if PrintedTotal <> PrintedTotalToken.AsValue().AsDecimal() then
                        Error(ConflictingValuesErr, PrintedTotalFieldLbl, PrintedTotal, PrintedTotalToken.AsValue().AsDecimal());
                PrintedTotals.Set(DocumentNo, PrintedTotalToken.AsValue().AsDecimal());
            end;
        end;

        // The model's per-page document numbers are unreliable; a single printed total covers every extracted line.
        if PrintedTotals.Count() = 1 then begin
            foreach LineTotal in LineTotals.Values() do
                AllLinesTotal += LineTotal;
            DocumentNo := PrintedTotals.Keys().Get(1);
            CheckPrintedTotalQuantity(DocumentNo, PrintedTotals.Get(DocumentNo), AllLinesTotal);
            exit;
        end;

        foreach DocumentNo in PrintedTotals.Keys() do
            CheckPrintedTotalQuantity(DocumentNo, PrintedTotals.Get(DocumentNo), LineTotals.Get(DocumentNo));
    end;

    local procedure GetSingleDocumentNo(Documents: JsonArray): Text
    var
        DocumentToken: JsonToken;
        DocumentNo: Text;
        SingleDocumentNo: Text;
    begin
        foreach DocumentToken in Documents do begin
            DocumentNo := GetText(DocumentToken.AsObject(), 'documentNumber');
            if DocumentNo <> '' then begin
                if (SingleDocumentNo <> '') and (SingleDocumentNo <> DocumentNo) then
                    exit('');
                SingleDocumentNo := DocumentNo;
            end;
        end;
        exit(SingleDocumentNo);
    end;

    local procedure AddLineQuantity(WarehouseReceiptNo: Code[20]; LineObject: JsonObject; DefaultPurchaseOrderNo: Code[20]; var LineQuantities: Dictionary of [Integer, Decimal]): Decimal
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        QuantityToken: JsonToken;
        PurchaseOrderNo: Code[20];
        ItemNo: Code[20];
        ColourCode: Code[35];
        SizeRun: Code[10];
        Size: Code[10];
        GTIN: Code[50];
        SourcePosition: Text;
        Quantity: Decimal;
        CurrentQuantity: Decimal;
        MatchCount: Integer;
    begin
        SourcePosition := GetText(LineObject, 'sourcePosition');
        if SourcePosition = '' then
            SourcePosition := '?';

        if (GetText(LineObject, 'purchaseOrderNumber') = '') and (DefaultPurchaseOrderNo <> '') then
            PurchaseOrderNo := DefaultPurchaseOrderNo
        else
            PurchaseOrderNo := CopyStr(GetRequiredLineValue(LineObject, 'purchaseOrderNumber', PurchaseOrderFieldLbl, SourcePosition, MaxStrLen(PurchaseOrderNo)), 1, MaxStrLen(PurchaseOrderNo));
        ItemNo := CopyStr(GetRequiredLineValue(LineObject, 'itemNumber', ItemNumberFieldLbl, SourcePosition, MaxStrLen(ItemNo)), 1, MaxStrLen(ItemNo));
        ColourCode := CopyStr(GetRequiredLineValue(LineObject, 'colorCode', ColourCodeFieldLbl, SourcePosition, MaxStrLen(ColourCode)), 1, MaxStrLen(ColourCode));
        Size := CopyStr(GetRequiredLineValue(LineObject, 'size', SizeFieldLbl, SourcePosition, MaxStrLen(Size)), 1, MaxStrLen(Size));
        SizeRun := CopyStr(CheckLength(GetText(LineObject, 'sizeRun'), SizeRunFieldLbl, MaxStrLen(SizeRun)), 1, MaxStrLen(SizeRun));
        GTIN := CopyStr(CheckLength(GetText(LineObject, 'gtin'), GTINFieldLbl, MaxStrLen(GTIN)), 1, MaxStrLen(GTIN));

        LineObject.Get('quantity', QuantityToken);
        Quantity := QuantityToken.AsValue().AsDecimal();
        if Quantity < 0 then
            Error(NegativeLineQuantityErr, SourcePosition);

        MatchCount := FindWarehouseReceiptLine(WarehouseReceiptLine, WarehouseReceiptNo, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN);
        if MatchCount = 0 then
            Error(NoMatchingReceiptLineErr, SourcePosition, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN);
        if MatchCount > 1 then
            Error(AmbiguousReceiptLineErr, SourcePosition, PurchaseOrderNo, ItemNo, ColourCode, SizeRun, Size, GTIN);

        if not LineQuantities.Get(WarehouseReceiptLine."Line No.", CurrentQuantity) then
            CurrentQuantity := 0;
        LineQuantities.Set(WarehouseReceiptLine."Line No.", CurrentQuantity + Quantity);
        exit(Quantity);
    end;

    // Unique GTIN first, then item + colour + size (+ size run when printed). Returns the match count.
    local procedure FindWarehouseReceiptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WarehouseReceiptNo: Code[20]; PurchaseOrderNo: Code[20]; ItemNo: Code[20]; ColourCode: Code[35]; SizeRun: Code[10]; Size: Code[10]; GTIN: Code[50]): Integer
    var
        MatchCount: Integer;
    begin
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptNo);
        WarehouseReceiptLine.SetRange("Source No.", PurchaseOrderNo);
        if GTIN <> '' then begin
            WarehouseReceiptLine.SetRange("BET FN GTIN Code", GTIN);
            if WarehouseReceiptLine.Count() = 1 then begin
                WarehouseReceiptLine.FindFirst();
                exit(1);
            end;
            WarehouseReceiptLine.SetRange("BET FN GTIN Code");
        end;

        WarehouseReceiptLine.SetRange("Item No.", ItemNo);
        WarehouseReceiptLine.SetRange("BET FN Colour", ColourCode);
        WarehouseReceiptLine.SetRange("BET FN Size", Size);
        if SizeRun <> '' then
            WarehouseReceiptLine.SetRange("BET FN Size Run", SizeRun);

        MatchCount := WarehouseReceiptLine.Count();
        if MatchCount = 1 then
            WarehouseReceiptLine.FindFirst();
        exit(MatchCount);
    end;

    local procedure CheckPrintedTotalQuantity(DocumentNo: Text; PrintedTotal: Decimal; LineTotal: Decimal)
    begin
        if PrintedTotal = LineTotal then
            exit;

        if not ConfirmManagement.GetResponse(StrSubstNo(PrintedTotalQuantityMismatchQst, DocumentNo, PrintedTotal, LineTotal), false) then
            Error(PrintedTotalQuantityMismatchErr, DocumentNo, PrintedTotal, LineTotal);
    end;

    local procedure LimitOverReceiptQuantities(WarehouseReceiptNo: Code[20]; var LineQuantities: Dictionary of [Integer, Decimal])
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        LimitedQuantities: Dictionary of [Integer, Decimal];
        OverReceiptLines: TextBuilder;
        LineNo: Integer;
        Quantity: Decimal;
        MaxQuantity: Decimal;
    begin
        foreach LineNo in LineQuantities.Keys() do begin
            Quantity := LineQuantities.Get(LineNo);
            WarehouseReceiptLine.Get(WarehouseReceiptNo, LineNo);
            if Quantity > WarehouseReceiptLine."Qty. Outstanding" then
                if GetMaxOverReceiptQuantity(WarehouseReceiptLine, MaxQuantity) then
                    if Quantity > MaxQuantity then begin
                        OverReceiptLines.AppendLine(
                            StrSubstNo(
                                OverReceiptLineLbl,
                                WarehouseReceiptLine."Item No.",
                                WarehouseReceiptLine."BET FN Colour",
                                WarehouseReceiptLine."BET FN Size Run",
                                WarehouseReceiptLine."BET FN Size",
                                Quantity,
                                MaxQuantity));
                        LimitedQuantities.Add(LineNo, MaxQuantity);
                    end;
        end;

        if LimitedQuantities.Count() = 0 then
            exit;
        if not ConfirmManagement.GetResponse(StrSubstNo(LimitOverReceiptQst, OverReceiptLines.ToText()), false) then
            Error(OverReceiptNotAcceptedErr);

        foreach LineNo in LimitedQuantities.Keys() do
            LineQuantities.Set(LineNo, LimitedQuantities.Get(LineNo));
    end;

    local procedure GetMaxOverReceiptQuantity(WarehouseReceiptLine: Record "Warehouse Receipt Line"; var MaxQuantity: Decimal): Boolean
    var
        PurchaseLine: Record "Purchase Line";
        OverReceiptCode: Record "Over-Receipt Code";
        OverReceiptMgt: Codeunit "Over-Receipt Mgt.";
        UoMMgt: Codeunit "Unit of Measure Management";
        OriginalQuantity: Decimal;
        OverReceiptCodeValue: Code[20];
    begin
        if not OverReceiptMgt.IsOverReceiptAllowed() then
            exit(false);

        PurchaseLine.Get(WarehouseReceiptLine."Source Subtype", WarehouseReceiptLine."Source No.", WarehouseReceiptLine."Source Line No.");
        OverReceiptCodeValue := WarehouseReceiptLine."Over-Receipt Code";
        if OverReceiptCodeValue = '' then
            OverReceiptCodeValue := OverReceiptMgt.GetDefaultOverReceiptCode(PurchaseLine);
        if not OverReceiptCode.Get(OverReceiptCodeValue) then
            exit(false);
        if OverReceiptCode."Over-Receipt Tolerance %" <= 0 then
            exit(false);

        OriginalQuantity := PurchaseLine.Quantity - PurchaseLine."Over-Receipt Quantity";
        if OriginalQuantity <= 0 then
            exit(false);

        MaxQuantity := UoMMgt.RoundQty(OriginalQuantity * (1 + OverReceiptCode."Over-Receipt Tolerance %" / 100), PurchaseLine."Qty. Rounding Precision", '<');
        exit(true);
    end;

    local procedure SetQuantitiesToReceive(WarehouseReceiptNo: Code[20]; LineQuantities: Dictionary of [Integer, Decimal])
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        Quantity: Decimal;
    begin
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptNo);
        if WarehouseReceiptLine.FindSet(true) then
            repeat
                if not LineQuantities.Get(WarehouseReceiptLine."Line No.", Quantity) then
                    Quantity := 0;
                WarehouseReceiptLine.Validate("Qty. to Receive", Quantity);
                WarehouseReceiptLine.Modify(true);
            until WarehouseReceiptLine.Next() = 0;
    end;
    #endregion Lines

    #region Helpers
    local procedure GetRequiredLineValue(LineObject: JsonObject; PropertyName: Text; FieldName: Text; SourcePosition: Text; MaxLength: Integer): Text
    var
        Value: Text;
    begin
        Value := GetText(LineObject, PropertyName);
        if Value = '' then
            Error(MissingLineValueErr, FieldName, SourcePosition);
        exit(CheckLength(Value, FieldName, MaxLength));
    end;

    local procedure CheckLength(Value: Text; FieldName: Text; MaxLength: Integer): Text
    begin
        if StrLen(Value) > MaxLength then
            Error(ValueTooLongErr, FieldName, Value, MaxLength);
        exit(Value);
    end;

    local procedure MergeValue(var CurrentValue: Text; NewValue: Text; FieldName: Text)
    begin
        if NewValue = '' then
            exit;
        if CurrentValue = '' then
            CurrentValue := NewValue
        else
            if CurrentValue <> NewValue then
                Error(ConflictingValuesErr, FieldName, CurrentValue, NewValue);
    end;

    local procedure GetText(JsonObject: JsonObject; PropertyName: Text): Text
    var
        ValueToken: JsonToken;
    begin
        if not JsonObject.Get(PropertyName, ValueToken) then
            exit('');
        if ValueToken.AsValue().IsNull() then
            exit('');
        exit(ValueToken.AsValue().AsText());
    end;
    #endregion Helpers
}
