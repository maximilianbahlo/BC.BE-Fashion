/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5138680 "BET FN Sales Posting Print FN"
{
    // beterna SKe 12.07.2019 - erstellt.

    TableNo = "Sales Header";

    trigger OnRun()
    // var
    //     SalesHeader: Record "Sales Header";
    begin
        // Aufruf über COD82 Sales-Post + Print
    end;

    var
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
        PostAndEmailQst: Label 'Do you want to post and email the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        SendReportAsEmail: Boolean;

    procedure "Code"(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean; var SendReportAsEmail_P: Boolean; var DefaultOption_P: Integer)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        SalesPostViaJobQueue_LC: Codeunit "Sales Post via Job Queue";
        ReleaseSalesDocumentFcts_LC: Codeunit "BET FN Release Sales Doc Funcs";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        SalesPostICPostingFunct_LC: Codeunit "BET FN Sales Post IC Post Func";
        JobQueuePostingNotAllowedErr: Label 'Posting via job queue is not allowed for transfer customers.';
    begin
        // beterna SKe 12.07.2019
        // Ersetzt Cronus COD82 Sales-Post + Print
        IsHandled_P := true;

        SalesPostICPostingFunct_LC.CheckICDocument(SalesHeader_PT); // [intercompany]

        if not HideDialog_P then
            if not ConfirmPost(SalesHeader_PT, DefaultOption_P) then
                exit;

        SalesSetup_LT.Get();
        if SalesSetup_LT."Post & Print with Job Queue" and not SendReportAsEmail then begin
            if SalesHeader_PT."BET FN Transfer Customer" then
                Error(JobQueuePostingNotAllowedErr);
            SalesPostViaJobQueue_LC.EnqueueSalesDoc(SalesHeader_PT);
        end else begin
            Clear(BETFNSalesPostingFunctions);
            BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_PT);
            GetReport(SalesHeader_PT);
        end;

        Commit();
    end;

    procedure GetReport(var SalesHeader: Record "Sales Header")
    begin
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    if SalesHeader.Ship then
                        PrintShip(SalesHeader);
                    if not SalesHeader."BET FN Transfer Customer" then
                        // beterna MTH 14.09.18
                        if SalesHeader.Invoice then
                            PrintInvoice(SalesHeader);
                end;
            SalesHeader."Document Type"::Invoice:
                PrintInvoice(SalesHeader);
            SalesHeader."Document Type"::"Return Order":
                begin
                    if SalesHeader.Receive then
                        PrintReceive(SalesHeader);
                    if SalesHeader.Invoice then
                        PrintCrMemo(SalesHeader);
                end;
            SalesHeader."Document Type"::"Credit Memo":
                PrintCrMemo(SalesHeader);
        end;
    end;

    local procedure ConfirmPost(var SalesHeader: Record "Sales Header"; DefaultOption: Integer): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        Selection: Integer;
        PostTransferQst: Label 'Post Transfer from %1 to %2?', Comment = '%1, %2';
    begin
        if DefaultOption > 3 then
            DefaultOption := 3;
        if DefaultOption <= 0 then
            DefaultOption := 1;

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                // beterna MTH 14.09.18... #1206
                if SalesHeader."BET FN Transfer Customer" then
                    if not Confirm(PostTransferQst, false, SalesHeader."Location Code", SalesHeader."BET FN Transfer Cust Loc Code") then
                        exit
                    else begin
                        // ...beterna MTH 14.09.18
                        Selection := StrMenu(ShipInvoiceQst, DefaultOption);
                        if Selection = 0 then
                            exit(false);
                        SalesHeader.Ship := Selection in [1, 3];
                        SalesHeader.Invoice := Selection in [2, 3];
                    end;
            // beterna MTH 14.09.18
            SalesHeader."Document Type"::"Return Order":
                begin
                    // beterna MTH 14.09.18... #1206
                    SalesHeader.TestField(SalesHeader."BET FN Intercompany Source Co", '');
                    // IC
                    if SalesHeader."BET FN Transfer Customer" then
                        if not Confirm(PostTransferQst, false, SalesHeader."BET FN Transfer Cust Loc Code", SalesHeader."Location Code") then
                            exit
                        else begin
                            // ...beterna MTH 14.09.18
                            Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
                            if Selection = 0 then
                                exit(false);
                            SalesHeader.Receive := Selection in [1, 3];
                            SalesHeader.Invoice := Selection in [2, 3];
                        end;
                    // beterna MTH 14.09.18
                end
            else
                if not ConfirmManagement.GetResponse(
                     StrSubstNo(ConfirmationMessage(), SalesHeader."Document Type"), true)
                then
                    exit(false);
        end;
        SalesHeader."Print Posted Documents" := true;

        exit(true);
    end;

    local procedure ConfirmationMessage(): Text
    begin
        if SendReportAsEmail then
            exit(PostAndEmailQst);
        exit(PostAndPrintQst);
    end;

    local procedure PrintReceive(SalesHeader: Record "Sales Header")
    var
        ReturnRcptHeader: Record "Return Receipt Header";
    begin
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559

        ReturnRcptHeader."No." := SalesHeader."Last Return Receipt No.";
        if ReturnRcptHeader.Find() then;
        ReturnRcptHeader.SetRecFilter();

        if SendReportAsEmail then
            ReturnRcptHeader.EmailRecords(true)
        else
            ReturnRcptHeader.PrintRecords(false);
    end;

    local procedure PrintInvoice(SalesHeader: Record "Sales Header")
    var
        SalesInvHeader: Record "Sales Invoice Header";
    begin
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
        if SalesHeader."Last Posting No." = '' then
            SalesInvHeader."No." := SalesHeader."No."
        else
            SalesInvHeader."No." := SalesHeader."Last Posting No.";
        SalesInvHeader.Find();
        SalesInvHeader.SetRecFilter();

        if SendReportAsEmail then
            SalesInvHeader.EmailRecords(true)
        else
            SalesInvHeader.PrintRecords(false);
    end;

    local procedure PrintShip(SalesHeader: Record "Sales Header")
    var
        SalesShptHeader: Record "Sales Shipment Header";
    begin
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
        SalesShptHeader."No." := SalesHeader."Last Shipping No.";
        if SalesShptHeader.Find() then;
        SalesShptHeader.SetRecFilter();

        if SendReportAsEmail then
            SalesShptHeader.EmailRecords(true)
        else
            SalesShptHeader.PrintRecords(false);
    end;

    local procedure PrintCrMemo(SalesHeader: Record "Sales Header")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
        if SalesHeader."Last Posting No." = '' then
            SalesCrMemoHeader."No." := SalesHeader."No."
        else
            SalesCrMemoHeader."No." := SalesHeader."Last Posting No.";
        SalesCrMemoHeader.Find();
        SalesCrMemoHeader.SetRecFilter();

        if SendReportAsEmail then
            SalesCrMemoHeader.EmailRecords(true)
        else
            SalesCrMemoHeader.PrintRecords(false);
    end;
}

