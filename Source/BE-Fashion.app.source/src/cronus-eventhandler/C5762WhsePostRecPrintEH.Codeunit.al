/// <summary>
/// Codeunit contains event subscribers for codeunit 5762 "Whse.-Post Receipt + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407865 C_5762_WhsePostRecPrint_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Print", 'OnBeforeCode', '', false, false)]
    local procedure OnBeforeCode(var WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        WhsePostRecPrintFun_LC: Codeunit "Whse.-Post Rec. + Print Fun.";
    begin
        // [cronus-object-functions] Wareneingang buchen und drucken mit SuppressCommit. Ersetzt codeunit 5762 "Whse.-Post Receipt + Print".
        WhsePostRecPrintFun_LC.WhsePostReceiptPrint_FN(WhseReceiptLine, IsHandled);
    end;
}

