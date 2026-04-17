/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5138680 "BET FN Sales Posting Print FN"
{
    TableNo = "Sales Header";
    Access = Public;
    Permissions = tabledata "Return Receipt Header" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "Sales Cr.Memo Header" = r,
                      tabledata "Sales Invoice Header" = r,
                      tabledata "Sales Shipment Header" = r;

    var
        SendReportAsEmailGlobal: Boolean;
        PostAndEmailQst: Label 'Do you want to post and email the %1?', Comment = '%1 = Document Type';
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';

    procedure "Code2"(var SalesHeader: Record "Sales Header"; HideDialog: Boolean; var IsHandled: Boolean; SendReportAsEmail: Boolean; DefaultOption: Integer)
    var
        SalesSetup: Record "Sales & Receivables Setup";
        SalesPostICPostingFunct: Codeunit "BET FN Sales Post IC Post Func";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        SalesPostViaJobQueue: Codeunit "Sales Post via Job Queue";
        JobQueuePostingNotAllowedErr: Label 'Posting via job queue is not allowed for transfer customers.';
    begin
        IsHandled := true;
        SendReportAsEmailGlobal := SendReportAsEmail;

        // [intercompany]
        SalesPostICPostingFunct.CheckICDocument(SalesHeader);

        if not HideDialog then
            if not ConfirmPost(SalesHeader, DefaultOption) then
                exit;

        SalesSetup.Get();
        if SalesSetup."Post & Print with Job Queue" and not SendReportAsEmail then begin
            if SalesHeader."BET FN Transfer Customer" then
                Error(JobQueuePostingNotAllowedErr);
            SalesPostViaJobQueue.EnqueueSalesDoc(SalesHeader);
        end else begin
            Clear(BETFNSalesPostingFunctions);
            BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader);
            GetReport(SalesHeader);
        end;

        Commit(); // persist the posted changes before printing the document
    end;

    procedure GetReport(var SalesHeader: Record "Sales Header")
    begin
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    if SalesHeader.Ship then
                        PrintShip(SalesHeader);
                    if not SalesHeader."BET FN Transfer Customer" then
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
                if SalesHeader."BET FN Transfer Customer" then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostTransferQst, SalesHeader."Location Code", SalesHeader."BET FN Transfer Cust Loc Code"), false) then
                        exit;
                end else begin
                    Selection := StrMenu(ShipInvoiceQst, DefaultOption);
                    if Selection = 0 then
                        exit(false);
                    SalesHeader.Ship := Selection in [1, 3];
                    SalesHeader.Invoice := Selection in [2, 3];
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    SalesHeader.TestField(SalesHeader."BET FN Intercompany Source Co", '');
                    // IC
                    if SalesHeader."BET FN Transfer Customer" then begin
                        if not ConfirmManagement.GetResponse(StrSubstNo(PostTransferQst, SalesHeader."BET FN Transfer Cust Loc Code", SalesHeader."Location Code"), false) then
                            exit;
                    end else begin
                        Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
                        if Selection = 0 then
                            exit(false);
                        SalesHeader.Receive := Selection in [1, 3];
                        SalesHeader.Invoice := Selection in [2, 3];
                    end;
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
        if SendReportAsEmailGlobal then
            exit(PostAndEmailQst);
        exit(PostAndPrintQst);
    end;

    local procedure PrintReceive(SalesHeader: Record "Sales Header")
    var
        ReturnRcptHeader: Record "Return Receipt Header";
    begin
        Commit(); // persist the posting before reading the posted return receipt for printing
        ReturnRcptHeader."No." := SalesHeader."Last Return Receipt No.";
        if ReturnRcptHeader.Find() then;
        ReturnRcptHeader.SetRecFilter();

        if SendReportAsEmailGlobal then
            ReturnRcptHeader.EmailRecords(true)
        else
            ReturnRcptHeader.PrintRecords(false);
    end;

    local procedure PrintInvoice(SalesHeader: Record "Sales Header")
    var
        SalesInvHeader: Record "Sales Invoice Header";
    begin
        Commit(); // persist the posting before reading the posted sales invoice for printing
        if SalesHeader."Last Posting No." = '' then
            SalesInvHeader."No." := SalesHeader."No."
        else
            SalesInvHeader."No." := SalesHeader."Last Posting No.";
        SalesInvHeader.Find();
        SalesInvHeader.SetRecFilter();

        if SendReportAsEmailGlobal then
            SalesInvHeader.EmailRecords(true)
        else
            SalesInvHeader.PrintRecords(false);
    end;

    local procedure PrintShip(SalesHeader: Record "Sales Header")
    var
        SalesShptHeader: Record "Sales Shipment Header";
    begin
        Commit(); // persist the posting before reading the posted sales shipment for printing
        SalesShptHeader."No." := SalesHeader."Last Shipping No.";
        if SalesShptHeader.Find() then;
        SalesShptHeader.SetRecFilter();

        if SendReportAsEmailGlobal then
            SalesShptHeader.EmailRecords(true)
        else
            SalesShptHeader.PrintRecords(false);
    end;

    local procedure PrintCrMemo(SalesHeader: Record "Sales Header")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        Commit(); // persist the posting before reading the posted sales credit memo for printing
        if SalesHeader."Last Posting No." = '' then
            SalesCrMemoHeader."No." := SalesHeader."No."
        else
            SalesCrMemoHeader."No." := SalesHeader."Last Posting No.";
        SalesCrMemoHeader.Find();
        SalesCrMemoHeader.SetRecFilter();

        if SendReportAsEmailGlobal then
            SalesCrMemoHeader.EmailRecords(true)
        else
            SalesCrMemoHeader.PrintRecords(false);
    end;
}

