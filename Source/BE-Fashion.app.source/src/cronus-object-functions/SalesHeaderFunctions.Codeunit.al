codeunit 5079400 "Sales Header Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Auslagerung aus T36 in Fkt. InitSalesHeader_FN, ModifySalesHeader_FN, UpdateSalesLineByChangedFieldName_FN
    // beterna USC 01.02.2018 - Auslagerung aus C80 in Fkt. BeforeInsertShptHeaderFromSalesHeader_FN
    // beterna SFI 09.07.18 - Saisonfarben prüfen, new fkt CheckSeasonColour
    // beterna SKe 16.04.2019 - BeforeInsertShptHeaderFromSalesHeader_FN() nach CU 5079437 verschoben.
    // beterna KWE 26.07.2019 - Fkt. "CalculateReduce_FN", "SetNoStyle_FN", "SetShipDateStyle_FN",
    //                          "GetLastScanInformation_FN", "InsertSalesLineFromItemNo2_FN",
    //                          "PostMarkedDocuments_FN", "IsReorder_FN", "CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN",
    //                          "UpdatePmtDiscDate_FN", "ErrorIfSalesLinesExist_FN" aus TAB36 übernommen
    // beterna KWE 20.08.2019 - "OnBeforeDelete_FN", "OnAfterValidatePromisedDeliveryDate_FN", "OnAfterValidateShiptoCountryRegionCode_FN",
    //                          "OnAfterValidateDocumentDate_FN", "OnAfterValidateShipmentMethodCode_FN", "OnAfterValidateOrderDate_FN",
    //                          "OnAfterValidateShiptoCode_FN", "OnAfterValidateDueDate_FN", "OnAfterValidateShipmentDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN", "CalcDueDateStartingDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN" aus TAB36 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure InitSalesHeader_FN(var SalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna USC 01.02.2018
        FashionSetup_LT.Get();
        SalesHeader_PT."Order Season" := FashionSetup_LT."Current Sales Season";
    end;

    [Scope('OnPrem')]
    procedure SetModificationFieldsOnSalesHeader_FN(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna USC 01.02.2018
        // set modification fields
        SalesHeader_PT."Last Modification User ID" := UserId();
        SalesHeader_PT."Last Modification Date" := WorkDate();
        SalesHeader_PT."Last Modification Time" := Time();

    end;

    [Scope('OnPrem')]
    procedure UpdateSalesLineByChangedFieldName_FN(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; ChangedFieldName_P: Text[100])
    begin
        // beterna USC 01.02.2018
        // update sales line fields with values from sales header
        case ChangedFieldName_P of
            SalesHeader_PT.FieldName(SalesHeader_PT."Location Code"):
                SalesLine_PT.Validate(SalesLine_PT."Location Code", SalesHeader_PT."Location Code");
            SalesHeader_PT.FieldName(SalesHeader_PT."Agent No."):
                if (SalesLine_PT."Shipment No." = '') and (SalesLine_PT."Shipment Line No." = 0) and
                    (SalesLine_PT."Return Receipt No." = '') and (SalesLine_PT."Return Receipt Line No." = 0)
                then
                    SalesLine_PT.Validate("Agent No.", SalesHeader_PT."Agent No.");
            SalesHeader_PT.FieldName(SalesHeader_PT."Order Type (fix)"):
                SalesLine_PT.Validate("Order Type (fix)", SalesHeader_PT."Order Type (fix)");
            SalesHeader_PT.FieldName(SalesHeader_PT."Option Order"):
                SalesLine_PT.Validate("Option Order", SalesHeader_PT."Option Order");
            SalesHeader_PT.FieldName(SalesHeader_PT."Option Order End Date"):
                SalesLine_PT.Validate("Option Order End Date", SalesHeader_PT."Option Order End Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."Customer Type"):
                SalesLine_PT.Validate("Customer Type", SalesHeader_PT."Customer Type");
            SalesHeader_PT.FieldName(SalesHeader_PT."Business Type"):
                SalesLine_PT.Validate("Business Type", SalesHeader_PT."Business Type");
            SalesHeader_PT.FieldName(SalesHeader_PT."Order Date"):
                SalesLine_PT.Validate("Order Date", SalesHeader_PT."Order Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."Due Date"):
                SalesLine_PT.Validate("Due Date", SalesHeader_PT."Due Date");
            SalesHeader_PT.FieldName(SalesHeader_PT."Whole Discount %"):
                SalesLine_PT.Validate("Line Discount %", SalesHeader_PT."Whole Discount %");
            SalesHeader_PT.FieldName(SalesHeader_PT."Order Season"):
                SalesLine_PT.Validate("Order Season", SalesHeader_PT."Order Season");
            SalesHeader_PT.FieldName(SalesHeader_PT."Order Type (variable)"):
                SalesLine_PT.Validate("Order Type (variable)", SalesHeader_PT."Order Type (variable)");
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateReduce_FN(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        DiscardChangesErr: Label 'Discard Changes.';
        UpdatePurchaseLinesQst: Label 'Update Purchase Lines?';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        case SalesHeader_PT."Discount Type" of
            SalesHeader_PT."Discount Type"::Addition:
                SalesHeader_PT."Whole Discount %" := SalesHeader_PT."1. Discount %" +
                                    SalesHeader_PT."2. Discount %" +
                                    SalesHeader_PT."3. Discount %" +
                                    SalesHeader_PT."4. Discount %" +
                                    SalesHeader_PT."5. Discount %";

            SalesHeader_PT."Discount Type"::"Chain Discount":
                SalesHeader_PT."Whole Discount %" := (1 - (1 - SalesHeader_PT."1. Discount %" / 100) *
                                         (1 - SalesHeader_PT."2. Discount %" / 100) *
                                         (1 - SalesHeader_PT."3. Discount %" / 100) *
                                         (1 - SalesHeader_PT."4. Discount %" / 100) *
                                         (1 - SalesHeader_PT."5. Discount %" / 100)
                                          ) * 100;
        end;

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if SalesLine_LT.Find('-') then
            if Confirm(UpdatePurchaseLinesQst, true) then
                repeat
                    SalesLine_LT.Validate("Line Discount %", SalesHeader_PT."Whole Discount %");
                    SalesLine_LT.Modify();
                until SalesLine_LT.Next() = 0
            else
                Error(DiscardChangesErr);

    end;

    [Scope('OnPrem')]
    procedure SetNoStyle_FN(SalesHeader_PT: Record "Sales Header"): Text
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        if SalesHeader_PT.Status = SalesHeader_PT.Status::Open then
            exit('Attention');
        exit('Standard');
    end;

    [Scope('OnPrem')]
    procedure SetShipDateStyle_FN(SalesHeader_PT: Record "Sales Header"): Text
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        if SalesHeader_PT."Outstanding Order Quantity" > 0 then
            if SalesHeader_PT."Shipment Date" <= WorkDate() then
                exit('Attention')
            else
                if SalesHeader_PT."Shipment Date" <= WorkDate() + 10 then
                    exit('AttentionAccent');
        exit('Standard');
    end;

    [Scope('OnPrem')]
    procedure GetLastScanInformation_FN(SalesHeader_PT: Record "Sales Header"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        EAN_LT: Record EAN;
        IdentCard_LT: Record "Ident Card";
        ColoursAssigned_LT: Record "Colours Assigned";
        SalesLine_LT: Record "Sales Line";
        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
        ItemNo_L: Code[20];
        VariantCode_L: Code[10];
        SourceTable_L: Integer;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        // Aufruf in VK Belegen, wo gescannt werden kann
        // BEDAV USC 26.10.15 LastScanColour_P Code10 => Code35
        // beterna DAN 28.09.17..
        SourceTable_L := BarcodeScanMgt_LC.CheckBarcode(EAN_P, ItemNo_L, VariantCode_L);
        if SourceTable_L = 0 then
            exit;

        case SourceTable_L of
            Database::EAN:
                begin
                    EAN_LT.Get(EAN_P);
                    LastScanItemNo_P := EAN_LT."Item No.";
                    LastScanItemDescription_P := EAN_LT.Description;
                    LastScanSize_P := EAN_LT.Size;
                    LastScanColour_P := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := EAN_LT.Code;
                end;
            Database::"Ident Card":
                begin
                    IdentCard_LT.Get(EAN_P);
                    LastScanItemNo_P := IdentCard_LT."Item No.";
                    LastScanItemDescription_P := IdentCard_LT.Description;
                    LastScanSize_P := IdentCard_LT.Size;
                    LastScanColour_P := IdentCard_LT.Colour;  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                    LastEAN_P := IdentCard_LT."No.";
                end;
        end;

        //ColoursAssigned_LT.GET(EAN_LT."Item No.",EAN_LT."Colour Code");  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
        ColoursAssigned_LT.Get(LastScanItemNo_P, LastScanColour_P);
        // ..beterna DAN 28.09.17
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        //SalesLine_LT.SETRANGE("EAN-Code",EAN_LT.Code);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", ItemNo_L);
        SalesLine_LT.SetRange("Variant Code", VariantCode_L);
        SalesLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := SalesLine_LT.Quantity;

        //SalesLine_LT.SETRANGE("EAN-Code");
        SalesLine_LT.SetRange("No.");
        SalesLine_LT.SetRange("Variant Code");
        SalesLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := SalesLine_LT.Quantity;
    end;

    [Scope('OnPrem')]
    procedure InsertSalesLineFromItemNo2_FN(var ItemNo_P: Code[20]; SalesHeader_PT: Record "Sales Header"; OpenMatrix_P: Boolean)
    var
        SalesLine_LT: Record "Sales Line";
        Item_LT: Record Item;
        CommissionMgt_LC: Codeunit "Commission Mgt.";
        SlsLineMatrix_LP: Page "Sls. Line Matrix";
        NextLineNo_L: Integer;
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36

        // BEDAV SF 17.04.15
        if ItemNo_P = '' then
            exit;

        SalesHeader_PT.TestField(Status, SalesHeader_PT.Status::Open);

        Item_LT.SetCurrentKey("No. 2");
        Item_LT.SetRange("No. 2", ItemNo_P);

        if Item_LT.IsEmpty() then
            if not Item_LT.Get(ItemNo_P) then
                exit
            else
                Item_LT.FindFirst();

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
        SalesLine_LT.Insert(true);

        SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.Validate("No.", Item_LT."No.");
        SalesLine_LT.Modify();

        if SalesLine_LT."Agent No." <> '' then
            CommissionMgt_LC.CreateSalesCommissionLines(SalesLine_LT);

        if OpenMatrix_P then begin
            Commit();
            IF SlsLineMatrix_LP.SetSalesLine(SalesLine_LT, false, true) THEN
                SlsLineMatrix_LP.RunModal();
        end;
    end;

    [Scope('OnPrem')]
    procedure PostMarkedDocuments_FN(var SalesHeader_PT: Record "Sales Header"; Print_P: Boolean; AskConfirm_P: Boolean)
    var
        SalesPostPrint_LC: Codeunit "Sales-Post + Print";
        PostAndPrintMarkedQst: Label 'Would you like to post and print the %1 marked %2?', Comment = '%1 %2';
        PostMarkedQst: Label 'Would you like to post the %1 marked %2?', Comment = '%1 %2';
        WrongDocumentTypeForPostingErr: Label 'No posting with document type %1', Comment = '%1';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        // BEDAV SF 17.04.15
        SalesHeader_PT.FindSet(true, false);
        if SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Quote,
                                              SalesHeader_PT."Document Type"::"Blanket Order",
                                              SalesHeader_PT."Document Type"::Order,
                                              SalesHeader_PT."Document Type"::"Return Order"] then
            Error(WrongDocumentTypeForPostingErr, Format(SalesHeader_PT."Document Type"));

        //SalesHeader_PT.SETRANGE("Document Type",SalesHeader_PT."Document Type"::Invoice);
        if AskConfirm_P then
            if Print_P then
                if not Confirm(StrSubstNo(PostAndPrintMarkedQst, SalesHeader_PT.Count(), Format(SalesHeader_PT."Document Type"))) then
                    exit
                else
                    if not Confirm(StrSubstNo(PostMarkedQst, SalesHeader_PT.Count(), Format(SalesHeader_PT."Document Type"))) then
                        exit;

        SalesHeader_PT.FindSet(true, false);
        repeat
            Clear(SalesPostPrint_LC);

            Codeunit.Run(Codeunit::"Sales-Post", SalesHeader_PT);
            Commit();

            if Print_P then
                SalesPostPrint_LC.GetReport(SalesHeader_PT);
            Commit();
        until SalesHeader_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure IsReorder_FN(SalesHeader_PT: Record "Sales Header"): Boolean
    var
        OrderType_LT: Record "Order Type";
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36

        // BEDAV SF 04.05.15
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit(false);

        if OrderType_LT.Get(OrderType_LT.Type::Sale, SalesHeader_PT."Order Type (variable)") and
          OrderType_LT."Check Availability"
        then
            exit(true);

        exit(false);
    end;

    [Scope('OnPrem')]
    procedure CheckSalesInvoiceOrCRMemoItemWithoutShipment_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        Customer1_LT: Record Customer;
        Customer2_LT: Record Customer;
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemsWithoutShipmentNotAllowedErr: Label 'Document with items without a shipment is not allowed (Document %1, line %2) for location %3.', Comment = '%1 %2 %3';
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        // BEDAV FL 23.02.16
        // Rechnungen / Gutschriften dürfen nur Artikelzeilen haben bei denen eine Lieferung wurde
        if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::Invoice, SalesHeader_PT."Document Type"::"Credit Memo"]) then
            exit;

        Customer1_LT.Get(SalesHeader_PT."Sell-to Customer No.");
        Customer2_LT.Get(SalesHeader_PT."Bill-to Customer No.");
        if (Customer1_LT."Transfer Customer" = true) and
           (Customer2_LT."Transfer Customer" = true) then
            exit;                                                 // wenn beide Debitoren Umlagerungsdebitoren sind keine Prüfung

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("No.", '<>%1', '');
        SalesLine_LT.SetFilter("Variant Code", '<>%1', '');
        SalesLine_LT.SetRange("Is Innercompany Posting", false);  // Fashion BEDAV TJ 13.02.17 wenn Innercompanybuchung Prüfung nicht notewendig, da Rechnung und Gutschrift ohne Lieferung erzeugt werden
        case true of
            SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Invoice:
                SalesLine_LT.SetRange("Shipment No.", '');
            SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo":
                SalesLine_LT.SetRange("Return Receipt No.", '');
        end;
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.FindSet();
            repeat
                // BEDAV DAN 17.10.16 Beachten Service Artikel ..
                Item_LT.Get(SalesLine_LT."No.");
                if Item_LT.Type = Item_LT.Type::Inventory then begin
                    // ..BEDAV DAN 17.10.16
                    Location_LT.Get(SalesLine_LT."Location Code");
                    if ((SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Invoice) and (not Location_LT."Allow Sales Inv. with ItemShip")) or
                     ((SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::"Credit Memo") and (not Location_LT."Allow Sales CrM. with ItemShip"))
                    then
                        Error(ItemsWithoutShipmentNotAllowedErr, SalesLine_LT."Document No.", SalesLine_LT."Line No.", SalesLine_LT."Location Code");
                end;     // BEDAV DAN 17.10.16
            until SalesLine_LT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdatePmtDiscDate_FN(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna KWE 26.07.2019
        // Übernommen aus TAB36
        // Updates the payment discount date to due date if discount % is zero
        if SalesHeader_PT."Payment Discount %" = 0 then
            // credit memo and return order behave different
            if not (SalesHeader_PT."Document Type" in [SalesHeader_PT."Document Type"::"Credit Memo", SalesHeader_PT."Document Type"::"Return Order"]) then
                SalesHeader_PT."Pmt. Discount Date" := SalesHeader_PT."Due Date";
    end;

    [Scope('OnPrem')]
    procedure ErrorIfSalesLinesExist_FN(SalesHeader_PT: Record "Sales Header"; ChangedFieldName_P: Text; CustomText_P: Text)
    var
        SalesLinesExistErr: Label 'You can not change field %1 on the sales header, because sales lines exists.', Comment = '%1';
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB36
        // BEDAV SF 22.04.15
        if CustomText_P <> '' then
            CustomText_P := '\\' + CustomText_P;
        if SalesHeader_PT.SalesLinesExist() and not SalesHeader_PT.GetHideValidationDialog() then
            Error(SalesLinesExistErr + CustomText_P, ChangedFieldName_P);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidatePromisedDeliveryDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // validate "Shipmend Date" with "Promised Delivery Date"
        // Übernommen aus TAB36 "Sales Header" Promised Delivery Date - OnValidate().
        SalesHeader_PT.Validate(SalesHeader_PT."Shipment Date", SalesHeader_PT."Promised Delivery Date");
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateShiptoCountryRegionCode_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 20.08.2019
        // update "Ship-to Country/Region Code" on sales line
        // Übernommen aus TAB36 "Sales Header" Ship-to Country/Region Code - OnValidate().
        // ToDo Refactoring notwendig über UpdateSalesLine
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("Ship-to Country/Region Code", SalesHeader_PT."Ship-to Country/Region Code");

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateDocumentDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Document Date - OnValidate().
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT.Validate(SalesHeader_PT."Valuta Days");
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateShipmentMethodCode_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Shipment Method Code - OnValidate().
        SalesHeader_PT.Validate(SalesHeader_PT."Valuta Days");
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateOrderDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // update "Order Date" on sales line
        // Übernommen aus TAB36 "Sales Header" Order Date - OnValidate().
        SalesHeader_PT.UpdateSalesLines(SalesHeader_PT.FieldCaption(SalesHeader_PT."Order Date"), false);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateShiptoCode_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna KWE 20.08.2019
        // update "Ship-to Code" on sales line
        // Übernommen aus TAB36 "Sales Header" Ship-to Code - OnValidate().
        // ToDo Refactoring notwendig über UpdateSalesLine
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        if not SalesLine_LT.IsEmpty() then
            SalesLine_LT.ModifyAll("Ship-to Code", SalesHeader_PT."Ship-to Code");

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateDueDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // update "Due Date"" on sales line
        // Übernommen aus TAB36 "Sales Header" Due Date - OnValidate().

        SalesHeader_PT.UpdateSalesLines(SalesHeader_PT.FieldCaption(SalesHeader_PT."Due Date"), false);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateShipmentDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 20.08.2019
        // validate "Valuta Days"
        // Übernommen aus TAB36 "Sales Header" Shipment Date - OnValidate().
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT.Validate(SalesHeader_PT."Valuta Days");
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        PaymentTerms_LT.Get(SalesHeader_PT."Payment Terms Code");
        if DueDateCalcStartingDate_L <> 0D then
            SalesHeader_PT."Due Date" := CalcDate(PaymentTerms_LT."Due Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(var SalesHeader_PT: Record "Sales Header"; var xSalesHeader_PT: Record "Sales Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().

        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        PaymentTerms_LT.Get(SalesHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            SalesHeader_PT."Pmt. Discount Date" := CalcDate(PaymentTerms_LT."Discount Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(var SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 20.08.2019
        // "Due Date"-calculation using payment terms
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().

        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(SalesHeader_PT);

        SalesHeader_PT.Validate(SalesHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure SetDeletedManually(var SalesHeader_PT: Record "Sales Header")
    begin
        // beterna SKe 02.09.2019
        // Set "Deleted manually"
        if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
            SalesHeader_PT."Deleted manually" := true;
    end;

    [Scope('OnPrem')]
    procedure SetTransferCustomerFields(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set transfer customer fields
        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order,
            SalesHeader_PT."Document Type"::"Return Order":
                begin
                    SalesHeader_PT."Transfer Customer" := Customer_PT."Transfer Customer";
                    SalesHeader_PT."Transfer Cust. Location Code" := Customer_PT."Transfer Cust. Location Code";
                end;
            SalesHeader_PT."Document Type"::Invoice,
                SalesHeader_PT."Document Type"::"Credit Memo":
                if Customer_PT."Transfer Customer" and (Customer_PT."Transfer Cust. Location Code" <> '') then
                    SalesHeader_PT.Validate(SalesHeader_PT."Location Code", Customer_PT."Transfer Cust. Location Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure SetBlockReasonFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Customer Block Reason Code"
        SalesHeader_PT."Customer Block Reason Code" := Customer_PT."Customer Block Reason Code"; // BEDAV FD 26.01.17
    end;

    [Scope('OnPrem')]
    procedure SetBlockOrderFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Block Order"
        SalesHeader_PT.Validate(SalesHeader_PT."Block Order", Customer_PT."Block Order");
    end;

    [Scope('OnPrem')]
    procedure SetShipToCountryRegionCodeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Ship-to Country/Region Code" #deprecated
        // WITH SalesHeader_PT DO BEGIN
        //  "Ship-to Country/Region Code" := Customer_PT."Country/Region Code"; // beterna YB 04.09.17
        // END;
    end;

    [Scope('OnPrem')]
    procedure SetPriorityFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Priority"
        SalesHeader_PT.Priority := Customer_PT.Priority;
    end;

    [Scope('OnPrem')]
    procedure SetCustomerTypeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Customer Type"
        SalesHeader_PT."Customer Type" := Customer_PT."Customer Type";
    end;

    [Scope('OnPrem')]
    procedure SetBusinessTypeFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Business Type"
        SalesHeader_PT."Business Type" := Customer_PT."Business Type";
    end;

    [Scope('OnPrem')]
    procedure SetInvoiceSettingsFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Invoice Copies" #deprecated
        SalesHeader_PT."Invoice Copies" := Customer_PT."Invoice Copies";
    end;

    [Scope('OnPrem')]
    procedure SetAgentNoFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Agent No."
        SalesHeader_PT.Validate(SalesHeader_PT."Agent No.", Customer_PT."Agent No.");
    end;

    [Scope('OnPrem')]
    procedure SetSupplierConditionFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Supplier Condition"
        if Customer_PT."Def. Condition" <> '' then
            SalesHeader_PT.Validate(SalesHeader_PT."Supplier Condition", Customer_PT."Def. Condition");
    end;

    [Scope('OnPrem')]
    procedure SetDefShipToAddrFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set "Def. Ship-To-Address"
        if Customer_PT."Def. Ship-To-Address" <> '' then
            SalesHeader_PT.Validate(SalesHeader_PT."Ship-to Code", Customer_PT."Def. Ship-To-Address");
    end;

    [Scope('OnPrem')]
    procedure SetWhseShipSettingsFromCustomer(var SalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 02.09.2019
        // Set whse ship settings.
        SalesHeader_PT."Per Order one Whs.Shipment" := Customer_PT."Per Order one Whs.Shipment";
        //BEDAV LT 27.04.15
        SalesHeader_PT."Only One Shipment allowed" := Customer_PT."Only One Shipment allowed";

    end;

    [Scope('OnPrem')]
    procedure CheckIfShipToAddressesExist(Customer_PT: Record Customer)
    var
        ShiptoAddress_LT: Record "Ship-to Address";
        MyNotification_L: Notification;
        MultipleShippingAddressesExistMsg: Label 'Multiple shipping addresses exist for customer %1.', Comment = '%1';
    begin
        // beterna SKe 03.09.2019
        // check if additional shipping adresses exist
        ShiptoAddress_LT.Reset();
        ShiptoAddress_LT.SetRange("Customer No.", Customer_PT."No.");
        if not ShiptoAddress_LT.IsEmpty() then begin
            MyNotification_L.Message := StrSubstNo(MultipleShippingAddressesExistMsg, Customer_PT."No.");
            MyNotification_L.Scope := NotificationScope::LocalScope;
            MyNotification_L.Send();
        end;
    end;

    [Scope('OnPrem')]
    procedure ClearSupplierCondition(SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; Customer_PT: Record Customer)
    begin
        // beterna SKe 03.09.2019
        // Clear "Supplier Condition" - bei nachträglichem Wechsel Debitor, Kondition zurücksetzen, da sonst ggf. falsche Rabatte im Kopf.
        if (SalesHeader_PT."Sell-to Customer No." <> xSalesHeader_PT."Sell-to Customer No.") and
               (xSalesHeader_PT."Sell-to Customer No." <> '')
            then
            if SalesHeader_PT."Supplier Condition" <> '' then
                SalesHeader_PT.Validate(SalesHeader_PT."Supplier Condition", '');
    end;

    [Scope('OnPrem')]
    procedure SkipUpdateAmounts(SalesHeader_PT: Record "Sales Header"; xSalesHeader_PT: Record "Sales Header"; CurrFieldNo_P: Integer; var IsHandled_P: Boolean)
    begin
        // beterna SKe 04.09.2019
        // skip update amounts on sales line for performance reasons (whse shipment posting).
        // amounts will be updated while sales order gets released anyway
        if (SalesHeader_PT."VAT Base Discount %" = xSalesHeader_PT."VAT Base Discount %") then
            IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure SkipCheckCreditLimit(var SalesHeader_PT: Record "Sales Header"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 05.09.2019
        // skip credit limit check for temporary records (FN price finding GetSalesPrice_FN() uses temporary sales header).
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckSeasonColour(Type_P: Option; OrderType_P: Code[10]): Boolean
    var
        OrderType_LT: Record "Order Type";
    begin
        // Fashion beterna SFI 09.07.18 Matrix Mgt, und T37
        if not OrderType_LT.Get(Type_P, OrderType_P) then
            exit(false);

        if not OrderType_LT."Check Season Colours" then
            exit(false);

        exit(true);
    end;

    local procedure CalcDueDateStartingDate_FN(SalesHeader_PT: Record "Sales Header") DueDateCalcStartingDate_L: Date
    begin
        // beterna KWE 20.08.2019
        // Übernommen aus TAB36 "Sales Header" Payment Terms Code - OnValidate().
        if SalesHeader_PT."Valuta Date" <> 0D then
            DueDateCalcStartingDate_L := SalesHeader_PT."Valuta Date"
        else
            if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
                DueDateCalcStartingDate_L := SalesHeader_PT."Shipment Date"
            else
                DueDateCalcStartingDate_L := SalesHeader_PT."Document Date";
    end;
}

