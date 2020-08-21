/// <summary>
/// Codeunit contains event subscribers for codeunit 5761 "Whse.-Post Receipt (Yes/No)".
/// </summary>
codeunit 5407864 C_5761_WhsePostRecYesNo_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt (Yes/No)", 'OnBeforeConfirmWhseReceiptPost', '', false, false)]
    local procedure OnBeforeConfirmWhseReceiptPost(var WhseReceiptLine: Record "Warehouse Receipt Line"; var HideDialog: Boolean; var IsPosted: Boolean)
    var
        WhsePostRecYesNoFun_LC: Codeunit "Whse.-Post Rec. (Yes/No) Fun.";
    begin
        // beterna SKe 20.05.2019
        // Wareneingang buchen. Ersetzt COD5761 Whse.-Post Receipt (Yes/No)
        WhsePostRecYesNoFun_LC.WhsePostReceiptYesNo_FN(WhseReceiptLine, HideDialog, IsPosted);
    end;
}

