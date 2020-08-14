codeunit 5079430 "Sales-PostYesNo Functions"
{
    // beterna CLI 14.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD81 ausgelagert
    // beterna SKe 17.04.2019 - PostSalesHeaderAsTransfer(), AskConfirm().
    // beterna SKe 24.04.2019 - CallSalesPostWithSupressedCommit()


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SalesPostYesNo_FN(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    var
    begin
        // beterna SKe 24.04.2019
        // FN Funktion zum Aufruf von CU 80 Sales-Post. Ersetzt CU 81 Code().
        if IsHandled_P then
            exit;

        // Buchung ohne Commit
        if not ConfirmPost(SalesHeader_PT) then begin
            IsHandled_P := true;
            exit;
        end;
        CallSalesPostWithSupressedCommit(SalesHeader_PT, HideDialog_P);
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CallSalesPostWithSupressedCommit(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        SalesPostFunctions_LC: Codeunit "Sales-Post Functions";
        FunctionalityNotSupportedErr: Label 'Funktionalität wird nicht unterstützt, da ohne COMMIT gebucht wird.';
    begin
        // beterna SKe 24.04.2019
        // Buchung CU 80 ohne COMMIT.
        SalesSetup_LT.Get();
        if SalesSetup_LT."Post with Job Queue" then
            //SalesSetup_LT.TESTFIELD("Post with Job Queue",FALSE); // SalesPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // SalesPostViaJobQueue_LC.EnqueueSalesDoc(SalesHeader_PT)
        else
            SalesPostFunctions_LC.CallSalesPostWithSupressedCommit(SalesHeader_PT);
    end;

    local procedure ConfirmPost(var SalesHeader: Record "Sales Header"): Boolean
    var
        Selection: Integer;
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
    begin
        // beterna SKe 24.04.2019
        // analog CU 81 ConfirmPost().
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    Selection := StrMenu(ShipInvoiceQst, 3);
                    SalesHeader.Ship := Selection in [1, 3];
                    SalesHeader.Invoice := Selection in [2, 3];
                    if Selection = 0 then
                        exit(false);
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    Selection := StrMenu(ReceiveInvoiceQst, 3);
                    if Selection = 0 then
                        exit(false);
                    SalesHeader.Receive := Selection in [1, 3];
                    SalesHeader.Invoice := Selection in [2, 3];
                end
            else
                if not Confirm(PostConfirmQst, false, Format(SalesHeader."Document Type")) then
                    exit(false);
        end;
        SalesHeader."Print Posted Documents" := false;

        exit(true);
    end;

    local procedure AskConfirmForTransfer(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean): Boolean
    var
        PostTransferQst: Label 'Post transfer from location %1 to location %2?', Comment = '%1, %2';
    begin
        // beterna SKe 17.04.2019
        // Confirm vor Buchung aus CU 81.
        if not HideDialog_P then
            case SalesHeader_PT."Document Type" of
                SalesHeader_PT."Document Type"::Order:
                    if SalesHeader_PT."Transfer Customer" then
                        if not Confirm(PostTransferQst, false, SalesHeader_PT."Location Code", SalesHeader_PT."Transfer Cust. Location Code") then
                            exit(false);
                SalesHeader_PT."Document Type"::"Return Order":
                    begin
                        SalesHeader_PT.TestField(SalesHeader_PT."IC Source Company", '');
                        // IC
                        if SalesHeader_PT."Transfer Customer" then
                            if not Confirm(PostTransferQst, false, SalesHeader_PT."Transfer Cust. Location Code", SalesHeader_PT."Location Code") then
                                exit(false);
                    end
            end;
        exit(true);
    end;
}

