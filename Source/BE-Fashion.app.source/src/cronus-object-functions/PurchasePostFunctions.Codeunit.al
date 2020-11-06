/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079431 "PurchasePost Functions"
{
    // beterna CLI 15.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD91 ausgelagert
    // beterna CLI 13.05.19 CallPurchPostWithSupressedCommit eingefügt
    // beterna CLI 14.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    var
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';

    [Scope('OnPrem')]
    procedure CallPurchPostWithSupressedCommit(var PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchPost_LC: Codeunit "Purch.-Post";
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        PurchPost_LC.SetSuppressCommit(true);
        PurchPost_LC.Run(PurchaseHeader_PT);
    end;

    [Scope('OnPrem')]
    procedure ConfirmPostICPurchase(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    begin
        // beterna CLI 15.03.19
        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::"Return Order":
                // Fashion IC
                if PurchaseHeader_PT."Buy-from IC Partner Code" <> '' then
                    if not Confirm(PostConfirmQst, false, PurchaseHeader_PT."Document Type") then begin
                        IsHandled_P := true;
                        exit;
                    end else begin
                        PurchaseHeader_PT.Ship := true;
                        PurchaseHeader_PT.Invoice := false;
                        HideDialog_P := true;
                        PurchaseHeader_PT."Print Posted Documents" := false;
                    end;
        end;
    end;
}

