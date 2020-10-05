/// <summary>
/// Codeunit contains event subscribers for codeunit 5761 "Whse.-Post Receipt (Yes/No)".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407864 C_5761_WhsePostRecYesNo_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt (Yes/No)", 'OnBeforeConfirmWhseReceiptPost', '', false, false)]
    local procedure OnBeforeConfirmWhseReceiptPost(var WhseReceiptLine: Record "Warehouse Receipt Line"; var HideDialog: Boolean; var IsPosted: Boolean)
    var
        WhsePostRecYesNoFun_LC: Codeunit "Whse.-Post Rec. (Yes/No) Fun.";
    begin
        // [cronus-object-functions] Wareneingang buchen mit SuppressCommit. Ersetzt codeunit 5761 "Whse.-Post Receipt (Yes/No)"."
        WhsePostRecYesNoFun_LC.WhsePostReceiptYesNo_FN(WhseReceiptLine, HideDialog, IsPosted);
    end;
}

