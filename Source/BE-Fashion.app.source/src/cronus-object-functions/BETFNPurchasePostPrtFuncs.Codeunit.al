/// <summary>
/// [cronus-object-functions]
/// Modules: [intercompany]
/// </summary>
codeunit 5079449 "BET FN Purchase Post Prt Funcs"
{
    // beterna CLI 10.05.19 Objekte angelegt, Code-Isolierung: FN-Code aus COD92 ausgelagert
    // beterna CLI 13.05.19 Anpassung analog Verarbeitung in COD81 / COD5407838 / COD5079430
    // beterna CLI 14.05.19 keine Änderung


    trigger OnRun()
    begin
    end;

    procedure SetPostingFlagsForICPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    begin
        // [intercompany]
        if PurchaseHeader."Buy-from IC Partner Code" <> '' then begin
            IsHandled := true;
            if not Confirm(PostAndPrintQst, false, PurchaseHeader."Document Type") then
                exit;

            PurchaseHeader.Ship := true;
            PurchaseHeader.Invoice := false;
        end
    end;

    /// <summary>
    /// Call codeunit 90 without commits
    /// </summary>
    /// <param name="PurchHeader"></param>
    /// <param name="IsHandled"></param>
    procedure RunPurchPostWithSuppressCommit(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
    begin
        IsHandled := true;
        BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
    end;
}

