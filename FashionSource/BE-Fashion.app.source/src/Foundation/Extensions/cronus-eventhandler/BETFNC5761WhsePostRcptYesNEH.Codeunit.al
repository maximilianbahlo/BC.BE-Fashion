/// <summary>
/// Codeunit contains event subscribers for codeunit 5761 "Whse.-Post Receipt (Yes/No)".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407864 "BET FN C5761WhsePostRcptYesNEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt (Yes/No)", OnBeforeConfirmWhseReceiptPost, '', false, false)]
    local procedure WhsePostReceiptYesNo_OnBeforeConfirmWhseReceiptPost(var WhseReceiptLine: Record "Warehouse Receipt Line"; var HideDialog: Boolean; var IsPosted: Boolean)
    var
        WhsePostRecYesNoFun_LC: Codeunit "BET FN Whse Post Rcpt Yes No";
    begin
        // [cronus-object-functions] Wareneingang buchen mit SuppressCommit. Ersetzt codeunit 5761 "Whse.-Post Receipt (Yes/No)"."
        WhsePostRecYesNoFun_LC.WhsePostReceiptYesNo_FN(WhseReceiptLine, HideDialog, IsPosted);
    end;
}

