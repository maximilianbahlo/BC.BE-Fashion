/// <summary>
/// Codeunit contains event subscribers for codeunit 5765 "Whse.-Post Shipment + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407863 C_5765_PrintWhsePShipPrint_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment + Print", 'OnBeforeCode', '', false, false)]
    local procedure OnBeforeCode(var WhseShptLine: Record "Warehouse Shipment Line"; var HideDialog: Boolean; var Invoice: Boolean; var IsPosted: Boolean)
    var
        WhsePostShipPrintFunc_LC: Codeunit "Whse.-Post Ship. + Print Func.";
    begin
        // [cronus-object-functions] Warenausgang buchen und drucken mit SuppressCommit. Ersetzt codeunit 5765 "Whse.-Post Shipment + Print".
        WhsePostShipPrintFunc_LC.WhsePostShipmentPrint_FN(WhseShptLine, HideDialog, Invoice, IsPosted);
    end;
}

