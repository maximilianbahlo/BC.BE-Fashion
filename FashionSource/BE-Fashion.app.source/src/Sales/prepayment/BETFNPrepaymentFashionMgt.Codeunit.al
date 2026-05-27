/// <summary>
/// [prepayment]
/// Modules: 
/// </summary>
codeunit 5407527 "BET FN Prepayment Fashion Mgt"
{
    Access = Public;
    Permissions = tabledata "Cust. Ledger Entry" = r,
        tabledata "Detailed Cust. Ledg. Entry" = r,
        tabledata "Sales Header" = rm,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Line" = rmi,
        tabledata "Warehouse Shipment Header" = rm,
        tabledata "Warehouse Shipment Line" = r;

    procedure CheckPrepaymentNecessary(var WhseShptHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShipmentCannotBeReleasedErr: Label 'Warehouse Shipment %1 can not be released.\Prepayment was not advanced.', Comment = '%1';
        IsHandled: Boolean;
    begin
        // Prüfung Vorauskasse notwendig
        OnBeforeCheckPrepaymentNecessary(WhseShptHeader_PT, IsHandled);
        if IsHandled then
            exit;

        if WhseShptHeader_PT."BET FN Prepayment Necessary" then
            if not WhseShptHeader_PT."BET FN Advance Prepayments" then
                Error(WhseShipmentCannotBeReleasedErr, WhseShptHeader_PT."No.");
    end;

    procedure CheckPrepaymentNecessaryOnWhsePosting(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShipmentCannotBePostedErr: Label 'Warehouse Shipment %1 can not be posted.\Prepayment was not advanced.', Comment = '%1';
        IsHandled: Boolean;
    begin
        // Prüfung Vorauskasse notwendig
        OnBeforeCheckPrepaymentNecessaryOnWhsePosting(WarehouseShipmentHeader, IsHandled);
        if IsHandled then
            exit;

        if WarehouseShipmentHeader."BET FN Prepayment Necessary" then
            if not WarehouseShipmentHeader."BET FN Advance Prepayments" then
                Error(WhseShipmentCannotBePostedErr, WarehouseShipmentHeader."No.");
    end;

    procedure CalculateandPostPrepaymentsSO(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskQuestion_P: Boolean)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine2_LT: Record "Sales Line";
        SalesLine3_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ApprovalsMgmt_LC: Codeunit "Approvals Mgmt.";
        CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
        CopyDocumentMgtFunctions_LC: Codeunit "BET FN Copy Document Mgt Funcs";
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        Print_L: Boolean;
        ReleaseDocument_L: Boolean;
        CreateNewLine: Boolean;
        IsHandled: Boolean;
        Window_L: Dialog;
        nextCounter_L: Integer;
        Selection_L: Integer;
        CreatingDocumentLbl: Label 'Creation document...';
        PostPostAndPrintTxt: Label '&Post,Post and &Print';
        PrepaymentNotAllowedErr: Label 'Prepayment not allowed.';
        WhseDocumentContainsMoreThanOneDocumentErr: Label 'Whse. Document contains more than one document. Prepayment only for one document possible.';
    begin
        OnBeforeCalculateAndPostPrepaymentsSO(WarehouseShipmentHeader_PT, AskQuestion_P);

        WarehouseShipmentHeader_PT.TestField("BET FN Prepayment Necessary", true);
        WarehouseShipmentHeader_PT.TestField("BET FN Prepayment Invoice Pstd", false);

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.FindFirst();
        WarehouseShipmentLine_LT.SetRange("Source Type", WarehouseShipmentLine_LT."Source Type");
        WarehouseShipmentLine_LT.SetRange("Source Subtype", WarehouseShipmentLine_LT."Source Subtype");
        WarehouseShipmentLine_LT.SetFilter("Source No.", '<>%1', WarehouseShipmentLine_LT."Source No.");
        if not WarehouseShipmentLine_LT.IsEmpty() then
            Error(WhseDocumentContainsMoreThanOneDocumentErr);

        SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, WarehouseShipmentLine_LT."Source No.");
        SalesHeader_LT.TestField("Prepayment %");
        SalesHeader_LT.Validate("Posting Date", WorkDate());
        OnCalcAndPostPrepaymentsSOOnBeforeModifySalesHdr(SalesHeader_LT, WarehouseShipmentHeader_PT);
        SalesHeader_LT.Modify();


        if AskQuestion_P then begin
            Selection_L := StrMenu(PostPostAndPrintTxt, 2);
            if Selection_L = 0 then
                exit;

            Print_L := Selection_L in [2];
        end;

        //if not Confirm(Text001_L,false,SalesHeader_LT."Prepayment %",WarehouseShipmentHeader_PT."No.") then
        //  exit;

        if SalesHeader_LT.Status <> SalesHeader_LT.Status::Open then begin
            ReleaseDocument_L := true;
            ReleaseSalesDocument_LC.Reopen(SalesHeader_LT);
        end else
            ReleaseDocument_L := false;

        Window_L.Open(CreatingDocumentLbl);

        //Prepayment im kompletten Beleg zurücksetzen
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");

        OnSetFilterOnBeforeResetPrepaymentInOrder(SalesLine_LT, SalesHeader_LT, WarehouseShipmentHeader_PT);

        if SalesLine_LT.FindSet(true) then
            repeat
                if SalesLine_LT."Prepayment %" <> 0 then
                    if SalesLine_LT."Prepmt. Amt. Inv." = 0 then begin
                        SalesLine_LT.Validate("Prepayment %", 0);
                        SalesLine_LT.Modify();
                    end else
                        if SalesLine_LT."Prepmt. Line Amount" <> SalesLine_LT."Prepmt. Amt. Inv." then
                            Error(PrepaymentNotAllowedErr);
            until SalesLine_LT.Next() = 0;
        nextCounter_L := SalesLine_LT."Line No." + 10000;

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.Find('-') then
            repeat
                SalesLine_LT.Get(WarehouseShipmentLine_LT."Source Subtype", WarehouseShipmentLine_LT."Source No.",
                                 WarehouseShipmentLine_LT."Source Line No.");

                CreateNewLine := SalesLine_LT."Outstanding Quantity" <> WarehouseShipmentLine_LT."Qty. Outstanding";
                OnCalcAndPostPrepaymentsSOOnBeforeCreateNewLine(SalesLine_LT, WarehouseShipmentLine_LT, CreateNewLine);
                if CreateNewLine then begin
                    //Bei Teillieferung splitten
                    //neue Zeile mit Restmenge in Auftrag schreiben                   
                    SalesLine2_LT.Init();
                    SalesLine2_LT.Validate("Document Type", SalesLine_LT."Document Type");
                    SalesLine2_LT.Validate("Document No.", SalesLine_LT."Document No.");
                    SalesLine2_LT."Line No." := nextCounter_L;
                    nextCounter_L += 10000;
                    SalesLine2_LT.Validate(Type, SalesLine_LT.Type);
                    SalesLine2_LT.Validate("No.", SalesLine_LT."No.");
                    SalesLine2_LT.Validate("Variant Code", SalesLine_LT."Variant Code");
                    SalesLine2_LT.Validate("Location Code", SalesLine_LT."Location Code");
                    SalesLine2_LT.Validate("Unit of Measure Code", SalesLine_LT."Unit of Measure Code");
                    SalesLine2_LT.Validate("Shipment Date", SalesLine_LT."Shipment Date");
                    IsHandled := false;
                    OnCalcAndPostPrepaymentsSOOnBeforeValidateQuantityNewLine(SalesLine_LT, WarehouseShipmentLine_LT, SalesLine2_LT, IsHandled);
                    if not IsHandled then
                        SalesLine2_LT.Validate(Quantity, SalesLine_LT."Outstanding Quantity" - WarehouseShipmentLine_LT."Qty. Outstanding");

                    SalesLine2_LT.Validate("Unit Price", SalesLine_LT."Unit Price");
                    SalesLine2_LT.Validate("Line Discount %", SalesLine_LT."Line Discount %");
                    SalesLine2_LT.Validate("Prepayment %", 0);

                    //Dimensionen mitnehmen
                    SalesLine2_LT."Dimension Set ID" := SalesLine_LT."Dimension Set ID";
                    SalesLine2_LT."Shortcut Dimension 1 Code" := SalesLine_LT."Shortcut Dimension 1 Code";
                    SalesLine2_LT."Shortcut Dimension 2 Code" := SalesLine_LT."Shortcut Dimension 2 Code";

                    //Beschreibung 1+2 mitnehmen
                    SalesLine2_LT.Description := SalesLine_LT.Description;
                    SalesLine2_LT."Description 2" := SalesLine_LT."Description 2";
                    OnBeforeInsertSalesLine(SalesLine_LT, SalesLine2_LT, WarehouseShipmentLine_LT, WarehouseShipmentHeader_PT, SalesHeader_LT);
                    SalesLine2_LT.Insert(true);

                    //Zeilenbemerkungen mitnehmen
                    CopyDocumentMgtFunctions_LC.CopySalesLineComment_FN(SalesLine_LT."Document No.", SalesLine_LT."Line No.", SalesLine_LT."Document Type",
                                                            SalesLine2_LT."Document No.", SalesLine2_LT."Line No.", SalesLine2_LT."Document Type");

                    //Vertreterkonditionen mitnehmen
                    CommissionMgt_LC.DeleteSalesDocCommissionLines(SalesLine2_LT);
                    CommissionMgt_LC.CopySalesDocCommToDocComm(SalesLine_LT, SalesLine2_LT);

                    //Konditionen auf abgetragener SalesLine behalten
                    OnBeforeUpdateOriginSalesLine(SalesLine_LT, SalesLine2_LT, WarehouseShipmentLine_LT, WarehouseShipmentHeader_PT, SalesHeader_LT);
                    SalesLine3_LT := SalesLine_LT;
                    IsHandled := false;
                    OnCalcAndPostPrepaymentsSOOnBeforeValidateQuantityOriginLine(SalesLine_LT, WarehouseShipmentLine_LT, SalesLine2_LT, IsHandled);
                    if not IsHandled then
                        SalesLine_LT.Validate(Quantity, WarehouseShipmentLine_LT."Qty. Outstanding");
                    SalesLine_LT.Validate("Unit Price", SalesLine3_LT."Unit Price");
                    SalesLine_LT.Validate("Line Discount %", SalesLine3_LT."Line Discount %");
                    OnAfterUpdateOriginSalesLine(SalesLine_LT, SalesLine2_LT, SalesLine3_LT, WarehouseShipmentLine_LT, WarehouseShipmentHeader_PT, SalesHeader_LT);
                end;

                SalesLine_LT.Validate("Prepayment %", SalesHeader_LT."Prepayment %");
                OnBeforeModifyOriginSalesLine(SalesLine_LT, WarehouseShipmentLine_LT, SalesHeader_LT);
                SalesLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;

        if ReleaseDocument_L then
            ReleaseSalesDocument_LC.PerformManualCheckAndRelease(SalesHeader_LT);

        Window_L.Close();
        if ApprovalsMgmt_LC.PrePostApprovalCheckSales(SalesHeader_LT) then begin
            OnCalcAndPostPrepaymentsSOOnBeforePostPpmtForInvoice(SalesHeader_LT, WarehouseShipmentHeader_PT);
            //statt
            //if ApprovalsManagement_LC.PrePostApprovalCheck(SalesHeader_LT,PurchaseHeader_LT) then begin
            SalesHeader_LT."BET FN Prepmt For Whse Shpt" := WarehouseShipmentHeader_PT."No.";
            SalesHeader_LT.Modify();
            Clear(SalesPostPrepaymentFunctions_LC);
            SalesPostPrepaymentFunctions_LC.CallSalesPostPrepaymentsForInvoiceWithSuppressCommit(SalesHeader_LT);
            if Print_L then
                GetReport(SalesHeader_LT, 0);

            WarehouseShipmentHeader_LT := WarehouseShipmentHeader_PT;
            WarehouseShipmentHeader_LT."BET FN Prepayment Invoice Pstd" := true;
            WarehouseShipmentHeader_LT.Modify();
            OnCalcAndPostPrepaymentsSOOnAfterPostPpmtForInvoice(SalesHeader_LT, WarehouseShipmentHeader_LT);
        end;
    end;

    procedure CalculatePostPrepaymentsCRMemo(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskQuestion_P: Boolean)
    var
        SalesHeader_LT: Record "Sales Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ApprovalsMgmt_LC: Codeunit "Approvals Mgmt.";
        SalesPostPrepaymentFunctions_LC: Codeunit "BET FN Sales Post Prepmt Funcs";
        Print_L: Boolean;
        Window_L: Dialog;
        Selection_L: Integer;
        CreatingDocumentTxt: Label 'Creation document...';
        PostPostAndPrintLbl: Label '&Post,Post and &Print';
        WhseDocumentContainsMoreThanOneDocumentErr: Label 'Whse. Document contains more then one document. Prepayment only for one document possible.';
    begin
        OnBeforeCalculatePostPrepaymentsCRMemo(WarehouseShipmentHeader_PT, AskQuestion_P);

        WarehouseShipmentHeader_PT.TestField("BET FN Prepayment Necessary", true);
        WarehouseShipmentHeader_PT.TestField("BET FN Prepayment Invoice Pstd", true);

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        WarehouseShipmentLine_LT.FindFirst();
        WarehouseShipmentLine_LT.SetRange("Source Type", WarehouseShipmentLine_LT."Source Type");
        WarehouseShipmentLine_LT.SetRange("Source Subtype", WarehouseShipmentLine_LT."Source Subtype");
        WarehouseShipmentLine_LT.SetFilter("Source No.", '<>%1', WarehouseShipmentLine_LT."Source No.");
        if not WarehouseShipmentLine_LT.IsEmpty() then
            Error(WhseDocumentContainsMoreThanOneDocumentErr);

        SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, WarehouseShipmentLine_LT."Source No.");
        SalesHeader_LT.TestField("Prepayment %");
        SalesHeader_LT.Validate("Posting Date", WorkDate());
        SalesHeader_LT.Modify();

        if AskQuestion_P then begin
            Selection_L := StrMenu(PostPostAndPrintLbl, 2);
            if Selection_L = 0 then
                exit;

            Print_L := Selection_L in [2];
        end;

        //if not Confirm(Text001_L,false,SalesHeader_LT."Prepayment %",WarehouseShipmentHeader_PT."No.") then
        //  exit;

        Window_L.Open(CreatingDocumentTxt);

        //ReleaseSalesDocument_LC.PerformManualRelease(SalesHeader_LT);

        Window_L.Close();
        if ApprovalsMgmt_LC.PrePostApprovalCheckSales(SalesHeader_LT) then begin
            OnCalculatePostPrepaymentsCRMemoOnBeforePostPpmtForCrMemo(SalesHeader_LT, WarehouseShipmentHeader_PT);
            //statt
            //if ApprovalsManagement_LC.PrePostApprovalCheck(SalesHeader_LT,PurchaseHeader_LT) then begin
            SalesHeader_LT."BET FN Prepmt For Whse Shpt" := WarehouseShipmentHeader_PT."No.";
            Clear(SalesPostPrepaymentFunctions_LC);
            SalesPostPrepaymentFunctions_LC.CallSalesPostPrepaymentsForCrMemoWithSuppressCommit(SalesHeader_LT);

            if Print_L then
                GetReport(SalesHeader_LT, 1);

            WarehouseShipmentHeader_LT := WarehouseShipmentHeader_PT;
            WarehouseShipmentHeader_LT."BET FN Prepayment Cr Memo Pstd" := true;
            WarehouseShipmentHeader_LT.Modify();
            OnCalculatePostPrepaymentsCRMemoOnAfterPostPpmtForCrMemo(SalesHeader_LT, WarehouseShipmentHeader_LT);
        end;
    end;

    procedure CheckAllowDeleteWhseShipment(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    begin
        if not WarehouseShipmentHeader_PT."BET FN Prepayment Necessary" then
            exit(true);

        if WarehouseShipmentHeader_PT."BET FN Prepayment Invoice Pstd" and
           not WarehouseShipmentHeader_PT."BET FN Prepayment Cr Memo Pstd"
        then
            exit(false);

        exit(true);
    end;

    procedure CallCheckAllowDeleteWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        ExistingPrepaymentsErr: Label 'Whse. Shipment %1 cannot be deleted, because a prepayment invoice exists.', Comment = '%1';
    begin
        if not CheckAllowDeleteWhseShipment(WarehouseShipmentHeader_PT) then
            Error(ExistingPrepaymentsErr, WarehouseShipmentHeader_PT."No.");
    end;

    procedure CallCheckAllowDeleteWhseShipmentForLine(var WarehouseShipmentLine_PT: Record "Warehouse Shipment Line")
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ExistingPrepaymentsErr: Label 'Whse. Shipment %1 cannot be deleted, because a prepayment invoice exists.', Comment = '%1';
    begin
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_PT."No.");
        if not CheckAllowDeleteWhseShipment(WarehouseShipmentHeader_LT) then
            Error(ExistingPrepaymentsErr, WarehouseShipmentHeader_LT."No.");
    end;

    procedure CheckSETAdvancePrepayments(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        PrepaymentMgt_LC: Codeunit "Prepayment Mgt.";
    begin
        //Prüfung ob Kennzeichen gesetzt werden darf.
        if not WarehouseShipmentHeader_PT."BET FN Prepayment Necessary" then
            exit(true);

        if WarehouseShipmentHeader_PT."BET FN Source Type" <> Database::"Sales Line" then
            exit(true);

        //Wenn unbezahlte Vorauszahlungen exitieren, dann false zurückgeben
        SalesHeader_LT.Get(WarehouseShipmentHeader_PT."BET FN Source Document", WarehouseShipmentHeader_PT."BET FN Source No");
        if PrepaymentMgt_LC.TestSalesPayment(SalesHeader_LT) then
            exit(false);

        exit(true);
    end;

    procedure ReleaseWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentHeader_PT.TestField("BET FN Prepayment Necessary", true);
        WarehouseShipmentHeader_PT.TestField("BET FN Advance Prepayments", true);

        if WarehouseShipmentHeader_PT.Status = WarehouseShipmentHeader_PT.Status::Open then begin
            Clear(WhseShipmentRelease_LC);
            WhseShipmentRelease_LC.SetSuppressCommit(true);
            WhseShipmentRelease_LC.Release(WarehouseShipmentHeader_PT);
        end;

        OnAfterReleaseWhseShipment(WarehouseShipmentHeader_PT);
    end;

    procedure FindAndSetWhsShipFromCustLedgerEntry(CustLedgerEntryNo_P: Integer)
    var
        CustLedgerEntry_LT: Record "Cust. Ledger Entry";
        DetailedCustLedgEntry_LT: Record "Detailed Cust. Ledg. Entry";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        //Vom Deb.Posten schauen, ob es sich um eine geb. Vorauszahlungsrechnung handelt und dabei schauen, um welchen WA es geht.
        //Ist der Restbetrag der Rechnung = 0, kann der WA freigegeben werden (Achtung, Freigabe erfolgt nur, wenn der Ausgleich mit einem Zahlungseingang erfolgt ist!

        if not CustLedgerEntry_LT.Get(CustLedgerEntryNo_P) then
            exit;

        if CustLedgerEntry_LT."Document Type" <> CustLedgerEntry_LT."Document Type"::Invoice then
            exit;

        if not SalesInvoiceHeader_LT.Get(CustLedgerEntry_LT."Document No.") then
            exit;

        if SalesInvoiceHeader_LT."BET FN Prepmt For Whse Shpt" = '' then
            exit;

        if not WarehouseShipmentHeader_LT.Get(SalesInvoiceHeader_LT."BET FN Prepmt For Whse Shpt") then
            exit;

        DetailedCustLedgEntry_LT.Reset();
        DetailedCustLedgEntry_LT.SetCurrentKey("Cust. Ledger Entry No.", "Posting Date");
        DetailedCustLedgEntry_LT.SetRange("Cust. Ledger Entry No.", CustLedgerEntry_LT."Entry No.");
        DetailedCustLedgEntry_LT.SetRange("Entry Type", DetailedCustLedgEntry_LT."Entry Type"::Application);
        DetailedCustLedgEntry_LT.SetFilter("Document Type", '%1|%2', DetailedCustLedgEntry_LT."Document Type"::" ", DetailedCustLedgEntry_LT."Document Type"::Payment);
        if DetailedCustLedgEntry_LT.IsEmpty() then
            exit;

        //Prüfung ob noch Restmengen vorhanden falls N Anzahlungen!!
        if not CheckSETAdvancePrepayments(WarehouseShipmentHeader_LT) then
            exit;

        WarehouseShipmentHeader_LT.Validate("BET FN Advance Prepayments", true);
        WarehouseShipmentHeader_LT.Modify();
    end;

    procedure GetReport(var SalesHeader_PT: Record "Sales Header"; DocumentType_P: Option Invoice,"Credit Memo")
    var
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        SalesInvHeader_LT: Record "Sales Invoice Header";
    begin
        // Analog COD 443 Sales-Post Prepayment (Yes/No)
        case DocumentType_P of
            DocumentType_P::Invoice:
                begin
                    SalesInvHeader_LT."No." := SalesHeader_PT."Last Prepayment No.";
                    SalesInvHeader_LT.SetRecFilter();
                    SalesInvHeader_LT.PrintRecords(false);
                end;
            DocumentType_P::"Credit Memo":
                begin
                    SalesCrMemoHeader_LT."No." := SalesHeader_PT."Last Prepmt. Cr. Memo No.";
                    SalesCrMemoHeader_LT.SetRecFilter();
                    SalesCrMemoHeader_LT.PrintRecords(false);
                end;
        end;
    end;

    procedure CreateWhseRequestForPendingPrepayment(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        WhseSalesRelease: Codeunit "Whse.-Sales Release";
    begin
        if SalesHeader.Status <> SalesHeader.Status::"Pending Prepayment" then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter(Type, '<>%1', SalesLine.Type::" ");
        SalesLine.SetFilter(Quantity, '>0');
        SalesLine.SetRange("Drop Shipment", false);
        if SalesLine.IsEmpty() then
            exit;

        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) then
            exit;

        WhseSalesRelease.Release(SalesHeader);
    end;


    internal procedure OnBeforeInvoice(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    begin
        CheckActivePreypementInvoice(SalesHeader, Handled);
        CheckPrepaymentWithInvoiceDisc(SalesHeader, Handled);
        CheckStatus(SalesHeader, Handled);
    end;

    local procedure CheckActivePreypementInvoice(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
        OneActiveHeaderErr: Label 'There is an open prepayment invoice %1, please post a credit note first.', Comment = '%1 Open PrePayment Invoice';
        IsHandled: Boolean;
    begin
        Handled := false;
        OnBeforeCheckActivePreypementInvoice(SalesHeader, IsHandled);
        if not IsHandled then begin
            SalesInvoiceHeader.Reset();
            SalesInvoiceHeader.SetCurrentKey("Prepayment Order No.", "Prepayment Invoice");
            SalesInvoiceHeader.SetRange("Prepayment Invoice", true);
            SalesInvoiceHeader.SetRange("Prepayment Order No.", SalesHeader."No.");
            SalesInvoiceHeader.SetAutoCalcFields("Remaining Amount");
            if SalesInvoiceHeader.FindSet(false) then
                repeat
                    if SalesInvoiceHeader."Remaining Amount" > 0 then
                        Error(OneActiveHeaderErr, SalesInvoiceHeader."No.");
                until SalesInvoiceHeader.Next() = 0;
        end;
    end;

    local procedure CheckStatus(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        Location: Record Location;
        StatusIsOpenErr: Label 'Please release the Sales Order.';
    begin
        Handled := false;
        if SalesHeader."Location Code" = '' then
            exit;
        if not Location.Get(SalesHeader."Location Code") then
            exit;
        if not Location."BET FN Prepay. per Whse. Shpt." then
            exit;

        // Freigabe muss bei aktivierter Einstellung "Prepayment per Warehouse Shipment" immer durch MA erfolgen
        if SalesHeader.Status = SalesHeader.Status::Open then
            Error(StatusIsOpenErr);
    end;

    local procedure CheckPrepaymentWithInvoiceDisc(var SalesHeader: Record "Sales Header"; var Handled: Boolean)
    var
        InvoiceDiscAndPreErr: Label 'Prepayment cannot be posted. Invoice discount is not allowed for prepayment percent < 100%.';
        IsHandled: Boolean;
    begin
        Handled := false;
        OnBeforeCheckPrepaymentWithInvoiceDisc(SalesHeader, IsHandled);
        if not IsHandled then begin
            SalesHeader.CalcFields("Invoice Discount Amount");
            if (SalesHeader."Invoice Discount Amount" > 0) and (SalesHeader."Prepayment %" < 100) then
                Error(InvoiceDiscAndPreErr);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPrepaymentNecessary(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPrepaymentNecessaryOnWhsePosting(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetFilterOnBeforeResetPrepaymentInOrder(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckActivePreypementInvoice(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPrepaymentWithInvoiceDisc(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesLine(var SalesLine: Record "Sales Line"; var SalesLine2: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateOriginSalesLine(var SalesLine: Record "Sales Line"; var SalesLine2: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyOriginSalesLine(var SalesLine: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateOriginSalesLine(var SalesLine: Record "Sales Line"; var SalesLine2: Record "Sales Line"; var SalesLine3: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleaseWhseShipment(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateAndPostPrepaymentsSO(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskQuestion_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnBeforeModifySalesHdr(var SalesHeader_LT: Record "Sales Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnBeforeCreateNewLine(SalesLine_LT: Record "Sales Line"; WarehouseShipmentLine_LT: Record "Warehouse Shipment Line"; var CreateNewLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnBeforeValidateQuantityNewLine(SalesLine_LT: Record "Sales Line"; WarehouseShipmentLine_LT: Record "Warehouse Shipment Line"; var SalesLine2_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnBeforeValidateQuantityOriginLine(var SalesLine_LT: Record "Sales Line"; WarehouseShipmentLine_LT: Record "Warehouse Shipment Line"; SalesLine2_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnBeforePostPpmtForInvoice(var SalesHeader_LT: Record "Sales Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcAndPostPrepaymentsSOOnAfterPostPpmtForInvoice(var SalesHeader_LT: Record "Sales Header"; var WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculatePostPrepaymentsCRMemoOnBeforePostPpmtForCrMemo(var SalesHeader_LT: Record "Sales Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculatePostPrepaymentsCRMemoOnAfterPostPpmtForCrMemo(SalesHeader_LT: Record "Sales Header"; var WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculatePostPrepaymentsCRMemo(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; AskQuestion_P: Boolean)
    begin
    end;

}

