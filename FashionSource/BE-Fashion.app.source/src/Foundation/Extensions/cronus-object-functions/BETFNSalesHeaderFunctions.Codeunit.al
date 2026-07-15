/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079400 "BET FN Sales Header Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Document Commission Ln" = r,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Identification Card" = r,
        tabledata "BET FN Order Type" = r,
        tabledata "BET FN Sales Channel" = r,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "Payment Terms" = r,
        tabledata "Sales Header" = rm,
        tabledata "Sales Line" = rmi,
        tabledata "Ship-to Address" = r;

    /// <summary>
    /// InitSalesHeader_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure InitSalesHeader_FN(var SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        if not FashionSetup_LT.Get() then
            exit;
        SalesHeader_PT."BET FN Order Season" := FashionSetup_LT."Current Sales Season";
        OnAfterInitSalesHeader(SalesHeader_PT);
    end;

    /// <summary>
    /// UpdateSalesLineByChangedFieldName_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="ChangedFieldName_P">Text[100].</param>
    procedure UpdateSalesLineByChangedFieldName_FN(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; ChangedFieldName_P: Text[100])
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateSalesLineByChangedFieldName(SalesHeader_PT, SalesLine_PT, ChangedFieldName_P, IsHandled);
        if IsHandled then
            exit;

        // update sales line fields with values from sales header
        case ChangedFieldName_P of
            SalesHeader_PT.FieldName(SalesHeader_PT."Location Code"):
                SalesLine_PT.Validate(SalesLine_PT."Location Code", SalesHeader_PT."Location Code");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Agent No"):
                if (SalesLine_PT."Shipment No." = '') and (SalesLine_PT."Shipment Line No." = 0) and
                    (SalesLine_PT."Return Receipt No." = '') and (SalesLine_PT."Return Receipt Line No." = 0)
                then
                    SalesLine_PT.Validate("BET FN Agent No", SalesHeader_PT."BET FN Agent No");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Option Order"):
                SalesLine_PT.Validate("BET FN Option Order", SalesHeader_PT."BET FN Option Order");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Option Order End Date"):
                SalesLine_PT.Validate("BET FN Option Order End Date", SalesHeader_PT."BET FN Option Order End Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Customer Type"):
                SalesLine_PT.Validate("BET FN Customer Type", SalesHeader_PT."BET FN Customer Type");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Business Type"):
                SalesLine_PT.Validate("BET FN Business Type", SalesHeader_PT."BET FN Business Type");
            SalesHeader_PT.FieldName(SalesHeader_PT."Order Date"):
                SalesLine_PT.Validate("BET FN Order Date", SalesHeader_PT."Order Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."Due Date"):
                SalesLine_PT.Validate("BET FN Due Date", SalesHeader_PT."Due Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Whole Discount Pctg"):
                SalesLine_PT.Validate("Line Discount %", SalesHeader_PT."BET FN Whole Discount Pctg");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Order Season"):
                SalesLine_PT.Validate("BET FN Order Season", SalesHeader_PT."BET FN Order Season");
            SalesHeader_PT.FieldName(SalesHeader_PT."BET FN Order Type Variable"):
                SalesLine_PT.Validate("BET FN Order Type Variable", SalesHeader_PT."BET FN Order Type Variable");
        end;
    end;

    /// <summary>
    /// CalculateReduce_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure CalculateReduce_FN(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        DiscardChangesErr: Label 'Discard Changes.';
        UpdatePurchaseLinesQst: Label 'Update Sales Lines?';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeCalculateReduceFN(SalesHeader_PT, IsHandled);
        if IsHandled then
            exit;
        // Übernommen aus TAB36
        case SalesHeader_PT."BET FN Discount Type" of
            SalesHeader_PT."BET FN Discount Type"::Addition:
                SalesHeader_PT."BET FN Whole Discount Pctg" := SalesHeader_PT."BET FN Discount 1 Pctg" +
                                    SalesHeader_PT."BET FN Discount 2 Pctg" +
                                    SalesHeader_PT."BET FN Discount 3 Pctg" +
                                    SalesHeader_PT."BET FN Discount 4 Pctg" +
                                    SalesHeader_PT."BET FN Discount 5 Pctg";

            SalesHeader_PT."BET FN Discount Type"::"Chain Discount":
                SalesHeader_PT."BET FN Whole Discount Pctg" := (1 - (1 - SalesHeader_PT."BET FN Discount 1 Pctg" / 100) *
                                         (1 - SalesHeader_PT."BET FN Discount 2 Pctg" / 100) *
                                         (1 - SalesHeader_PT."BET FN Discount 3 Pctg" / 100) *
                                         (1 - SalesHeader_PT."BET FN Discount 4 Pctg" / 100) *
                                         (1 - SalesHeader_PT."BET FN Discount 5 Pctg" / 100)
                                          ) * 100;
        end;

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.FindSet(true) then begin
            if GuiAllowed() then
                if not ConfirmManagement.GetResponse(UpdatePurchaseLinesQst, true) then
                    Error(DiscardChangesErr);
            repeat
                IsHandled := false;
                OnBeforeValidateLineDiscount_CalculateReduce(SalesHeader_PT, SalesLine_LT, IsHandled);
                if not IsHandled then
                    SalesLine_LT.Validate("Line Discount %", SalesHeader_PT."BET FN Whole Discount Pctg");
                SalesLine_LT.Modify(false);
            until SalesLine_LT.Next() = 0
        end;
    end;

    /// <summary>
    /// SetNoStyle_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <returns>Return value of type Text.</returns>
    procedure SetNoStyle_FN(SalesHeader_PT: Record "Sales Header"): Text
    begin
        // Übernommen aus TAB36
        if SalesHeader_PT.Status = SalesHeader_PT.Status::Open then
            exit(Format(PageStyle::Attention));
        exit(Format(PageStyle::Standard));
    end;

    /// <summary>
    /// SetShipDateStyle_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <returns>Return value of type Text.</returns>
    procedure SetShipDateStyle_FN(SalesHeader_PT: Record "Sales Header"): Text
    begin
        // Übernommen aus TAB36
        if SalesHeader_PT."BET FN Outstanding Order Qty" > 0 then
            if SalesHeader_PT."Shipment Date" <= WorkDate() then
                exit(Format(PageStyle::Attention))
            else
                if SalesHeader_PT."Shipment Date" <= WorkDate() + 10 then
                    exit(Format(PageStyle::AttentionAccent));
        exit(Format(PageStyle::Standard));
    end;

    /// <summary>
    /// GetLastScanInformation_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="EAN_P">Code[20].</param>
    /// <param name="LastScanItemNo_P">VAR Code[20].</param>
    /// <param name="LastScanItemDescription_P">VAR Text[50].</param>
    /// <param name="LastScanSize_P">VAR Code[10].</param>
    /// <param name="LastScanColour_P">VAR Code[35].</param>
    /// <param name="LastScanColourText_P">VAR Text[50].</param>
    /// <param name="LastEAN_P">VAR Code[20].</param>
    /// <param name="QtyScannedLastSKU_P">VAR Decimal.</param>
    /// <param name="QtyTotalScanned_P">VAR Decimal.</param>
    [Obsolete('#38558: replaced by GetLastScanInformation. Switch to the new function immediately.', '26.3')]
    procedure GetLastScanInformation_FN(SalesHeader_PT: Record "Sales Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
#pragma warning disable AL0432        
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432
        IdentCard_LT: Record "BET FN Identification Card";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
        VariantCode_L: Code[10];
        ItemNo_L: Code[20];
        SourceTable_L: Integer;
    begin
#pragma warning disable AL0432        
        SourceTable_L := BarcodeScanMgt_LC.CheckBarcode(EAN_P, ItemNo_L, VariantCode_L);
#pragma warning restore AL0432
        if SourceTable_L = 0 then
            exit;

        case SourceTable_L of
#pragma warning disable AL0432        
            Database::"BET FN EAN":
#pragma warning restore AL0432            
                begin
                    EAN_LT.Get(EAN_P);
                    LastScanItemNo_P := EAN_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(EAN_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := EAN_LT.Size;
                    LastScanColour_P := EAN_LT."Colour Code";
                    LastEAN_P := EAN_LT.Code;
                end;
            Database::"BET FN Identification Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(IdentCard_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;
                    LastEAN_P := IdentCard_LT."No.";
                end;
            Database::"Item Reference",
            Database::"Item Identifier":
                if ItemVariant_LT.Get(ItemNo_L, VariantCode_L) then begin
                    Item_LT.Get(ItemNo_L);
                    LastScanItemNo_P := ItemVariant_LT."Item No.";
                    LastScanItemDescription_P := CopyStr(Item_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
                    LastScanSize_P := ItemVariant_LT."BET FN Size";
                    LastScanColour_P := ItemVariant_LT."BET FN Colour";
                    LastEAN_P := EAN_P;
                end;
        end;

        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", ItemNo_L);
        SalesLine_LT.SetRange("Variant Code", VariantCode_L);
        SalesLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := SalesLine_LT.Quantity;

        //SalesLine_LT.SetRange("EAN-Code");
        SalesLine_LT.SetRange("No.");
        SalesLine_LT.SetRange("Variant Code");
        SalesLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := SalesLine_LT.Quantity;
    end;

    procedure GetLastScanInformation(SalesHeader: Record "Sales Header"; GTIN: Code[50]; var LastScanItemNo: Code[20]; var LastScanItemDescription: Text[50]; var LastScanSize: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastGTIN: Code[50]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNIdentificationCard: Record "BET FN Identification Card";
        SalesLine: Record "Sales Line";
        ItemVariant: Record "Item Variant";
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        BETFNBarcodeScanSource: Enum "BET FN Barcode Scan Source";
        VariantCode: Code[10];
        ItemNo: Code[20];
    begin
        BETFNBarcodeScanSource := BETFNBarcodeScanMgt.CheckBarcodeEx(CopyStr(GTIN, 1, 20), ItemNo, VariantCode);

        if BETFNBarcodeScanSource = BETFNBarcodeScanSource::" " then
            exit;

        case BETFNBarcodeScanSource of
            BETFNBarcodeScanSource::GTIN, BETFNBarcodeScanSource::"Item Identifier", BETFNBarcodeScanSource::"Item Reference":
                if ItemVariant.Get(ItemNo, VariantCode) then begin
                    LastScanItemNo := ItemVariant."Item No.";
                    LastScanItemDescription := CopyStr(ItemVariant.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := ItemVariant."BET FN Size";
                    LastScanColour := ItemVariant."BET FN Colour";
                    LastGTIN := GTIN;
                end;

            BETFNBarcodeScanSource::"Identification Card":
                begin
                    BETFNIdentificationCard.Get(CopyStr(GTIN, 1, MaxStrLen(BETFNIdentificationCard."No.")));
                    LastScanItemNo := BETFNIdentificationCard."Item No.";
                    LastScanItemDescription := CopyStr(BETFNIdentificationCard.Description, 1, MaxStrLen(LastScanItemDescription));
                    LastScanSize := BETFNIdentificationCard.Size;
                    LastScanColour := BETFNIdentificationCard.Colour;
                    LastGTIN := BETFNIdentificationCard."No.";
                end;
        end;

        BETFNColoursAssigned.Get(LastScanItemNo, LastScanColour);
        LastScanColourText := BETFNColoursAssigned."Colour Description";

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", ItemNo);
        SalesLine.SetRange("Variant Code", VariantCode);
        SalesLine.CalcSums(Quantity);

        QtyScannedLastSKU := SalesLine.Quantity;

        SalesLine.SetRange("No.");
        SalesLine.SetRange("Variant Code");
        SalesLine.CalcSums(Quantity);
        QtyTotalScanned := SalesLine.Quantity;
    end;

    /// <summary>
    /// InsertSalesLineFromItemNo2_FN.
    /// </summary>
    /// <param name="ItemNo2_P">Code[20].</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="OpenMatrix_P">Boolean.</param>
    /// <param name="ItemNo_P">Code[20].</param>
#pragma warning disable AA0150
    procedure InsertSalesLineFromItemNo2_FN(var ItemNo2_P: Code[20]; SalesHeader_PT: Record "Sales Header"; OpenMatrix_P: Boolean; ItemNo_P: Code[20])
#pragma warning restore AA0150
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        SlsLineMatrix_LP: Page "BET FN Sales Line Matrix 2";
        NextLineNo_L: Integer;
    begin
        // Übernommen aus TAB36

        SalesHeader_PT.TestField("Location Code");
        SalesHeader_PT.TestField(Status, SalesHeader_PT.Status::Open);
        OnBeforeFindItemInsertSalesLineFromItemNo2(ItemNo2_P, SalesHeader_PT, OpenMatrix_P, ItemNo_P);

        if ItemNo_P <> '' then
            Item_LT.Get(ItemNo_P)
        else begin
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", ItemNo2_P);

            if Item_LT.IsEmpty() then begin
                if not Item_LT.Get(ItemNo2_P) then
                    exit;
            end else
                Item_LT.FindFirst();
        end;

        ItemNo_P := '';

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if SalesLine_LT.FindLast() then
            NextLineNo_L := SalesLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        SalesLine_LT.Init();
        SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
        SalesLine_LT."Document No." := SalesHeader_PT."No.";
        SalesLine_LT."Line No." := NextLineNo_L;
        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.Validate("No.", Item_LT."No.");
        OnBeforeInsertSalesLineFromItemNo2(SalesLine_LT, SalesHeader_PT);
        SalesLine_LT.Insert(true);

        if OpenMatrix_P then begin
            Commit(); // persist the created changes before opening the page
            if SlsLineMatrix_LP.SetSalesLine(SalesLine_LT, false, true) then
                SlsLineMatrix_LP.RunModal();
        end;
    end;

    /// <summary>
    /// PostMarkedDocuments_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Print_P">Boolean.</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure PostMarkedDocuments_FN(var SalesHeader_PT: Record "Sales Header"; Print_P: Boolean; AskConfirm_P: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        SalesPostPrint_LC: Codeunit "Sales-Post + Print";
        ConfirmManagement: Codeunit "Confirm Management";
        PostAndPrintMarkedQst: Label 'Would you like to post and print the %1 marked %2?', Comment = '%1 %2';
        PostMarkedQst: Label 'Would you like to post the %1 marked %2?', Comment = '%1 %2';
        WrongDocumentTypeForPostingErr: Label 'No posting with document type %1', Comment = '%1';
    begin
        SalesHeader_PT.FindSet(true);
        if SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Quote,
                                              SalesHeader_PT."Document Type"::"Blanket Order",
                                              SalesHeader_PT."Document Type"::Order,
                                              SalesHeader_PT."Document Type"::"Return Order"] then
            Error(WrongDocumentTypeForPostingErr, Format(SalesHeader_PT."Document Type"));

        //SalesHeader_PT.SetRange("Document Type",SalesHeader_PT."Document Type"::Invoice);
        if not GuiAllowed() then
            AskConfirm_P := false;
        if AskConfirm_P then
            if Print_P then
                if not ConfirmManagement.GetResponse(StrSubstNo(PostAndPrintMarkedQst, SalesHeader_PT.Count(), Format(SalesHeader_PT."Document Type")), false) then
                    exit
                else
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostMarkedQst, SalesHeader_PT.Count(), Format(SalesHeader_PT."Document Type")), false) then
                        exit;

        SalesHeader_PT.FindSet(true);
        repeat
            Clear(SalesPostPrint_LC);
            Clear(BETFNSalesPostingFunctions);
            BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_PT);
            Commit(); // persist the posted changes before printing the document
            if Print_P then
                SalesPostPrint_LC.GetReport(SalesHeader_PT);
            Commit(); // persist the current changes before processing the next record
        until SalesHeader_PT.Next() = 0;
    end;

    /// <summary>
    /// IsReorder_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure IsReorder_FN(SalesHeader_PT: Record "Sales Header"): Boolean
    var
        OrderType_LT: Record "BET FN Order Type";
    begin
        // Übernommen aus TAB36
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit(false);

        if OrderType_LT.Get(OrderType_LT.Type::Sale, SalesHeader_PT."BET FN Order Type Variable") and
          OrderType_LT."Check Availability"
        then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    procedure CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN(SalesHeader_PT: Record "Sales Header")
    var
        Customer1_LT: Record Customer;
        Customer2_LT: Record Customer;
        Item_LT: Record Item;
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
        ItemsWithoutShipmentNotAllowedErr: Label 'Document with items without a shipment is not allowed (Document %1, line %2) for location %3.', Comment = '%1 %2 %3';
    begin
        // Übernommen aus TAB36
        // Rechnungen / Gutschriften dürfen nur Artikelzeilen haben bei denen eine Lieferung wurde
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        Customer1_LT.Get(SalesHeader_PT."Sell-to Customer No.");
        Customer2_LT.Get(SalesHeader_PT."Bill-to Customer No.");
        if (Customer1_LT."BET FN Transfer Customer" = true) and
           (Customer2_LT."BET FN Transfer Customer" = true) then
            exit;                                                 // wenn beide Debitoren Umlagerungsdebitoren sind keine Prüfung

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter("Variant Code", '<>%1', '');
        SalesLine_LT.SetRange("BET FN Is Innercompany Posting", false);
        case true of
            SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Invoice:
                SalesLine_LT.SetRange("Shipment No.", '');
            SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo":
                SalesLine_LT.SetRange("Return Receipt No.", '');
        end;
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.FindSet(false);
            repeat
                Item_LT.Get(SalesLine_LT."No.");
                if Item_LT.Type = Item_LT.Type::Inventory then begin
                    Location_LT.Get(SalesLine_LT."Location Code");
                    if ((SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Invoice) and (not Location_LT."BET FN Allow SalesInv ItemShpt")) or
                     ((SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo") and (not Location_LT."BET FN Allow SalesCrM ItemShpt"))
                    then
                        Error(ItemsWithoutShipmentNotAllowedErr, SalesLine_LT."Document No.", SalesLine_LT."Line No.", SalesLine_LT."Location Code");
                end;
            until SalesLine_LT.Next() = 0;
        end;
    end;

    /// <summary>
    /// UpdatePmtDiscDate_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure UpdatePmtDiscDate_FN(var SalesHeader_PT: Record "Sales Header")
    begin
        // Übernommen aus TAB36
        // Updates the payment discount date to due date if discount % is zero
        if SalesHeader_PT."Payment Discount %" = 0 then
            // credit memo and return order behave different
            if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Credit Memo", SalesHeader_PT."Document Type"::"Return Order"]) then
                SalesHeader_PT."Pmt. Discount Date" := SalesHeader_PT."Due Date";
    end;

    /// <summary>
    /// ErrorIfSalesLinesExist_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="ChangedFieldName_P">Text.</param>
    /// <param name="CustomText_P">Text.</param>
    procedure ErrorIfSalesLinesExist_FN(SalesHeader_PT: Record "Sales Header"; ChangedFieldName_P: Text; CustomText_P: Text)
    var
        ErrInfo: ErrorInfo;
        SalesLinesExistErr: Label 'You can not change field %1 on the sales header, because sales lines exists.', Comment = '%1';
        LineExistsLbl: Label 'Line exists';
    begin
        // Übernommen aus TAB36
        if CustomText_P <> '' then
            CustomText_P := '\\' + CustomText_P;
        if SalesHeader_PT.SalesLinesExist() and not SalesHeader_PT.GetHideValidationDialog() then begin
            Clear(ErrInfo);
            ErrInfo.DataClassification(DataClassification::CustomerContent);
            ErrInfo.ErrorType(ErrorType::Client);
            ErrInfo.Title(LineExistsLbl);
            ErrInfo.Message := StrSubstNo(SalesLinesExistErr + CustomText_P, ChangedFieldName_P);
            Error(ErrInfo);
        end;
    end;

    /// <summary>
    /// OnAfterValidatePromisedDeliveryDate_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidatePromisedDeliveryDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateShipmentDate(SalesHeader_PT, xSalesHeader_PT, CurrFieldNo_P, IsHandled);
        if IsHandled then
            exit;
        // validate "Shipmend Date" with "Promised Delivery Date"
        // Übernommen aus TAB36 "Sales Header" Promised Delivery Date - OnValidate().
        SalesHeader_PT.Validate(SalesHeader_PT."Shipment Date", SalesHeader_PT."Promised Delivery Date");
    end;

    /// <summary>
    /// UpdateShiptoCountryRegionCodeOnSalesLines.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateShiptoCountryRegionCodeOnSalesLines(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // update "Ship-to Country/Region Code" on sales line
        // Übernommen aus TAB36 "Sales Header" Ship-to Country/Region Code - OnValidate().
        // ToDo Refactoring notwendig über UpdateSalesLine
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("BET FN Ship To Cntry Rgn Code", SalesHeader_PT."Ship-to Country/Region Code", false);

    end;

    /// <summary>
    /// ValidateValutaDays.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure ValidateValutaDays(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Document Date - OnValidate().
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT.Validate(SalesHeader_PT."BET FN Value Date Days");
    end;

    /// <summary>
    /// ValidateValutaDays2.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure ValidateValutaDays2(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Shipment Method Code - OnValidate().
        SalesHeader_PT.Validate(SalesHeader_PT."BET FN Value Date Days");
    end;

    /// <summary>
    /// UpdateOrderDateOnSalesLines.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateOrderDateOnSalesLines(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // update "Order Date" on sales line
        // Übernommen aus TAB36 "Sales Header" Order Date - OnValidate().
        SalesHeader_PT.UpdateSalesLines(CopyStr(SalesHeader_PT.FieldCaption(SalesHeader_PT."Order Date"), 1, 100), false);
    end;

    /// <summary>
    /// UpdateShipToCodeOnSalesLines.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateShipToCodeOnSalesLines(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // update "Ship-to Code" on sales line
        // Übernommen aus TAB36 "Sales Header" Ship-to Code - OnValidate().
        // ToDo Refactoring notwendig über UpdateSalesLine
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("BET FN Ship To Code", SalesHeader_PT."Ship-to Code", false);
    end;

    /// <summary>
    /// UpdateDueDateOnSalesLines.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure UpdateDueDateOnSalesLines(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // update "Due Date"" on sales line
        // Übernommen aus TAB36 "Sales Header" Due Date - OnValidate().
        SalesHeader_PT.UpdateSalesLines(CopyStr(SalesHeader_PT.FieldCaption(SalesHeader_PT."Due Date"), 1, 100), false);
    end;

    /// <summary>
    /// OnAfterValidateShipmentDate_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateShipmentDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Shipment Date - OnValidate().
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT.Validate(SalesHeader_PT."BET FN Value Date Days");
    end;

    #region [shadow-stock]
    /// <summary>
    /// OnAfterValidateShadowLocationCustomer_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateShadowLocationCustomer_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        Customer: Record Customer;
        ShadowLocationCodeErr: Label 'Shadow location code must not be equal to the location code.', Comment = 'DEU=Schattenlagerort Code darf nicht gleich Lagerort Code sein.;ENU=Shadow must not be equal to the location code.';
        ValueNotFalseErr: Label 'The value of the field "%1" of record "%2" must be false.', Comment = '%1 = Fieldcaption, %2 = RecordId';
        ValueNotTrueErr: Label 'The value of the field "%1" of record "%2" must be true.', Comment = '%1 = Fieldcaption, %2 = RecordId';
        ShadowLocCodeErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = RecordId';
    begin
        if SalesHeader_PT."BET FN Shadow Loc Customer" then
            if SalesHeader_PT."BET FN Transfer Customer" then
                Error(ValueNotFalseErr, SalesHeader_PT.FieldCaption("BET FN Transfer Customer"), SalesHeader_PT.RecordId());

        if CurrFieldNo_P = SalesHeader_PT.FieldNo("BET FN Shadow Loc Customer") then
            if not SalesHeader_PT."BET FN Shadow Loc Customer" then
                SalesHeader_PT.Validate("BET FN Shadow Location Code", '')
            else begin
                Customer.Get(SalesHeader_PT."Sell-to Customer No.");
                if not Customer."BET FN Shadow Loc Customer" then
                    Error(ValueNotTrueErr, Customer.FieldCaption("BET FN Shadow Loc Customer"), Customer.RecordId());
                if Customer."BET FN Shadow Location Code" = '' then
                    Error(ShadowLocCodeErr, Customer.FieldCaption("BET FN Shadow Location Code"), Customer.RecordId());
                SalesHeader_PT.Validate("BET FN Shadow Location Code", Customer."BET FN Shadow Location Code");

                //Nur Schatten, und manuelle Rechnung, nicht vom Zentrallager, damit Zugang auf Schattenlager erfolgt auch bei Korrekturrechnungen
                //Bei Gutschrift auch, dort wird dann ein Abgang gebucht
                case SalesHeader_PT."Document Type" of
                    SalesHeader_PT."Document Type"::Invoice,
                  SalesHeader_PT."Document Type"::"Credit Memo":
                        if SalesHeader_PT."Location Code" = Customer."BET FN Shadow Location Code" then
                            Error(ShadowLocationCodeErr);
                end;
            end;
    end;

    /// <summary>
    /// OnAfterValidateShadowLocationCode_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateShadowLocationCode_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        if CurrFieldNo_P = SalesHeader_PT.FieldNo("BET FN Shadow Location Code") then
            SalesHeader_PT.Validate("BET FN Shadow Loc Customer", SalesHeader_PT."BET FN Shadow Location Code" <> '');
    end;

    /// <summary>
    /// CheckTransferAndShadowCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    procedure CheckTransferAndShadowCustomer(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header")
    var
        ValueNotFalseErr: Label 'The value of the field "%1" of record "%2" must be false.', Comment = '%1 = Fieldcaption, %2 = RecordId';
    begin
        if SalesHeader_PT."BET FN Transfer Customer" then
            if SalesHeader_PT."BET FN Shadow Loc Customer" then
                Error(ValueNotFalseErr, SalesHeader_PT.FieldCaption("BET FN Shadow Loc Customer"), SalesHeader_PT.RecordId());

        if SalesHeader_PT."BET FN Shadow Loc Customer" then
            if SalesHeader_PT."BET FN Transfer Customer" then
                Error(ValueNotFalseErr, SalesHeader_PT.FieldCaption("BET FN Transfer Customer"), SalesHeader_PT.RecordId());
    end;
    #endregion [shadow-stock]

    /// <summary>
    /// CalcDueDate2_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="CallingFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CalcDueDate2_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
        IsHandledLocal: Boolean;
    begin
        IsHandledLocal := false;
        OnBeforeCalcDueDate2(SalesHeader_PT, xSalesHeader_PT, CalledByFieldNo_P, CallingFieldNo_P, IsHandled_P, IsHandledLocal);
        if IsHandledLocal then
            exit;

        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        PaymentTerms_LT.Get(SalesHeader_PT."Payment Terms Code");
        if DueDateCalcStartingDate_L <> 0D then
            SalesHeader_PT."Due Date" := CalcDate(PaymentTerms_LT."Due Date Calculation", DueDateCalcStartingDate_L);

        if SalesHeader_PT."Prepmt. Payment Terms Code" <> '' then begin
            PaymentTerms_LT.Get(SalesHeader_PT."Prepmt. Payment Terms Code");
            if DueDateCalcStartingDate_L <> 0D then
                SalesHeader_PT."Prepayment Due Date" := CalcDate(PaymentTerms_LT."Due Date Calculation", DueDateCalcStartingDate_L);
        end;

        IsHandled_P := true;
    end;

    /// <summary>
    /// CalcPmtDiscDate_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="CallingFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CalcPmtDiscDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().

        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        PaymentTerms_LT.Get(SalesHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            SalesHeader_PT."Pmt. Discount Date" := CalcDate(PaymentTerms_LT."Discount Date Calculation", DueDateCalcStartingDate_L);

        if SalesHeader_PT."Prepmt. Payment Terms Code" <> '' then begin
            PaymentTerms_LT.Get(SalesHeader_PT."Prepmt. Payment Terms Code");
            if DueDateCalcStartingDate_L <> 0D then
                SalesHeader_PT."Prepmt. Pmt. Discount Date" := CalcDate(PaymentTerms_LT."Discount Date Calculation", DueDateCalcStartingDate_L);
        end;

        IsHandled_P := true;
    end;

    /// <summary>
    /// CalcDueDate_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure CalcDueDate_FN(var SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().

        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        SalesHeader_PT.Validate(SalesHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    /// <summary>
    /// SetDeletedManually.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    procedure SetDeletedManually(var SalesHeader_PT: Record "Sales Header")
    begin
        // Set "Deleted manually"
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT."BET FN Deleted Manually" := true;
    end;

    /// <summary>
    /// SetShipToCountryRegionCodeFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetShipToCountryRegionCodeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Ship-to Country/Region Code" #deprecated
        // WITH SalesHeader_PT do begin
        // end;
    end;

    /// <summary>
    /// SetPriorityFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetPriorityFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Priority"
        SalesHeader_PT."BET FN Priority" := Customer_PT.Priority;
    end;

    /// <summary>
    /// SetCustomerTypeFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetCustomerTypeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Customer Type"
        SalesHeader_PT."BET FN Customer Type" := Customer_PT."BET FN Customer Type";
    end;

    /// <summary>
    /// SetBusinessTypeFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetBusinessTypeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Business Type"
        SalesHeader_PT."BET FN Business Type" := Customer_PT."BET FN Business Type";
    end;

    /// <summary>
    /// SetInvoiceSettingsFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetInvoiceSettingsFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Invoice Copies" #deprecated
#pragma warning disable AL0432 // TODO - refactor 
        SalesHeader_PT."BET FN Invoice Copies" := Customer_PT."Invoice Copies";
#pragma warning restore AL0432
    end;

    /// <summary>
    /// SetAgentNoFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetAgentNoFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Agent No."
        SalesHeader_PT.Validate(SalesHeader_PT."BET FN Agent No", Customer_PT."BET FN Agent No");
    end;

    /// <summary>
    /// SetSupplierConditionFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetSupplierConditionFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set "Supplier Condition"
        if Customer_PT."BET FN Def Condition" <> '' then
            SalesHeader_PT.Validate(SalesHeader_PT."BET FN Supplier Condition", Customer_PT."BET FN Def Condition");
    end;

    /// <summary>
    /// SetWhseShipSettingsFromCustomer.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure SetWhseShipSettingsFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // Set whse ship settings.
        SalesHeader_PT."BET FN Per Order One Whse Shpt" := Customer_PT."BET FN Per Order One Whse Shpt";
        SalesHeader_PT."BET FN Only One Shpt Allowd" := Customer_PT."BET FN Only One Shpt Allowd";

    end;

    /// <summary>
    /// CheckIfShipToAddressesExist.
    /// </summary>
    /// <param name="Customer_PT">Record Customer.</param>
    procedure CheckIfShipToAddressesExist(Customer_PT: Record Customer)
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        MyNotification_L: Notification;
        MultipleShippingAddressesExistMsg: Label 'Multiple shipping addresses exist for customer %1.', Comment = '%1';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckIfShipToAddressesExist(Customer_PT, IsHandled);
        if IsHandled then
            exit;
        // check if additional shipping adresses exist
        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", Customer_PT."No.");
        if ShiptoAddress_LT.Find('-') and (ShiptoAddress_LT.Next() <> 0) then begin
            MyNotification_L.Message := StrSubstNo(MultipleShippingAddressesExistMsg, Customer_PT."No.");
            MyNotification_L.Scope := NotificationScope::LocalScope;
            MyNotification_L.Send();
        end;
    end;

    /// <summary>
    /// ClearSupplierCondition.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="Customer_PT">Record Customer.</param>
    [Obsolete('#48747 Pending removal - Reason (will be removed in [30.0])', '28.0')]
    procedure ClearSupplierConditions(var SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        ClearSupplierConditions(SalesHeader_PT, xSalesHeader_PT);
    end;

    /// <summary>
    /// #48747 ClearSupplierConditions
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">Record "Sales Header".</param>
    procedure ClearSupplierConditions(var SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header")
    begin
        if (SalesHeader_PT."Sell-to Customer No." <> xSalesHeader_PT."Sell-to Customer No.") and
               (xSalesHeader_PT."Sell-to Customer No." <> '')
            then
            if SalesHeader_PT."BET FN Supplier Condition" <> '' then
                SalesHeader_PT.Validate(SalesHeader_PT."BET FN Supplier Condition", '');
    end;

    /// <summary>
    /// SkipUpdateAmounts.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="xSalesHeader_PT">Record "Sales Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SkipUpdateAmounts(SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    begin
        // skip update amounts on sales line for performance reasons (whse shipment posting).
        // amounts will be updated while sales order gets released anyway
        if (SalesHeader_PT."VAT Base Discount %" = xSalesHeader_PT."VAT Base Discount %") then
            IsHandled_P := true;
    end;

    /// <summary>
    /// SkipCheckCreditLimit.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SkipCheckCreditLimit(var SalesHeader_PT: Record "Sales Header"; var IsHandled_P: Boolean)
    begin
        // skip credit limit check for temporary records (FN price finding GetSalesPrice_FN() uses temporary sales header).
        IsHandled_P := true;
    end;

    /// <summary>
    /// CheckSeasonColour.
    /// </summary>
    /// <param name="Type_P">Option.</param>
    /// <param name="OrderType_P">Code[10].</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckSeasonColour(Type_P: Option; OrderType_P: Code[10]): Boolean
    var
        OrderType_LT: Record "BET FN Order Type";
    begin
        if not OrderType_LT.Get(Type_P, OrderType_P) then
            exit(false);

        if not OrderType_LT."Check Season Colours" then
            exit(false);

        exit(true);
    end;

    local procedure CalcDueDateStartingDate_FN(SalesHeader_PT: Record "Sales Header") DueDateCalcStartingDate_L: Date
    begin
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().
        if SalesHeader_PT."BET FN Value Date Date" <> 0D then
            DueDateCalcStartingDate_L := SalesHeader_PT."BET FN Value Date Date"
        else
            if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
                DueDateCalcStartingDate_L := SalesHeader_PT."Shipment Date"
            else
                DueDateCalcStartingDate_L := SalesHeader_PT."Document Date";
    end;

    local procedure OpenSalesOrdersWithoutCommissionLines(ShowConfirm: Boolean; var TempSalesHeader: Record "Sales Header" temporary)
    var
        PageManagement: Codeunit "Page Management";
        ShowDocsMsg: Label 'Could not find commission lines for the following sales headers: ';
    begin
        TempSalesHeader.Reset();
        if TempSalesHeader.IsEmpty() then
            exit;

        if ShowConfirm then begin
            PageManagement.PageRun(TempSalesHeader);
            Message(ShowDocsMsg);
        end;
    end;

    /// <summary>
    /// Registers a return order and moves any Quantities to "Registered Quantity"
    /// </summary>
    /// <param name="SalesHeader">The return order to be registered.</param>
    /// <param name="WithConfirmation">True will ask for confirmation. False otherwise.</param>
    procedure RegisterReturnOrder(var SalesHeader: Record "Sales Header"; WithConfirmation: Boolean)
    var
        SalesLine: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        RegisterQst: Label 'Do you want to register the return order?';
    begin
        if SalesHeader."BET FN Return Registered" then
            exit;

        if WithConfirmation and GuiAllowed() then
            if not ConfirmManagement.GetResponse(RegisterQst, false) then
                exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                SalesLine."BET FN Registered Quantity" := SalesLine.Quantity;
                SalesLine.Validate(Quantity, 0);
                SalesLine.Modify(false);
            until SalesLine.Next() = 0;

        SalesHeader."BET FN Return Registered" := true;
        SalesHeader.Modify(false);
    end;

    /// <summary>
    /// Clears or fills the receiving address fields of a sales header based on the address fields of the receiving location
    /// </summary>
    /// <param name="SalesHeader">The sales header to be modified.</param>
    procedure FillReceivingAddressFromLocation(var SalesHeader: Record "Sales Header")
    var
        Location: Record Location;
    begin
        if SalesHeader."BET FN Receiving Location Code" <> '' then begin
            Location.Get(SalesHeader."BET FN Receiving Location Code");

            SalesHeader."BET FN Receiving Name" := Location.Name;
            SalesHeader."BET FN Receiving Name 2" := Location."Name 2";
            SalesHeader."BET FN Receiving Address" := Location.Address;
            SalesHeader."BET FN Receiving Address 2" := Location."Address 2";
            SalesHeader."BET FN Receiving City" := Location.City;
            SalesHeader."BET FN Receiving Contact" := Location.Contact;
            SalesHeader."BET FN Receiving Post Code" := Location."Post Code";
            SalesHeader."BET FN Receiving County" := Location.County;
            SalesHeader."BET FN Rec. Country/Region" := Location."Country/Region Code";
        end else begin
            SalesHeader."BET FN Receiving Name" := '';
            SalesHeader."BET FN Receiving Name 2" := '';
            SalesHeader."BET FN Receiving Address" := '';
            SalesHeader."BET FN Receiving Address 2" := '';
            SalesHeader."BET FN Receiving City" := '';
            SalesHeader."BET FN Receiving Contact" := '';
            SalesHeader."BET FN Receiving Post Code" := '';
            SalesHeader."BET FN Receiving County" := '';
            SalesHeader."BET FN Rec. Country/Region" := '';
        end;
    end;

    /// <summary>
    /// Adds additional Dimension source table(s) on a Sales Header, called by Subscriber OnAfterInitDefaultDimensionSources.
    /// </summary>
    /// <param name="SalesHeader">Sales Header to create the Dimension Set ID for.</param>
    /// <param name="DefaultDimSource">Default Dimension Source.</param>
    /// <param name="FieldNo">FieldNo.</param>
    procedure OnAfterInitDefaultDimensionSources_FN(var SalesHeader: Record "Sales Header"; var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    var
        DimensionManagement: Codeunit DimensionManagement;
    begin
        DimensionManagement.AddDimSource(DefaultDimSource, Database::"BET FN Sales Channel", SalesHeader."BET FN Sales Channel Code", FieldNo = SalesHeader.FieldNo("BET FN Sales Channel Code"));
    end;

    /// <summary>
    /// Checks the location of a Sales Header based on the setup of the specified Sales Channel.
    /// </summary>
    /// <param name="SalesHeader">The Sales Header to be checked.</param>
    /// <param name="WithError">If set to true, invalid checks will throw an error. If set to false, invalid checks will set the return parameter to false.</param>
    /// <returns>Returns false if any checks fail.</returns>
    procedure CheckLocationForSalesChannel(SalesHeader: Record "Sales Header"; WithError: Boolean): Boolean
    var
        BETFNSalesChannel: Record "BET FN Sales Channel";
        Location: Record Location;
        LocationInvalidErr: Label 'Location %1 cannot be used for Sales Channel %2 (check failed: "%3").', Comment = '%1: Location Code, %2: Sales Channel Code, %3: Location field caption';
    begin
        //Nothing to check
        if (SalesHeader."Location Code" = '') or (SalesHeader."BET FN Sales Channel Code" = '') then
            exit(true);

        //Sales Channel does not require any checks
        BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");
        if not BETFNSalesChannel."Create Whse. Shpmt. on Release" then
            exit(true);

        //Execute checks
        Location.Get(SalesHeader."Location Code");
        if not Location."Require Shipment" then
            if WithError then
                Error(LocationInvalidErr, Location.Code, BETFNSalesChannel.Code, Location.FieldCaption("Require Shipment"))
            else
                exit(false);

        exit(true);
    end;

    /// <summary>
    /// Set default fields and flags in the Sales Header as defined in the Sales Channel. The Sales Channel Code is taken from the Sales Header itself.
    /// </summary>
    /// <param name="SalesHeader">The Sales Header to modify.</param>
    procedure SetSalesChannelValues(var SalesHeader: Record "Sales Header")
    var
        BETFNSalesChannel: Record "BET FN Sales Channel";
    begin
        if (SalesHeader."BET FN Sales Channel Code" <> '') then begin
            BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");

            if SalesHeader."BET FN Create WS on Release" <> BETFNSalesChannel."Create Whse. Shpmt. on Release" then
                SalesHeader."BET FN Create WS on Release" := BETFNSalesChannel."Create Whse. Shpmt. on Release";

            if SalesHeader."BET FN In-house Collection" <> BETFNSalesChannel."In-house Collection" then
                SalesHeader."BET FN In-house Collection" := BETFNSalesChannel."In-house Collection";

            if (BETFNSalesChannel."Default Order Type" <> '') then
                SalesHeader."BET FN Order Type Variable" := BETFNSalesChannel."Default Order Type";

            if (BETFNSalesChannel."Default Shipping Agent Code" <> '') and (BETFNSalesChannel."Default Shipping Agent Code" <> SalesHeader."Shipping Agent Code") then
                SalesHeader.Validate("Shipping Agent Code", BETFNSalesChannel."Default Shipping Agent Code");
        end else begin
            if SalesHeader."BET FN Create WS on Release" then
                SalesHeader."BET FN Create WS on Release" := false;

            if SalesHeader."BET FN In-house Collection" then
                SalesHeader."BET FN In-house Collection" := false;
        end;
    end;

    internal procedure UpdateCommissionFromSalesOrderList(var SalesHeader: Record "Sales Header"; ShowConfirm: Boolean)
    var
        TempSalesHeader: Record "Sales Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmQst: Label 'Would you like to update commission lines for %1 marked sales headers?', Comment = '%1 = No of Documents';
    begin
        if ShowConfirm then
            if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmQst, SalesHeader.Count()), true) then
                exit;

        SalesHeader.FindSet(true);
        repeat
            UpdateCommissionLines(SalesHeader, TempSalesHeader);
        until SalesHeader.Next() = 0;

        OpenSalesOrdersWithoutCommissionLines(ShowConfirm, TempSalesHeader);
    end;

    internal procedure UpdateCommissionFromSalesOrder(var SalesHeader: Record "Sales Header"; ShowConfirm: Boolean)
    var
        TempSalesHeader: Record "Sales Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        ConfirmQst: Label 'Would you like to update commission lines?';
    begin
        if ShowConfirm then
            if not ConfirmManagement.GetResponse(ConfirmQst, true) then
                exit;

        UpdateCommissionLines(SalesHeader, TempSalesHeader);

        OpenSalesOrdersWithoutCommissionLines(ShowConfirm, TempSalesHeader);
    end;

    internal procedure UpdateCommissionLines(var SalesHeader: Record "Sales Header"; TempSalesHeader: Record "Sales Header" temporary)
    var
        SalesLine: Record "Sales Line";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
        UpdateLines: Boolean;

    begin
        UpdateLines := true;

        OnBeforeUpdateLines(SalesHeader, SalesLine, UpdateLines);
        if not UpdateLines then
            exit;

        // Prüfung: noch nichts geliefert
        if UpdateLines then begin
            SalesLine.Reset();
            SalesLine.SetCurrentKey("Qty. Shipped (Base)");
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetFilter("Qty. Shipped (Base)", '>0');
            if not SalesLine.IsEmpty() then
                UpdateLines := false;
        end;

        // Provisionszeilen neu erstellen:
        if UpdateLines then begin
            SalesLine.Reset();
            SalesLine.SetCurrentKey("Document Type", "Document No.", Type, "No.", "System-Created Entry");
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            OnBeforeCreateSalesCommissionLines(SalesHeader, SalesLine);
            if SalesLine.FindSet(true) then
                repeat
                    BETFNCommissionMgt.CreateSalesCommissionLines(SalesLine);
                until SalesLine.Next() = 0;
        end;

        // wenn keine Provisionszeilen vorhanden sind, dann Beleg merken:
        if UpdateLines then begin
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange(Type, BETFNDocumentCommissionLn.Type::Sale);
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            if BETFNDocumentCommissionLn.IsEmpty() then begin
                TempSalesHeader.Init();
                TempSalesHeader.TransferFields(SalesHeader);
                TempSalesHeader.Insert();
            end;
        end;
    end;

    /// <summary>
    /// UpdateBlockOrder_FN.
    /// </summary>
    /// <param name="SalesHeader"></param>
    procedure UpdateBlockOrder_FN(var SalesHeader: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.Find('-') then
            repeat
                if SalesHeader."BET FN Block Order" then
                    SalesLine_LT."BET FN Block Order Quantity" := SalesLine_LT.Quantity
                else
                    SalesLine_LT."BET FN Block Order Quantity" := 0;
                SalesLine_LT.Modify();
            until SalesLine_LT.Next() = 0;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("BET FN Block Order", SalesHeader."BET FN Block Order");
    end;

    /// <summary>
    /// UpdateSupplierCondition_FN.
    /// </summary>
    /// <param name="SalesHeader"></param>
    procedure UpdateSupplierCondition_FN(var SalesHeader: Record "Sales Header")
    var
        SupplierCondition_LT: Record "BET FN Supplier Condition";
    begin
        if SalesHeader."BET FN Supplier Condition" = '' then begin
            SalesHeader.Validate("Payment Terms Code", '');
            SalesHeader.Validate("BET FN Value Date Days", 0);
            SalesHeader.Validate("Due Date", 0D);
            SalesHeader."BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
            SalesHeader."BET FN Discount 1 Pctg" := 0;
            SalesHeader."BET FN Discount 2 Pctg" := 0;
            SalesHeader."BET FN Discount 3 Pctg" := 0;
            SalesHeader."BET FN Discount 4 Pctg" := 0;
            SalesHeader."BET FN Discount 5 Pctg" := 0;
            SalesHeader."BET FN Whole Discount Pctg" := 0;
            CalculateReduce_FN(SalesHeader);
            SalesHeader.Validate("Sell-to Customer No.");
        end else
            if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Customer, SalesHeader."Sell-to Customer No.", SalesHeader."BET FN Supplier Condition") then begin
                if SupplierCondition_LT."Payment Terms Code" <> '' then
                    SalesHeader.Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                if SupplierCondition_LT."Valuta Days" <> 0 then
                    SalesHeader.Validate("BET FN Value Date Days", SupplierCondition_LT."Valuta Days");
                if SupplierCondition_LT."Fixed Due Date" <> 0D then
                    SalesHeader.Validate("Due Date", SupplierCondition_LT."Fixed Due Date");
                if SupplierCondition_LT.Season <> '' then
                    SalesHeader.Validate("BET FN Order Season", SupplierCondition_LT.Season);
                SalesHeader."BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
                SalesHeader."BET FN Discount 1 Pctg" := SupplierCondition_LT."1. Reduce %";
                SalesHeader."BET FN Discount 2 Pctg" := SupplierCondition_LT."2. Reduce %";
                SalesHeader."BET FN Discount 3 Pctg" := SupplierCondition_LT."3. Reduce %";
                SalesHeader."BET FN Discount 4 Pctg" := SupplierCondition_LT."4. Reduce %";
                SalesHeader."BET FN Discount 5 Pctg" := SupplierCondition_LT."5. Reduce %";
                SalesHeader."BET FN Whole Discount Pctg" := SupplierCondition_LT."Whole Reduce %";
                CalculateReduce_FN(SalesHeader);
            end;
    end;

    /// <summary>
    /// UpdateOrderTypeVariable_FN.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="xSalesHeader"></param>
    procedure UpdateOrderTypeVariable_FN(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header")
    var
        OrderType_LT: Record "BET FN Order Type";
        OrderTypeRequiresInventoryCheckErr: Label 'The change was prevented because the order type %1 requires an inventory check.\\Changes in an order type without inventory check are allowed.', Comment = '%1';
        OrderTypeRequiresSeasonColoursCheckErr: Label 'The change was prevented because the order type %1 requires a season colours check.\\Changes in an order type without season colours check are allowed.', Comment = '%1';
    begin
        if xSalesHeader."BET FN Order Type Variable" <> SalesHeader."BET FN Order Type Variable" then
            if SalesHeader."BET FN Order Type Variable" <> '' then begin
                OrderType_LT.Get(OrderType_LT.Type::Sale, SalesHeader."BET FN Order Type Variable");
                if OrderType_LT."Check Availability" then
                    ErrorIfSalesLinesExist_FN(SalesHeader, SalesHeader.FieldCaption("BET FN Order Type Variable"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, SalesHeader."BET FN Order Type Variable"));
                if OrderType_LT."Check Season Colours" then
                    ErrorIfSalesLinesExist_FN(SalesHeader, SalesHeader.FieldCaption("BET FN Order Type Variable"), StrSubstNo(OrderTypeRequiresSeasonColoursCheckErr, SalesHeader."BET FN Order Type Variable"));
            end else
                ErrorIfSalesLinesExist_FN(SalesHeader, SalesHeader.FieldCaption("BET FN Order Type Variable"), StrSubstNo(OrderTypeRequiresInventoryCheckErr, SalesHeader."BET FN Order Type Variable"));
    end;

    /// <summary>
    /// UpdateAgentNo_FN.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="xSalesHeader"></param>
    procedure UpdateAgentNo_FN(var SalesHeader: Record "Sales Header"; var xSalesHeader: Record "Sales Header")
    var
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateSalesLines: Boolean;
        RecreateProvLinesMsg: Label 'If you change %1, the existing commission lines will be deleted and new commission lines based on the new information on the header will be created.\\Do you want to continue?', Comment = '%1: FieldCaption';
    begin
        SalesHeader.TestField(Status, SalesHeader.Status::Open);

        if (SalesHeader."BET FN Agent No" <> xSalesHeader."BET FN Agent No") and
          (SalesHeader."BET FN Agent No" <> '')
        then begin
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            if BETFNDocumentCommissionLn.IsEmpty() then
                UpdateSalesLines := true
            else
                if SalesHeader.GetHideValidationDialog() then
                    UpdateSalesLines := true
                else
                    UpdateSalesLines := ConfirmManagement.GetResponse(StrSubstNo(RecreateProvLinesMsg, SalesHeader.FieldCaption("BET FN Agent No")), false);
        end;

        if UpdateSalesLines then
            SalesHeader.UpdateSalesLines(CopyStr(SalesHeader.FieldCaption("BET FN Agent No"), 1, 100), false);
    end;

    /// <summary>
    /// UpdatePriority_FN.
    /// </summary>
    /// <param name="SalesHeader">Current Sales Header record.</param>
    procedure UpdatePriority_FN(var SalesHeader: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("BET FN Priority", SalesHeader."BET FN Priority");
    end;

    /// <summary>
    /// Handle scan field validation for sales order - returns success/error without throwing errors
    /// </summary>
    /// <param name="Barcode">The scanned barcode value</param>
    /// <param name="SalesHeader">VAR Sales Header record</param>
    /// <param name="Cancel">Cancel flag</param>
    /// <param name="OpenMatrix">Open matrix flag</param>
    /// <param name="ErrorText">VAR Error text if operation failed</param>
    /// <returns>True if successful, False if error occurred</returns>
    procedure HandleScanFieldValidate(Barcode: Code[20]; var SalesHeader: Record "Sales Header"; Cancel: Boolean; OpenMatrix: Boolean; var ErrorText: Text): Boolean
    var
        BETFNInsertSalesLineRunner: Codeunit "BET FN Insert SalesLine Runner";
    begin
        BETFNInsertSalesLineRunner.SetParameters(Barcode, SalesHeader, Cancel, OpenMatrix);

        if not BETFNInsertSalesLineRunner.Run() then begin
            ErrorText := GetLastErrorText();
            exit(false);
        end;

        exit(true);
    end;

    procedure SetReturnReasonText(var ReturnReasonText: Text[100]; ReturnCode: Code[10])
    var
        ReturnReason: Record "Return Reason";
    begin
        ReturnReasonText := '';
        if ReturnCode <> '' then begin
            ReturnReason.Get(ReturnCode);
            ReturnReasonText := ReturnReason.Description;
        end;
    end;

    procedure SetVASVisibility(SalesHeader: Record "Sales Header"; var VASFactboxVisibleDocument: Boolean; var VASFactboxVisibleItem: Boolean)
    var
        BETFNValueAddedServicesAssigned: Record "BET FN Value Added Serv. Ass.";
        SalesLine: Record "Sales Line";
    begin
        //Visibility of VAS Factbox for whole order
        BETFNValueAddedServicesAssigned.Reset();
        BETFNValueAddedServicesAssigned.SetRange("Source Table", Database::"Sales Header");
        BETFNValueAddedServicesAssigned.SetRange("Source SystemId", SalesHeader.SystemId);
        if BETFNValueAddedServicesAssigned.IsEmpty() then
            VASFactboxVisibleDocument := false
        else
            VASFactboxVisibleDocument := true;

        //Visibility of VAS Factbox for sales lines  
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                BETFNValueAddedServicesAssigned.Reset();
                BETFNValueAddedServicesAssigned.SetRange("Source Table", Database::"Sales Line");
                BETFNValueAddedServicesAssigned.SetRange("Source SystemId", SalesLine.SystemId);
                if not BETFNValueAddedServicesAssigned.IsEmpty() then begin
                    VASFactboxVisibleItem := true;
                    exit;
                end;
            until SalesLine.Next() = 0;
        VASFactboxVisibleItem := false;
    end;

    procedure SetReceivingAddressFieldsEditable(SalesHeader: Record "Sales Header"; var ReceivingAddressFieldsEditable: Boolean)
    var
        BETFNSalesChannel: Record "BET FN Sales Channel";
    begin
        ReceivingAddressFieldsEditable := BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code") and BETFNSalesChannel."Use Receiving Address";
    end;

    /// <summary>
    /// CheckOrderTypeMandatory.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    procedure CheckOrderTypeMandatory(SalesHeader: Record "Sales Header")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckOrderTypeMandatory(SalesHeader, IsHandled);
        if IsHandled then
            exit;

        if SalesHeader."Document Type" <> SalesHeader."Document Type"::Order then
            exit;

        FashionSetup.Get();
        if FashionSetup."Use Order Type (Variable) Sal." then
            SalesHeader.TestField("BET FN Order Type Variable");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateShipmentDate(var SalesHeader: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSalesHeader(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfShipToAddressesExist(Customer: Record Customer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindItemInsertSalesLineFromItemNo2(var ItemNo2: Code[20]; SalesHeader: Record "Sales Header"; var OpenMatrix: Boolean; var ItemNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesLineFromItemNo2(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateLineDiscount_CalculateReduce(SalesHeader_PT: Record "Sales Header"; var SalesLine_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateSalesLineByChangedFieldName(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; ChangedFieldName_P: Text[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateLines(var SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var UpdateLines: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesCommissionLines(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcDueDate2(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean; var IsHandledLocal: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCalculateReduceFN(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckOrderTypeMandatory(SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;
}

