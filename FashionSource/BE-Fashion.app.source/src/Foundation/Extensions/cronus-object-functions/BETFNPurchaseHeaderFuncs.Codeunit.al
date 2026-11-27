/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079402 "BET FN Purchase Header Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "Location" = r,
        tabledata "Payment Terms" = r,
        tabledata "Purchase Line" = rm;

    //                          "SetExpRecptDateStyle_FN" aus TAB38 ausgelagert
    //                          "OnAfterValidateLeadTimeCalculation_FN", "OnBeforeValidateDocumentDate_FN",
    //                          "OnUpdatePurchLinesByChangedFieldName_FN", "RecreateCommissionLines_FN",
    //                          "OnBeforeValidateDueDate_FN", "OnBeforeValidateVendorOrderNo_FN",
    //                          "OnAfterUpdateInboundWhseHandlingTime_FN", "OnValidatePaymentTermsCodeBeforeValidateDueDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN", "OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN",
    //                          "OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenEmpty_FN" aus TAB38 ausgelagert



    /// <summary>
    /// InitPurchaseHeader_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure InitPurchaseHeader_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        // aus T38
        if FashionSetup_LT.Get() then
            PurchaseHeader_PT."BET FN Order Season" := FashionSetup_LT."Current Purchase Season";
        PurchaseHeader_PT."BET FN Send As EDI" := true;
    end;

    /// <summary>
    /// GetReceiptHeaders_FN.
    /// </summary>
    /// <param name="PurchInvHeader_PT">Record "Purchase Header".</param>
    [Obsolete('AB#49900 Pending removal - Only called from obsoleted action "BET FN Get Receipts" (#47492), replaced by standard functionality.', '28.4')]
    procedure GetReceiptHeaders_FN(PurchInvHeader_PT: Record "Purchase Header")
    var
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
#pragma warning disable AL0432
        GetPurchRcpts_LP: Page "BET FN Get Purchase Receipts";
