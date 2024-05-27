/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079430 "BET FN Sales Post Yes No Funcs"
{


    procedure SalesPostYesNo_FN(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    var
    begin
        // beterna SKe 24.04.2019
        // FN Funktion zum Aufruf von Cod 80 Sales-Post. Ersetzt CU 81 Code().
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

    procedure CallSalesPostWithSupressedCommit(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean)
    var
        SalesSetup_LT: Record "Sales & Receivables Setup";
        SalesPostFunctions_LC: Codeunit "BET FN Sales Posting Functions";
        FunctionalityNotSupportedErr: Label 'Posting without a COMMIT is currently not supported.';
    begin
        // beterna SKe 24.04.2019
        // Buchung CU 80 ohne COMMIT.
        SalesSetup_LT.Get();
        if SalesSetup_LT."Post with Job Queue" then
            //SalesSetup_LT.TestField("Post with Job Queue",false); // SalesPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // SalesPostViaJobQueue_LC.EnqueueSalesDoc(SalesHeader_PT)
        else
            SalesPostFunctions_LC.CallSalesPostWithSupressedCommit(SalesHeader_PT);
    end;

    local procedure ConfirmPost(var SalesHeader: Record "Sales Header"): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        Confirmed: Boolean;
        IsHandled: Boolean;
        Selection: Integer;
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
        ShipTxt: Label '&Ship';
    begin
        OnBeforeConfirmPost(SalesHeader, Confirmed, IsHandled);
        if IsHandled then
            exit(Confirmed);

        // beterna SKe 24.04.2019
        // analog CU 81 ConfirmPost().

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                if SalesHeader."BET FN Transfer Customer" then begin
                    Selection := StrMenu(ShipTxt, 1);
                    SalesHeader.Ship := Selection in [1];
                    if Selection = 0 then
                        exit(false);
                end else begin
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
                if not ConfirmManagement.GetResponse(StrSubstNo(PostConfirmQst, Format(SalesHeader."Document Type")), false) then
                    exit(false);
        end;
        SalesHeader."Print Posted Documents" := false;

        exit(true);
    end;

    local procedure AskConfirmForTransfer(var SalesHeader_PT: Record "Sales Header"; var HideDialog_P: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        PostTransferQst: Label 'Post transfer from location %1 to location %2?', Comment = '%1, %2';
    begin
        // beterna SKe 17.04.2019
        // Confirm vor Buchung aus CU 81.
        if not HideDialog_P then
            case SalesHeader_PT."Document Type" of
                SalesHeader_PT."Document Type"::Order:
                    if SalesHeader_PT."BET FN Transfer Customer" then
                        if not ConfirmManagement.GetResponse(StrSubstNo(PostTransferQst, SalesHeader_PT."Location Code", SalesHeader_PT."BET FN Transfer Cust Loc Code"), false) then
                            exit(false);
                SalesHeader_PT."Document Type"::"Return Order":
                    begin
                        SalesHeader_PT.TestField(SalesHeader_PT."BET FN Intercompany Source Co", '');
                        // IC
                        if SalesHeader_PT."BET FN Transfer Customer" then
                            if not ConfirmManagement.GetResponse(StrSubstNo(PostTransferQst, SalesHeader_PT."BET FN Transfer Cust Loc Code", SalesHeader_PT."Location Code"), false) then
                                exit(false);
                    end
            end;
        exit(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeConfirmPost(var SalesHeader: Record "Sales Header"; var Confirmed: Boolean; var IsHandled: Boolean)
    begin
    end;
}

