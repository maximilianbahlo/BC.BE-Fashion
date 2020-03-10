codeunit 5138680 "Sales-Post + Print FN"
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

    [Scope('OnPrem')]
    procedure "Code"(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean; var SendReportAsEmail_P: Boolean; var DefaultOption_P: Integer)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        SalesPostViaJobQueue_LC: Codeunit "Sales Post via Job Queue";
        TransferCustomerPost_LC: Codeunit "TransferCustomer-Post";
        ReleaseSalesDocumentFcts_LC: Codeunit "Release Sales Document Fcts.";
        SalesPost_LC: Codeunit "Sales-Post";
        JobQueuePostingNotAllowedErr: Label 'Posting via job queue is not allowed for transfer customers.';
    begin
        // beterna SKe 12.07.2019
        // Ersetzt Cronus COD82 Sales-Post + Print
        IsHandled_P := true;

        ReleaseSalesDocumentFcts_LC.CheckICDoc_FN(SalesHeader_PT);  // Fashion IC  // beterna USC 02.02.2018

        if not HideDialog_P then
            if not ConfirmPost(SalesHeader_PT, DefaultOption_P) then
                exit;

        SalesSetup_LT.Get();
        if SalesSetup_LT."Post & Print with Job Queue" and not SendReportAsEmail then begin
            if SalesHeader_PT."Transfer Customer" then
                Error(JobQueuePostingNotAllowedErr);
            SalesPostViaJobQueue_LC.EnqueueSalesDoc(SalesHeader_PT);
        end else begin
            if SalesHeader_PT."Transfer Customer" then
                TransferCustomerPost_LC.Run(SalesHeader_PT)
            else begin
                SalesPost_LC.SetSuppressCommit(true);
                SalesPost_LC.Run(SalesHeader_PT);
            end;
            GetReport(SalesHeader_PT);
        end;

        Commit();
    end;

    procedure GetReport(var SalesHeader: Record "Sales Header")
    begin
        with SalesHeader do
            case "Document Type" of
                "Document Type"::Order:
                    begin
                        if Ship then
                            PrintShip(SalesHeader);
                        if not "Transfer Customer" then   // beterna MTH 14.09.18
                            if Invoice then
                                PrintInvoice(SalesHeader);
                    end;
                "Document Type"::Invoice:
                    PrintInvoice(SalesHeader);
                "Document Type"::"Return Order":
                    begin
                        if Receive then
                            PrintReceive(SalesHeader);
                        if Invoice then
                            PrintCrMemo(SalesHeader);
                    end;
                "Document Type"::"Credit Memo":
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

        with SalesHeader do begin
            case "Document Type" of
                "Document Type"::Order:
                    // beterna MTH 14.09.18... #1206
                    if "Transfer Customer" then
                        if not Confirm(PostTransferQst, false, "Location Code", "Transfer Cust. Location Code") then
                            exit
                    else begin
                        // ...beterna MTH 14.09.18
                        Selection := StrMenu(ShipInvoiceQst, DefaultOption);
                        if Selection = 0 then
                            exit(false);
                        Ship := Selection in [1, 3];
                        Invoice := Selection in [2, 3];
                    end;  // beterna MTH 14.09.18
                "Document Type"::"Return Order":
                    begin
                        // beterna MTH 14.09.18... #1206
                        TestField("IC Source Company", '');  // IC
                        if "Transfer Customer" then
                            if not Confirm(PostTransferQst, false, "Transfer Cust. Location Code", "Location Code") then
                                exit
                        else begin
                            // ...beterna MTH 14.09.18
                            Selection := StrMenu(ReceiveInvoiceQst, DefaultOption);
                            if Selection = 0 then
                                exit(false);
                            Receive := Selection in [1, 3];
                            Invoice := Selection in [2, 3];
                        end;    // beterna MTH 14.09.18
                    end
                else
                    if not ConfirmManagement.GetResponse(
                         StrSubstNo(ConfirmationMessage(), "Document Type"), true)
                    then
                        exit(false);
            end;
            "Print Posted Documents" := true;
        end;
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

