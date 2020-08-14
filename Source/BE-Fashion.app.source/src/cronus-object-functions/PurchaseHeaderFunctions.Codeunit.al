codeunit 5079402 "Purchase Header Functions"
{
    // beterna USC 01.02.2018 - Objekt angelegt
    // beterna USC 01.02.2018 - Auslagerung aus T38 InitPurchaseHeader_FN
    // beterna USC 02.02.2018 - Auslagerung aus C90 in Fkt. BeforeInsertRcptHeaderFromPurchHeader
    // beterna CLI 15.10.2018 - Auslagerung aus C90 in Fkt. BeforeReturnShptHeaderInsert
    // beterna CLI 17.10.2018 - Auslagerung aus T38 in Fkt. CheckPurchaseInvoiceOrCRMemoItemWithoutShipment_FN
    // beterna KWE 06.08.2019 - Fkt. "CalculateReduce_FN", "ResetConsignmentInvoice_FN", "CalcLeadTime_FN",
    //                          "SetExpRecptDateStyle_FN" aus TAB38 ausgelagert
    // beterna KWE 23.08.2019 - "OnBeforeValidateEmptySellToCustomerAndLocation_FN", "OnAfterValidateExpectedReceiptDate_FN",
    //                          "OnAfterValidateLeadTimeCalculation_FN", "OnBeforeValidateDocumentDate_FN",
    //                          "OnUpdatePurchLinesByChangedFieldName_FN", "RecreateCommissionLines_FN",
    //                          "OnBeforeValidateDueDate_FN", "OnBeforeValidateVendorOrderNo_FN",
    //                          "OnAfterUpdateInboundWhseHandlingTime_FN", "OnValidatePaymentTermsCodeBeforeValidateDueDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN", "OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" aus TAB38 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen

    Permissions = TableData "Item Ledger Entry" = rm;

    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure InitPurchaseHeader_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna USC 01.02.2018
        // aus T38
        if FashionSetup_LT.Get() then
            PurchaseHeader_PT."Order Season" := FashionSetup_LT."Current Purchase Season";
        PurchaseHeader_PT."Send as EDI" := true;
    end;

    [Scope('OnPrem')]
    procedure GetReceiptHeaders_FN(PurchInvHeader_PT: Record "Purchase Header")
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        GetPurchRcpts_LP: Page "Get Purch. Receipts";
    begin
        // beterna SKe 17.07.2019
        // aus PAG 5079392 Fashion Purch. Invoice Subform
        // Lieferscheine holen
        PurchInvHeader_PT.TestField("Document Type", PurchInvHeader_PT."Document Type"::Invoice);
        PurchInvHeader_PT.TestField("Buy-from Vendor No.");

        PurchInvHeader_PT.TestField("Document Type", PurchInvHeader_PT."Document Type"::Invoice);
        PurchInvHeader_PT.TestField(Status, PurchInvHeader_PT.Status::Open);
        PurchRcptLine_LT.SetCurrentKey("Pay-to Vendor No.");
        PurchRcptLine_LT.SetRange("Pay-to Vendor No.", PurchInvHeader_PT."Pay-to Vendor No.");
        PurchRcptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
        PurchRcptLine_LT.SetRange("Complete in Invoice", false);
        PurchRcptLine_LT.SetRange("Currency Code", PurchInvHeader_PT."Currency Code");

        Clear(GetPurchRcpts_LP);
        GetPurchRcpts_LP.LookupMode := true;
        GetPurchRcpts_LP.FillTempRecord(PurchInvHeader_PT);
        GetPurchRcpts_LP.Run();
    end;

    [Scope('OnPrem')]
    procedure CalculateReduce_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        DiscardChangesErr: Label 'Discard Changes.';
        UpdatePurchaseLinesQst: Label 'Update Purchase Lines?';
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB38
        case PurchaseHeader_PT."Discount Type" of
            PurchaseHeader_PT."Discount Type"::Addition:
                PurchaseHeader_PT."Total Discount %" := PurchaseHeader_PT."1. Discount %" +
                                    PurchaseHeader_PT."2. Discount %" +
                                    PurchaseHeader_PT."3. Discount %" +
                                    PurchaseHeader_PT."4. Discount %" +
                                    PurchaseHeader_PT."5. Discount %";

            PurchaseHeader_PT."Discount Type"::"Chain Discount":
                PurchaseHeader_PT."Total Discount %" := (1 - (1 - PurchaseHeader_PT."1. Discount %" / 100) *
                                         (1 - PurchaseHeader_PT."2. Discount %" / 100) *
                                         (1 - PurchaseHeader_PT."3. Discount %" / 100) *
                                         (1 - PurchaseHeader_PT."4. Discount %" / 100) *
                                         (1 - PurchaseHeader_PT."5. Discount %" / 100)
                                          ) * 100;
        end;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        if PurchaseLine_LT.Find('-') then
            if Confirm(UpdatePurchaseLinesQst, true) then
                repeat
                    PurchaseLine_LT.Validate("Line Discount %", PurchaseHeader_PT."Total Discount %");
                    PurchaseLine_LT.Modify();
                until PurchaseLine_LT.Next() = 0
            else
                Error(DiscardChangesErr);

    end;

    [Scope('OnPrem')]
    procedure ResetConsignmentInvoice_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        ConsiInvEntries_LT: Record "Consignment Invoice Entry";
        ItemLedgEntries_LT: Record "Item Ledger Entry";
    begin
        // beterna KWE 06.08.2019
        // Reset consignment invoice entries
        // Orig: TAB38 Purchase Header
        if not ((PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Invoice) and (PurchaseHeader_PT."Purchase Type" = PurchaseHeader_PT."Purchase Type"::"Consigned Goods")) then
            exit;

        ConsiInvEntries_LT.Reset();
        ConsiInvEntries_LT.SetRange(ConsiInvEntries_LT."Document Type", PurchaseHeader_PT."Document Type");
        ConsiInvEntries_LT.SetRange(ConsiInvEntries_LT."Document No.", PurchaseHeader_PT."No.");
        if ConsiInvEntries_LT.Find('-') then
            repeat
                ItemLedgEntries_LT.Get(ConsiInvEntries_LT."Item Ledger Entry No.");
                if ItemLedgEntries_LT."Consign. Invoice Qty." <= ConsiInvEntries_LT."Consigm. Invoice Qty." then
                    ItemLedgEntries_LT."Consign. Invoice Qty." :=
                      ItemLedgEntries_LT."Consign. Invoice Qty." - ConsiInvEntries_LT."Consigm. Invoice Qty."
                else
                    ItemLedgEntries_LT."Consign. Invoice Qty." := 0;
                if (ItemLedgEntries_LT.Quantity + ItemLedgEntries_LT."Consign. Invoice Qty." <> 0) then
                    ItemLedgEntries_LT."Consignment Done" := false;
                ItemLedgEntries_LT.Modify();
                ConsiInvEntries_LT.Delete();
            until ConsiInvEntries_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure CalcLeadTime_FN(var PurchaseHeader_PT: Record "Purchase Header"; FieldNo_P: Integer)
    var
        LeadTimeCalc_L: Text;
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB38
        case FieldNo_P of
            PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date"):
                if Format(PurchaseHeader_PT."Lead Time Calculation") <> '' then
                    PurchaseHeader_PT.Validate(PurchaseHeader_PT."Shipment Date Ex Work", CalcDate('-' + Format(PurchaseHeader_PT."Lead Time Calculation"), PurchaseHeader_PT."Expected Receipt Date"))
                else
                    if (PurchaseHeader_PT."Shipment Date Ex Work" = 0D) or
                       (PurchaseHeader_PT."Expected Receipt Date" < PurchaseHeader_PT."Shipment Date Ex Work")
                    then
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Shipment Date Ex Work", PurchaseHeader_PT."Expected Receipt Date");
            PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation"), PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Shipment Date Ex Work"):
                if Format(PurchaseHeader_PT."Lead Time Calculation") <> '' then begin
                    if PurchaseHeader_PT."Shipment Date Ex Work" <> 0D then
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Expected Receipt Date", CalcDate(PurchaseHeader_PT."Lead Time Calculation", PurchaseHeader_PT."Shipment Date Ex Work"));
                    if (PurchaseHeader_PT."Shipment Date Ex Work" = 0D) and
                       (PurchaseHeader_PT."Expected Receipt Date" <> 0D)
                    then begin
                        LeadTimeCalc_L := '-' + Format(PurchaseHeader_PT."Lead Time Calculation");
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Shipment Date Ex Work", CalcDate(LeadTimeCalc_L, PurchaseHeader_PT."Expected Receipt Date"));
                    end;
                end else
                    if (PurchaseHeader_PT."Shipment Date Ex Work" > PurchaseHeader_PT."Expected Receipt Date") or
                       (PurchaseHeader_PT."Expected Receipt Date" = 0D)
                    then
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Expected Receipt Date", PurchaseHeader_PT."Shipment Date Ex Work");
        end;
    end;

    [Scope('OnPrem')]
    procedure SetExpRecptDateStyle_FN(PurchaseHeader_PT: Record "Purchase Header"): Text
    begin
        // beterna KWE 06.08.2019
        // Übernommen aus TAB38
        if PurchaseHeader_PT."Total Outst. Quantity Items" > 0 then
            if PurchaseHeader_PT."Expected Receipt Date" < WorkDate() then
                exit('Attention')
            else
                if PurchaseHeader_PT."Expected Receipt Date" < (WorkDate() + 10) then
                    exit('AttentionAccent');
        exit('Standard');

    end;

    [Scope('OnPrem')]
    procedure RecreateCommissionLines_FN(OldPurchaseLine_PT: Record "Purchase Line"; NewLineNo_P: Integer; ToTemp_P: Boolean)
    var
        TempDocCommissionLine_LTT: Record "Document Commission Line" temporary;
        DocumentCommissionLine_LT: Record "Document Commission Line";
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header"
        // Fashion PROV
        if ToTemp_P then begin
            TempDocCommissionLine_LTT.Reset();
            TempDocCommissionLine_LTT.DeleteAll();

            DocumentCommissionLine_LT.Reset();
            DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
            DocumentCommissionLine_LT.SetRange("Document Type", OldPurchaseLine_PT."Document Type");
            DocumentCommissionLine_LT.SetRange("Document No.", OldPurchaseLine_PT."Document No.");
            DocumentCommissionLine_LT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");
            DocumentCommissionLine_LT.LockTable();
            if DocumentCommissionLine_LT.FindSet() then
                repeat
                    TempDocCommissionLine_LTT := DocumentCommissionLine_LT;
                    TempDocCommissionLine_LTT.Insert();
                until DocumentCommissionLine_LT.Next() = 0;
            DocumentCommissionLine_LT.DeleteAll();
        end else begin
            TempDocCommissionLine_LTT.Reset();
            TempDocCommissionLine_LTT.SetRange(Type, TempDocCommissionLine_LTT.Type::Purchase);
            TempDocCommissionLine_LTT.SetRange("Document Type", OldPurchaseLine_PT."Document Type");
            TempDocCommissionLine_LTT.SetRange("Document No.", OldPurchaseLine_PT."Document No.");
            TempDocCommissionLine_LTT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");
            DocumentCommissionLine_LT.LockTable();
            if TempDocCommissionLine_LTT.FindSet() then
                repeat
                    DocumentCommissionLine_LT := TempDocCommissionLine_LTT;
                    DocumentCommissionLine_LT."Document Line No." := NewLineNo_P;
                    DocumentCommissionLine_LT.Insert();
                until TempDocCommissionLine_LTT.Next() = 0;
            TempDocCommissionLine_LTT.DeleteAll();
        end;
    end;

    local procedure CalcDueDateStartingDate_FN(PurchaseHeader_PT: Record "Purchase Header") DueDateCalcStartingDate_L: Date
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        if PurchaseHeader_PT."Valuta Date" <> 0D then
            DueDateCalcStartingDate_L := PurchaseHeader_PT."Valuta Date"
        else
            if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
                if PurchaseHeader_PT."Expected Receipt Date" <> 0D then
                    DueDateCalcStartingDate_L := PurchaseHeader_PT."Expected Receipt Date"
                else
                    DueDateCalcStartingDate_L := PurchaseHeader_PT."Document Date"
            else
                DueDateCalcStartingDate_L := PurchaseHeader_PT."Document Date";
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateExpectedReceiptDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Expected Receipt Date - OnValidate().
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Valuta Days");
        if (CurrFieldNo_P = PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date")) and
        (PurchaseHeader_PT."Expected Receipt Date" <> 0D) and (Format(PurchaseHeader_PT."Lead Time Calculation") <> '')
        then
            CalcLeadTime_FN(PurchaseHeader_PT, PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date"));

    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateLeadTimeCalculation_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Lead Time Calculation - OnValidate().
        if (CurrFieldNo_P = PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation")) and (Format(PurchaseHeader_PT."Lead Time Calculation") <> '') then
            CalcLeadTime_FN(PurchaseHeader_PT, PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation"));
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateDocumentDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Document Date - OnValidate().
        if PurchaseHeader_PT."Document Type" <> PurchaseHeader_PT."Document Type"::Order then
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Valuta Days");
    end;

    [Scope('OnPrem')]
    procedure OnUpdatePurchLinesByChangedFieldName_FN(PurchHeader_PT: Record "Purchase Header"; var PurchLine_PT: Record "Purchase Line"; ChangedFieldName_P: Text[100]; ChangedFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" UpdatePurchLinesByFieldNo().
        case ChangedFieldNo_P of
            PurchHeader_PT.FieldNo(PurchHeader_PT."Location Code"):
                PurchLine_PT.Validate("Location Code", PurchHeader_PT."Location Code");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Purchaser Code"):
                PurchLine_PT.Validate("Purchaser Code", PurchHeader_PT."Purchaser Code");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Due Date"):
                PurchLine_PT.Validate("Due Date", PurchHeader_PT."Due Date");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Campaign No."):
                PurchLine_PT.Validate("Campaign No.", PurchHeader_PT."Campaign No.");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Order Type (fix)"):
                PurchLine_PT.Validate("Order Type (fix)", PurchHeader_PT."Order Type (fix)");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Purchase Type"):
                PurchLine_PT.Validate("Purchase Type", PurchHeader_PT."Purchase Type");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Order Season"):
                PurchLine_PT.Validate("Order Season", PurchHeader_PT."Order Season");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Vendor Order No."):
                PurchLine_PT.Validate("Vendor Order No.", PurchHeader_PT."Vendor Order No.");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Order Type (variable)"):
                PurchLine_PT.Validate("Order Type (variable)", PurchHeader_PT."Order Type (variable)");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Shipment Date Ex Work"):
                PurchLine_PT.Validate("Shipment Date Ex Work", PurchHeader_PT."Shipment Date Ex Work");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Agent No."):
                if (PurchLine_PT."Receipt No." = '') and (PurchLine_PT."Receipt Line No." = 0) and
                    (PurchLine_PT."Return Shipment No." = '') and (PurchLine_PT."Return Shipment Line No." = 0)
                then
                    PurchLine_PT.Validate("Agent No.", PurchHeader_PT."Agent No.");
            // beterna MTH 25.07.18...
            PurchHeader_PT.FieldNo(PurchHeader_PT."Component Providing Date"):
                PurchLine_PT.Validate("Component Providing Date", PurchHeader_PT."Component Providing Date");
        // ...beterna MTH 25.07.18
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Due Date - OnValidate().
        PurchaseHeader_PT.UpdatePurchLines(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Due Date"), CurrFieldNo_P <> 0);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateVendorOrderNo_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Vendor Order No. - OnValidate().
        PurchaseHeader_PT.TestField(PurchaseHeader_PT.Status, PurchaseHeader_PT.Status::Open);
        PurchaseHeader_PT.UpdatePurchLines(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Vendor Order No."), CurrFieldNo_P <> 0);

    end;

    [Scope('OnPrem')]
    procedure OnAfterUpdateInboundWhseHandlingTime_FN(var PurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" UpdateInboundWhseTime().
        PurchaseHeader_PT.UpdatePurchLines(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Location Code"), CurrFieldNo_P <> 0);
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PaymentTerms_LT.Get(PurchaseHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            PurchaseHeader_PT."Due Date" := CalcDate(PaymentTerms_LT."Due Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PaymentTerms_LT.Get(PurchaseHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            PurchaseHeader_PT."Pmt. Discount Date" := CalcDate(PaymentTerms_LT."Discount Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN(var PurchaseHeader_PT: Record "Purchase Header"; xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // beterna KWE 23.08.2019
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure SetDeletedManually(var PurchaseHeader_PT: Record "Purchase Header")
    begin
        // beterna SKe 04.09.2019
        // Set "Deleted manually"
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
            PurchaseHeader_PT."Deleted manually" := true;
    end;

    [Scope('OnPrem')]
    procedure SetSupplierCondition(var PurchaseHeader_PT: Record "Purchase Header"; Vendor_PT: Record Vendor)
    begin
        // beterna SKe 20.09.2019
        // Set "Supplier Condition"
        if Vendor_PT."Def. Condition" <> '' then
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Supplier Condition", Vendor_PT."Def. Condition");
    end;

    [Scope('OnPrem')]
    procedure SetDefaultReturnLocation(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        UserSetupMgt_LC: Codeunit "User Setup Management";
    begin
        // beterna SKe 20.09.2019
        // Update Location Code to default return location
        IsHandled_P := false;
        FashionSetupMgt_LC.GetFashionSetup(FashionSetup_LT);
        if PurchaseHeader_PT.IsCreditDocType() and (FashionSetup_LT."Default Return Location" <> '') then begin
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Location Code", UserSetupMgt_LC.GetLocation(1, FashionSetup_LT."Default Return Location", PurchaseHeader_PT."Responsibility Center"));
            IsHandled_P := true;
        end;

    end;

    [Scope('OnPrem')]
    procedure SkipUpdateAmounts(PurchaseHeader_PT: Record "Purchase Header"; xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    begin
        // beterna SKe 30.09.2019
        // skip update amounts on purchase lines for performance reasons (whse receipt posting).
        // amounts will be updated while purchase order gets released anyway
        if (PurchaseHeader_PT."VAT Base Discount %" = xPurchaseHeader_PT."VAT Base Discount %") then
            IsHandled_P := true;
    end;
}