#pragma warning restore AL0432
    begin
        // aus PAG 5079392 Fashion Purch. Invoice Subform
        // Lieferscheine holen
        PurchInvHeader_PT.TestField("Document Type", PurchInvHeader_PT."Document Type"::Invoice);
        PurchInvHeader_PT.TestField("Buy-from Vendor No.");

        PurchInvHeader_PT.TestField("Document Type", PurchInvHeader_PT."Document Type"::Invoice);
        PurchInvHeader_PT.TestField(Status, PurchInvHeader_PT.Status::Open);
        PurchRcptLine_LT.SetCurrentKey("Pay-to Vendor No.");
        PurchRcptLine_LT.SetRange("Pay-to Vendor No.", PurchInvHeader_PT."Pay-to Vendor No.");
        PurchRcptLine_LT.SetFilter("Qty. Rcd. Not Invoiced", '<>0');
        PurchRcptLine_LT.SetRange("BET FN Complete In Invoice", false);
        PurchRcptLine_LT.SetRange("Currency Code", PurchInvHeader_PT."Currency Code");

        Clear(GetPurchRcpts_LP);
        GetPurchRcpts_LP.LookupMode(true);
        GetPurchRcpts_LP.FillTempRecord(PurchInvHeader_PT);
        GetPurchRcpts_LP.Run();
    end;

    /// <summary>
    /// CalculateReduce_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure CalculateReduce_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        DiscardChangesErr: Label 'Discard Changes.';
        UpdatePurchaseLinesQst: Label 'Update Purchase Lines?';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeCalculateReduceFN(PurchaseHeader_PT, IsHandled);
        if IsHandled then
            exit;
        // Übernommen aus TAB38
        case PurchaseHeader_PT."BET FN Discount Type" of
            PurchaseHeader_PT."BET FN Discount Type"::Addition:
                PurchaseHeader_PT."BET FN Total Discount Pctg" := PurchaseHeader_PT."BET FN Discount 1 Pctg" +
                                    PurchaseHeader_PT."BET FN Discount 2 Pctg" +
                                    PurchaseHeader_PT."BET FN Discount 3 Pctg" +
                                    PurchaseHeader_PT."BET FN Discount 4 Pctg" +
                                    PurchaseHeader_PT."BET FN Discount 5 Pctg";

            PurchaseHeader_PT."BET FN Discount Type"::"Chain Discount":
                PurchaseHeader_PT."BET FN Total Discount Pctg" := (1 - (1 - PurchaseHeader_PT."BET FN Discount 1 Pctg" / 100) *
                                         (1 - PurchaseHeader_PT."BET FN Discount 2 Pctg" / 100) *
                                         (1 - PurchaseHeader_PT."BET FN Discount 3 Pctg" / 100) *
                                         (1 - PurchaseHeader_PT."BET FN Discount 4 Pctg" / 100) *
                                         (1 - PurchaseHeader_PT."BET FN Discount 5 Pctg" / 100)
                                          ) * 100;
        end;

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        if PurchaseLine_LT.Find('-') then
            if ConfirmManagement.GetResponse(UpdatePurchaseLinesQst, true) then
                repeat
                    PurchaseLine_LT.Validate("Line Discount %", PurchaseHeader_PT."BET FN Total Discount Pctg");
                    PurchaseLine_LT.Modify();
                until PurchaseLine_LT.Next() = 0
            else
                Error(DiscardChangesErr);

    end;

    /// <summary>
    /// CalcLeadTime_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="FieldNo_P">Integer.</param>
    procedure CalcLeadTime_FN(var PurchaseHeader_PT: Record "Purchase Header"; FieldNo_P: Integer)
    var
        IsHandled: Boolean;
        LeadTimeCalc_L: Text;
    begin
        // Übernommen aus TAB38
        IsHandled := false;
        OnCalcLeadTimeFN_OnBeforeCalcLeadTimeFN(PurchaseHeader_PT, FieldNo_P, IsHandled);
        if IsHandled then
            exit;

        case FieldNo_P of
            PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date"):
                if Format(PurchaseHeader_PT."Lead Time Calculation") <> '' then
                    PurchaseHeader_PT.Validate(PurchaseHeader_PT."BET FN Shipment Date Ex Work", CalcDate('-' + Format(PurchaseHeader_PT."Lead Time Calculation"), PurchaseHeader_PT."Expected Receipt Date"))
                else
                    if (PurchaseHeader_PT."BET FN Shipment Date Ex Work" = 0D) or
                       (PurchaseHeader_PT."Expected Receipt Date" < PurchaseHeader_PT."BET FN Shipment Date Ex Work")
                    then
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."BET FN Shipment Date Ex Work", PurchaseHeader_PT."Expected Receipt Date");
            PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation"), PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."BET FN Shipment Date Ex Work"):
                if Format(PurchaseHeader_PT."Lead Time Calculation") <> '' then begin
                    if PurchaseHeader_PT."BET FN Shipment Date Ex Work" <> 0D then begin
                        OnCalcLeadTimeFN_OnBeforeValidateExpectedReceiptDate(PurchaseHeader_PT, FieldNo_P, IsHandled);
                        if not IsHandled then
                            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Expected Receipt Date", CalcDate(PurchaseHeader_PT."Lead Time Calculation", PurchaseHeader_PT."BET FN Shipment Date Ex Work"));
                    end;
                    if (PurchaseHeader_PT."BET FN Shipment Date Ex Work" = 0D) and
                       (PurchaseHeader_PT."Expected Receipt Date" <> 0D)
                    then begin
                        LeadTimeCalc_L := '-' + Format(PurchaseHeader_PT."Lead Time Calculation");
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."BET FN Shipment Date Ex Work", CalcDate(LeadTimeCalc_L, PurchaseHeader_PT."Expected Receipt Date"));
                    end;
                end else
                    if (PurchaseHeader_PT."BET FN Shipment Date Ex Work" > PurchaseHeader_PT."Expected Receipt Date") or
                       (PurchaseHeader_PT."Expected Receipt Date" = 0D)
                    then
                        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Expected Receipt Date", PurchaseHeader_PT."BET FN Shipment Date Ex Work");
        end;
    end;

    /// <summary>
    /// SetExpRecptDateStyle_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <returns>Return value of type Text.</returns>
    procedure SetExpRecptDateStyle_FN(PurchaseHeader_PT: Record "Purchase Header"): Text
    begin
        // Übernommen aus TAB38
        if PurchaseHeader_PT."BET FN Total Outstd Qty Items" > 0 then
            if PurchaseHeader_PT."Expected Receipt Date" < WorkDate() then
                exit(Format(PageStyle::Attention))
            else
                if PurchaseHeader_PT."Expected Receipt Date" < (WorkDate() + 10) then
                    exit(Format(PageStyle::AttentionAccent));
        exit(Format(PageStyle::Standard));

    end;

    /// <summary>
    /// RecreateCommissionLines_FN.
    /// </summary>
    /// <param name="OldPurchaseLine_PT">Record "Purchase Line".</param>
    /// <param name="NewLineNo_P">Integer.</param>
    /// <param name="ToTemp_P">Boolean.</param>
    [Obsolete('#36297 Pending removal - Use RewritePurchLineCommissionLinesFromBuffer in "BET FN Commission Mgt" instead.', '26.3')]
    procedure RecreateCommissionLines_FN(OldPurchaseLine_PT: Record "Purchase Line"; NewLineNo_P: Integer; ToTemp_P: Boolean)
    var
