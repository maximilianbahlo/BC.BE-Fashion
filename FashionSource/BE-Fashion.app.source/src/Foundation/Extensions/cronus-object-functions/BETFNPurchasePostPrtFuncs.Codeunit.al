/// <summary>
/// [cronus-object-functions]
/// Modules: [intercompany]
/// </summary>
codeunit 5079449 "BET FN Purchase Post Prt Funcs"
{
    Access = Public;

    /// <summary>
    /// SetPostingFlagsForICPurchaseOrder.
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SetPostingFlagsForICPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        PostAndPrintQst: Label 'Do you want to post and print the %1?', Comment = '%1 = Document Type';
    begin
        // [intercompany]
        if PurchaseHeader."Buy-from IC Partner Code" <> '' then begin
            IsHandled := true;
            if not ConfirmManagement.GetResponse(StrSubstNo(PostAndPrintQst, PurchaseHeader."Document Type"), false) then
                exit;

            PurchaseHeader.Ship := true;
            PurchaseHeader.Invoice := false;
        end
    end;

    /// <summary>
    /// Call codeunit 90 without commits
    /// </summary>
    /// <param name="PurchaseHeader">VAR Record "Purchase Header".</param>
    /// <param name="IsHandled"></param>
    procedure RunPurchPostWithSuppressCommit(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
    begin
        IsHandled := true;
        BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
    end;
}

