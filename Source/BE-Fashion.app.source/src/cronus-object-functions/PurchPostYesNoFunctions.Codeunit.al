/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079451 "Purch-PostYesNo Functions"
{
    // beterna CLI 13.05.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD91 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure PurchPostYesNo_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
        // beterna CLI 13.05.19
        // FN Funktion zum Aufruf von COD 90 "Purch-Post" ohne commit. Ersetzt COD 91 Code().
        if IsHandled_P then
            exit;

        // Buchung ohne Commit
        if (PurchaseHeader_PT."Document Type" = PurchaseHeader_PT."Document Type"::"Return Order") and
           (PurchaseHeader_PT."Buy-from IC Partner Code" <> '') then begin
            if not AskConfirmIC_FN(PurchaseHeader_PT, HideDialog_P) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT);
        end else begin
            if not ConfirmPost_FN(PurchaseHeader_PT) then begin
                IsHandled_P := true;
                exit;
            end;
            CallPurchPostWithSupressedCommit_FN(PurchaseHeader_PT);
        end;
        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    local procedure CallPurchPostWithSupressedCommit_FN(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchSetup_LT: Record "Purchases & Payables Setup";
        PurchasePostFunctions_LC: Codeunit "PurchasePost Functions";
        FunctionalityNotSupportedErr: Label 'Funktionalität wird nicht unterstützt, da ohne COMMIT gebucht wird.';
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        PurchSetup_LT.Get();
        if PurchSetup_LT."Post with Job Queue" then
            //PurchSetup_LT.TestField("Post with Job Queue",FALSE); // PurchPostViaJobQueue_LC bucht ohne Commit - daher vorerst keine Unterstützung
            Error(FunctionalityNotSupportedErr)
        // PurchPostViaJobQueue_LC.EnqueuePurchDoc(PurchaseHeader_PT)
        else
            PurchasePostFunctions_LC.CallPurchPostWithSupressedCommit(PurchaseHeader_PT);
    end;

    local procedure ConfirmPost_FN(var PurchaseHeader: Record "Purchase Header"): Boolean
    var
        Selection: Integer;
        ReceiveInvoiceQst: Label '&Receive,&Invoice,Receive &and Invoice';
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
        ShipInvoiceQst: Label '&Ship,&Invoice,Ship &and Invoice';
    begin
        // beterna CLI 13.05.19
        // analog CU 91 ConfirmPost().
        case PurchaseHeader."Document Type" of
            PurchaseHeader."Document Type"::Order:
                begin
                    Selection := StrMenu(ReceiveInvoiceQst, 3);
                    if Selection = 0 then
                        exit(false);
                    PurchaseHeader.Receive := Selection in [1, 3];
                    PurchaseHeader.Invoice := Selection in [2, 3];
                end;
            PurchaseHeader."Document Type"::"Return Order":
                begin
                    Selection := StrMenu(ShipInvoiceQst, 3);
                    if Selection = 0 then
                        exit(false);
                    PurchaseHeader.Ship := Selection in [1, 3];
                    PurchaseHeader.Invoice := Selection in [2, 3];
                end
            else
                if not Confirm(PostConfirmQst, false, Format(PurchaseHeader."Document Type")) then
                    exit(false);
        end;
        PurchaseHeader."Print Posted Documents" := false;

        exit(true);
    end;

    local procedure AskConfirmIC_FN(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean): Boolean
    var
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';
    begin
        // beterna CLI 13.05.19
        // Confirm vor Buchung aus COD 91.
        if not HideDialog_P then
            case PurchaseHeader_PT."Document Type" of
                PurchaseHeader_PT."Document Type"::"Return Order":
                    if PurchaseHeader_PT."Buy-from IC Partner Code" <> '' then begin
                        if not Confirm(PostConfirmQst, false, PurchaseHeader_PT."Document Type") then
                            exit(false);

                        PurchaseHeader_PT.Ship := true;
                        PurchaseHeader_PT.Invoice := false;
                    end;
            end;
        exit(true);
    end;
}

