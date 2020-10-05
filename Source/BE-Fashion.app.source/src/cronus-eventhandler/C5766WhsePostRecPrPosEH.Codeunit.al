/// <summary>
/// Codeunit contains event subscribers for codeunit 5766 "Whse.-Post Receipt + Pr. Pos.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407867 C_5766_WhsePostRecPrPos_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Pr. Pos.", 'OnBeforeCode', '', false, false)]
    local procedure OnBeforeCode(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        WhsePostRecPPFunctions_LC: Codeunit "Whse.-Post Rec. PP Functions";
    begin
        // [cronus-object-functions] Wareneingang buchen und drucken mit SuppressCommit. Ersetzt codeunit 5766 "Whse.-Post Receipt + Pr. Pos.".
        WhsePostRecPPFunctions_LC.WhsePostReceiptPrPos_FN(WarehouseReceiptLine, IsHandled);
    end;
}

