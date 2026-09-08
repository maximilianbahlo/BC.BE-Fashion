/// <summary>
/// Codeunit contains event subscribers for codeunit 5765 "Whse.-Post Shipment + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407863 "BET FN C5765WhsePostShptPrtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment + Print", OnBeforeCode, '', false, false)]
    local procedure WhsePostShipmentPrint_OnBeforeCode(var WhseShptLine: Record "Warehouse Shipment Line"; var HideDialog: Boolean; var Invoice: Boolean; var IsPosted: Boolean)
    var
        WhsePostShipPrintFunc_LC: Codeunit "BET FN WhsePostShpt Print Func";
    begin
        // [cronus-object-functions] Post Warehouse Shipment with SuooressCommit. Replaces codeunit 5765 "Whse.-Post Shipment + Print".
        WhsePostShipPrintFunc_LC.WhsePostShipmentPrint_FN(WhseShptLine, HideDialog, Invoice, IsPosted);
    end;
}

