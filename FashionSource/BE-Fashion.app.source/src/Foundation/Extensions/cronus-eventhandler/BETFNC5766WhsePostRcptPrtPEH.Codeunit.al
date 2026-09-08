/// <summary>
/// Codeunit contains event subscribers for codeunit 5766 "Whse.-Post Receipt + Pr. Pos.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407867 "BET FN C5766WhsePostRcptPrtPEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt + Pr. Pos.", OnBeforeCode, '', false, false)]
    local procedure WhsePostReceiptPrPos_OnBeforeCode(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    var
        WhsePostRecPPFunctions_LC: Codeunit "BET FN WhsePostRcpt PP Funcs";
    begin
        // [cronus-object-functions] Wareneingang buchen und drucken mit SuppressCommit. Ersetzt codeunit 5766 "Whse.-Post Receipt + Pr. Pos.".
        WhsePostRecPPFunctions_LC.WhsePostReceiptPrPos_FN(WarehouseReceiptLine, IsHandled);
    end;
}