#pragma warning disable AL0432
        DocumentCommissionLine_LT: Record "BET FN Document Commission Ln";
        TempDocCommissionLine_LTT: Record "BET FN Document Commission Ln" temporary;
#pragma warning restore AL0432
    begin
        // Übernommen aus TAB38 "Purchase Header"
        // [commission]
        if ToTemp_P then begin
            TempDocCommissionLine_LTT.Reset();
            TempDocCommissionLine_LTT.DeleteAll();

            DocumentCommissionLine_LT.Reset();
            DocumentCommissionLine_LT.SetRange(Type, DocumentCommissionLine_LT.Type::Purchase);
            DocumentCommissionLine_LT.SetRange("Document Type", OldPurchaseLine_PT."Document Type");
            DocumentCommissionLine_LT.SetRange("Document No.", OldPurchaseLine_PT."Document No.");
            DocumentCommissionLine_LT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");

            if DocumentCommissionLine_LT.FindSet(true) then begin
                repeat
                    TempDocCommissionLine_LTT := DocumentCommissionLine_LT;
                    TempDocCommissionLine_LTT.Insert();
                until DocumentCommissionLine_LT.Next() = 0;

                DocumentCommissionLine_LT.DeleteAll();
            end;
        end else begin
            TempDocCommissionLine_LTT.Reset();
            TempDocCommissionLine_LTT.SetRange(Type, TempDocCommissionLine_LTT.Type::Purchase);
            TempDocCommissionLine_LTT.SetRange("Document Type", OldPurchaseLine_PT."Document Type");
            TempDocCommissionLine_LTT.SetRange("Document No.", OldPurchaseLine_PT."Document No.");
            TempDocCommissionLine_LTT.SetRange("Document Line No.", OldPurchaseLine_PT."Line No.");

            if TempDocCommissionLine_LTT.Find('-') then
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
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
            if PurchaseHeader_PT."Expected Receipt Date" <> 0D then
                DueDateCalcStartingDate_L := PurchaseHeader_PT."Expected Receipt Date"
            else
                DueDateCalcStartingDate_L := PurchaseHeader_PT."Document Date"
        else
            DueDateCalcStartingDate_L := PurchaseHeader_PT."Document Date";
    end;

    /// <summary>
    /// OnAfterValidateExpectedReceiptDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateExpectedReceiptDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" Expected Receipt Date - OnValidate().
        if (CurrFieldNo_P = PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date")) and
        (PurchaseHeader_PT."Expected Receipt Date" <> 0D) and (Format(PurchaseHeader_PT."Lead Time Calculation") <> '')
        then
            CalcLeadTime_FN(PurchaseHeader_PT, PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Expected Receipt Date"));

    end;

    /// <summary>
    /// OnAfterValidateLeadTimeCalculation_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterValidateLeadTimeCalculation_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" Lead Time Calculation - OnValidate().
        if (CurrFieldNo_P = PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation")) and (Format(PurchaseHeader_PT."Lead Time Calculation") <> '') then
            CalcLeadTime_FN(PurchaseHeader_PT, PurchaseHeader_PT.FieldNo(PurchaseHeader_PT."Lead Time Calculation"));
    end;

    /// <summary>
    /// OnBeforeValidateDocumentDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.', '28.4')]
    procedure OnBeforeValidateDocumentDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" Document Date - OnValidate().
#pragma warning disable AL0432
        if PurchaseHeader_PT."Document Type" <> PurchaseHeader_PT."Document Type"::Order then
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."BET FN Value Date Days");
#pragma warning restore AL0432
    end;

    /// <summary>
    /// OnUpdatePurchLinesByChangedFieldName_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="PurchLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="ChangedFieldName_P">Text[100].</param>
    /// <param name="ChangedFieldNo_P">Integer.</param>
    procedure OnUpdatePurchLinesByChangedFieldName_FN(PurchHeader_PT: Record "Purchase Header"; var PurchLine_PT: Record "Purchase Line"; ChangedFieldName_P: Text[100]; ChangedFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" UpdatePurchLinesByFieldNo().
        case ChangedFieldNo_P of
            PurchHeader_PT.FieldNo(PurchHeader_PT."Location Code"):
                PurchLine_PT.Validate("Location Code", PurchHeader_PT."Location Code");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Purchaser Code"):
                PurchLine_PT.Validate("BET FN Purchaser Code", PurchHeader_PT."Purchaser Code");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Due Date"):
                PurchLine_PT.Validate("BET FN Due Date", PurchHeader_PT."Due Date");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Campaign No."):
                PurchLine_PT.Validate("BET FN Campaign No", PurchHeader_PT."Campaign No.");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Purchase Type"):
                PurchLine_PT.Validate("BET FN Purchase Type", PurchHeader_PT."BET FN Purchase Type");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Order Season"):
                PurchLine_PT.Validate("BET FN Order Season", PurchHeader_PT."BET FN Order Season");
            PurchHeader_PT.FieldNo(PurchHeader_PT."Vendor Order No."):
                PurchLine_PT.Validate("BET FN Vendor Order No", PurchHeader_PT."Vendor Order No.");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Order Type Variable"):
                PurchLine_PT.Validate("BET FN Order Type Variable", PurchHeader_PT."BET FN Order Type Variable");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Shipment Date Ex Work"):
                PurchLine_PT.Validate("BET FN Shipment Date Ex Work", PurchHeader_PT."BET FN Shipment Date Ex Work");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Agent No"):
                if (PurchLine_PT."Receipt No." = '') and (PurchLine_PT."Receipt Line No." = 0) and
                    (PurchLine_PT."Return Shipment No." = '') and (PurchLine_PT."Return Shipment Line No." = 0)
                then
                    PurchLine_PT.Validate("BET FN Agent No", PurchHeader_PT."BET FN Agent No");
            PurchHeader_PT.FieldNo(PurchHeader_PT."BET FN Component Providing D"):
                PurchLine_PT.Validate("BET FN Component Providing D", PurchHeader_PT."BET FN Component Providing D");
        end;
    end;

    /// <summary>
    /// OnBeforeValidateDueDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" Due Date - OnValidate().
        PurchaseHeader_PT.UpdatePurchLines(CopyStr(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Due Date"), 1, 100), CurrFieldNo_P <> 0);
    end;

    /// <summary>
    /// OnBeforeValidateVendorOrderNo_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateVendorOrderNo_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        // Übernommen aus TAB38 "Purchase Header" Vendor Order No. - OnValidate().
        PurchaseHeader_PT.TestField(PurchaseHeader_PT.Status, PurchaseHeader_PT.Status::Open);
        PurchaseHeader_PT.UpdatePurchLines(CopyStr(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Vendor Order No."), 1, 100), CurrFieldNo_P <> 0);
    end;

    /// <summary>
    /// OnAfterUpdateInboundWhseHandlingTime_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnAfterUpdateInboundWhseHandlingTime_FN(var PurchaseHeader_PT: Record "Purchase Header"; CurrFieldNo_P: Integer)
    begin
        //Ändern der InboundWhseHandlingTime wegen schwimmenden Lager
        ChangeInboundWhseHandlingTime(PurchaseHeader_PT);
        // Übernommen aus TAB38 "Purchase Header" UpdateInboundWhseTime().
        PurchaseHeader_PT.UpdatePurchLines(CopyStr(PurchaseHeader_PT.FieldCaption(PurchaseHeader_PT."Location Code"), 1, 100), CurrFieldNo_P <> 0);
    end;

    /// <summary>
    /// OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CurrentFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    /// <summary>
    /// OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="CallingFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnValidatePaymentTermsCodeOnBeforeCalcDueDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PaymentTerms_LT.Get(PurchaseHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            PurchaseHeader_PT."Due Date" := CalcDate(PaymentTerms_LT."Due Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    /// <summary>
    /// OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    /// <param name="CallingFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnValidatePaymentTermsCodeOnBeforeCalcPmtDiscDate_FN(var PurchaseHeader_PT: Record "Purchase Header"; var xPurchaseHeader_PT: Record "Purchase Header"; CalledByFieldNo_P: Integer; CallingFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        PaymentTerms_LT: Record "Payment Terms";
        DueDateCalcStartingDate_L: Date;
    begin
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PaymentTerms_LT.Get(PurchaseHeader_PT."Payment Terms Code");

        if DueDateCalcStartingDate_L <> 0D then
            PurchaseHeader_PT."Pmt. Discount Date" := CalcDate(PaymentTerms_LT."Discount Date Calculation", DueDateCalcStartingDate_L);


        IsHandled_P := true;
    end;

    /// <summary>
    /// OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="CurrentFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnValidatePaymentTermsCodeOnBeforeValidateDueDateWhenBlank_FN(var PurchaseHeader_PT: Record "Purchase Header"; xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    var
        DueDateCalcStartingDate_L: Date;
    begin
        // Übernommen aus TAB38 "Purchase Header" Payment Terms Code - OnValidate().
        DueDateCalcStartingDate_L := CalcDueDateStartingDate_FN(PurchaseHeader_PT);

        PurchaseHeader_PT.Validate(PurchaseHeader_PT."Due Date", DueDateCalcStartingDate_L);

        IsHandled_P := true;
    end;

    /// <summary>
    /// SetDeletedManually.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    procedure SetDeletedManually(var PurchaseHeader_PT: Record "Purchase Header")
    begin
        // Set "Deleted manually"
        if PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::Order then
            PurchaseHeader_PT."BET FN Deleted Manually" := true;
    end;

    /// <summary>
    /// SetSupplierConditionOnPurchHeader.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="Vendor_PT">Record Vendor.</param>
    procedure SetSupplierConditionOnPurchHeader(var PurchaseHeader_PT: Record "Purchase Header"; Vendor_PT: Record Vendor)
    begin
        // Set "Supplier Condition"
        if Vendor_PT."BET FN Def Condition" <> '' then
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."BET FN Supplier Condition", Vendor_PT."BET FN Def Condition");
    end;

    /// <summary>
    /// SetDefaultReturnLocation.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SetDefaultReturnLocation(var PurchaseHeader_PT: Record "Purchase Header"; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
        UserSetupMgt_LC: Codeunit "User Setup Management";
    begin
        // Update Location Code to default return location
        IsHandled_P := false;
        BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
        if PurchaseHeader_PT.IsCreditDocType() and (FashionSetup_LT."Default Return Location" <> '') then begin
            PurchaseHeader_PT.Validate(PurchaseHeader_PT."Location Code", UserSetupMgt_LC.GetLocation(1, FashionSetup_LT."Default Return Location", PurchaseHeader_PT."Responsibility Center"));
            IsHandled_P := true;
        end;

    end;

    /// <summary>
    /// SkipUpdateAmounts.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="xPurchaseHeader_PT">Record "Purchase Header".</param>
    /// <param name="CurrentFieldNo_P">Integer.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure SkipUpdateAmounts(PurchaseHeader_PT: Record "Purchase Header"; xPurchaseHeader_PT: Record "Purchase Header"; CurrentFieldNo_P: Integer; var IsHandled_P: Boolean)
    begin
        // skip update amounts on purchase lines for performance reasons (whse receipt posting).
        // amounts will be updated while purchase order gets released anyway
        if (PurchaseHeader_PT."VAT Base Discount %" = xPurchaseHeader_PT."VAT Base Discount %") then
            IsHandled_P := true;
    end;

    /// <summary>
    /// ChangeInboundWhseHandlingTime.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase header".</param>
    procedure ChangeInboundWhseHandlingTime(var PurchaseHeader: Record "Purchase Header")
    var
        Location: Record Location;
        TargetLocation: Record Location;
    begin
        if (PurchaseHeader."Location Code" <> '') and
            Location.Get(PurchaseHeader."Location Code") and
            Location."BET FN Advice Location" and
            TargetLocation.Get(Location."BET FN Advice Def Target Loc") then
            PurchaseHeader."Inbound Whse. Handling Time" := TargetLocation."Inbound Whse. Handling Time";
    end;

    procedure PreparePageSettings_FN(var ShowAllColours: Boolean; var ProductionSubVisible: Boolean; var ShowExpRecDateMandatory: Boolean; var UseAssignedColours: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNProvidingSetup: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ShowAllColours := true;
        if not BETFNProvidingSetup.Get() then
            Clear(BETFNProvidingSetup);

        ProductionSubVisible := BETFNProvidingSetup."Component Providing active";

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        ShowExpRecDateMandatory := BETFNFashionSetup."Check PO Exp. Rec. Date";

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    procedure GetReturnReasonDescription(ReturnReason: Code[10]; var ReturnReasonText: Text[100])
    var
        ReturnReason_LT: Record "Return Reason";
    begin
        ReturnReasonText := '';
        if ReturnReason <> '' then begin
            ReturnReason_LT.Get(ReturnReason);
            ReturnReasonText := ReturnReason_LT.Description;
        end;
    end;

    procedure ValidateShippingAgentService_FN(var PurchaseHeader: Record "Purchase Header")
    var
        ShippingAgentServices_LT: Record "Shipping Agent Services";
    begin
        if PurchaseHeader."BET FN Shipping Agt Serv Code" = '' then begin
            PurchaseHeader."BET FN Shipping Cntry Rgn Code" := '';
            PurchaseHeader."Entry Point" := '';
            PurchaseHeader."BET FN Exit Point" := '';
            Clear(PurchaseHeader."Lead Time Calculation");
        end else begin
            ShippingAgentServices_LT.Get(PurchaseHeader."BET FN Shipping Agent Code", PurchaseHeader."BET FN Shipping Agt Serv Code");
            PurchaseHeader."Lead Time Calculation" := ShippingAgentServices_LT."Shipping Time";
        end;
        PurchaseHeader.Validate("Lead Time Calculation");
    end;

    procedure ValidateSupplierCondition_FN(var PurchaseHeader: Record "Purchase Header")
    var
        SupplierCondition_LT: Record "BET FN Supplier Condition";
    begin
        if PurchaseHeader."BET FN Supplier Condition" = '' then begin
            PurchaseHeader.Validate("Payment Terms Code", '');
            PurchaseHeader.Validate("Due Date", 0D);
            PurchaseHeader."BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
            PurchaseHeader."BET FN Discount 1 Pctg" := 0;
            PurchaseHeader."BET FN Discount 2 Pctg" := 0;
            PurchaseHeader."BET FN Discount 3 Pctg" := 0;
            PurchaseHeader."BET FN Discount 4 Pctg" := 0;
            PurchaseHeader."BET FN Discount 5 Pctg" := 0;
            PurchaseHeader."BET FN Total Discount Pctg" := 0;
            CalculateReduce_FN(PurchaseHeader);
            //  Validate("Buy-from Vendor No.");
        end else
            if SupplierCondition_LT.Get(SupplierCondition_LT.Type::Vendor, PurchaseHeader."Buy-from Vendor No.", PurchaseHeader."BET FN Supplier Condition") then begin
                if SupplierCondition_LT."Payment Terms Code" <> '' then  // USC 17.07.14
                    PurchaseHeader.Validate("Payment Terms Code", SupplierCondition_LT."Payment Terms Code");
                if SupplierCondition_LT.Season <> '' then
                    PurchaseHeader.Validate("BET FN Order Season", SupplierCondition_LT.Season);
                PurchaseHeader."BET FN Vendor Labeling" := SupplierCondition_LT."Vendor Labelling";
                PurchaseHeader."BET FN Discount Type" := SupplierCondition_LT."Reducing Type";
                PurchaseHeader."BET FN Discount 1 Pctg" := SupplierCondition_LT."1. Reduce %";
                PurchaseHeader."BET FN Discount 2 Pctg" := SupplierCondition_LT."2. Reduce %";
                PurchaseHeader."BET FN Discount 3 Pctg" := SupplierCondition_LT."3. Reduce %";
                PurchaseHeader."BET FN Discount 4 Pctg" := SupplierCondition_LT."4. Reduce %";
                PurchaseHeader."BET FN Discount 5 Pctg" := SupplierCondition_LT."5. Reduce %";
                PurchaseHeader."BET FN Total Discount Pctg" := SupplierCondition_LT."Whole Reduce %";
                CalculateReduce_FN(PurchaseHeader);

                if SupplierCondition_LT."Currency Code" <> PurchaseHeader."Currency Code" then
                    PurchaseHeader.Validate("Currency Code", SupplierCondition_LT."Currency Code");

                if SupplierCondition_LT."Shipment Method Code" <> '' then
                    PurchaseHeader.Validate("Shipment Method Code", SupplierCondition_LT."Shipment Method Code");
            end;
    end;

    internal procedure CancelRemainingQtyFromPurchaseOrderList(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNCancelReason: Record "BET FN Cancel Reason";
        PurchaseLine: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmQst: Label 'Would you like to cancel the remaining quantities of %1 marked purchase orders?', Comment = '%1 = No of Documents';
        ProcessLbl: Label 'Canceling remaining quantities';
        IsHandled: Boolean;
    begin
        if not (Page.RunModal(Page::"BET FN Cancel Reason", BETFNCancelReason) = Action::LookupOK) then
            exit;

        if not ConfirmManagement.GetResponse(StrSubstNo(ConfirmQst, PurchaseHeader.Count()), false) then
            exit;

        PurchaseHeader.FindSet();
        BETFNDialogMgt.OpenDialog(PurchaseHeader.Count(), ProcessLbl);
        repeat
            BETFNDialogMgt.UpdateDialog(0);
            IsHandled := false;
            OnBeforeCancelRemainingQtyPurchaseOrder(PurchaseHeader, BETFNCancelReason.Code, IsHandled);
            if not IsHandled then begin
                PurchaseHeader.TestField(Status, PurchaseHeader.Status::Open);

                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLine.SetFilter("Outstanding Quantity", '>0');
                // lines included in an unposted warehouse receipt must not be canceled
                PurchaseLine.SetRange("BET FN Outstanding Qty In Whse", 0);
                BETFNPurchaseLineFunctions.CancelLines(PurchaseHeader, PurchaseLine, true, BETFNCancelReason.Code);
            end;
        until PurchaseHeader.Next() = 0;
        BETFNDialogMgt.CloseDialog();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCancelRemainingQtyPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; CancelReasonCode: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcLeadTimeFN_OnBeforeValidateExpectedReceiptDate(var PurchaseHeader: Record "Purchase Header"; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcLeadTimeFN_OnBeforeCalcLeadTimeFN(var PurchaseHeader: Record "Purchase Header"; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeCalculateReduceFN(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;
}

