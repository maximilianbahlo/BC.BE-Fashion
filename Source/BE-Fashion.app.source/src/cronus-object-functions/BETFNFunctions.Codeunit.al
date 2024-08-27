/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079431 "BET FN Functions"
{
    // beterna CLI 15.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD91 ausgelagert
    // beterna CLI 13.05.19 CallPurchPostWithSupressedCommit eingefügt
    // beterna CLI 14.05.19 keine Änderung

    ObsoleteState = Pending;
    ObsoleteReason = 'Pending Removal';
    ObsoleteTag = '22.0';


    var
        PostConfirmQst: Label 'Do you want to post the %1?', Comment = '%1 = Document Type';

    /// <summary>
    /// CallPurchPostWithSupressedCommit.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    [Obsolete('moved to codeunit "BET FN Purchase Posting Funcs"', '22.0')]
    procedure CallPurchPostWithSupressedCommit(var PurchaseHeader_PT: Record "Purchase Header")
    var
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
    begin
        // beterna CLI 13.05.19
        // Buchung CU 90 ohne COMMIT.
        BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader_PT);
    end;

    /// <summary>
    /// ConfirmPostICPurchase.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="HideDialog_P">VAR Boolean.</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    [Obsolete('#18569', '20.4')]
    procedure ConfirmPostICPurchase(var PurchaseHeader_PT: Record "Purchase Header"; var HideDialog_P: Boolean; var IsHandled_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        // beterna CLI 15.03.19
        case PurchaseHeader_PT."Document Type" of
            PurchaseHeader_PT."Document Type"::"Return Order":
                // [intercompany]
                if PurchaseHeader_PT."Buy-from IC Partner Code" <> '' then
                    if not ConfirmManagement.GetResponse(StrSubstNo(PostConfirmQst, PurchaseHeader_PT."Document Type"), false) then begin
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

