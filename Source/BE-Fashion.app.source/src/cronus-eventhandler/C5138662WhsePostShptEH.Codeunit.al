/// <summary>
/// Codeunit contains event subscribers for codeunit 5138662 "Whse.-Post Shipment FN".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407805 C_5138662_WhsePostShpt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment FN", 'OnBeforeRun', '', false, false)]
    local procedure OnBeforeRun_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFunctions_LC: Codeunit "Whse.-Post Shipment Functions";
    begin
        // [cronus-object-functions] FN-Prüfungen vor WA-Buchung
        WhsePostShipmentFunctions_LC.CheckBeforePosting(WarehouseShipmentLine);

        // [cronus-object-functions] "Zu liefern" initialisieren, Frachtkosten berechnen
        WhsePostShipmentFunctions_LC.PreparePosting_FN(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment FN", 'OnAfterPostWhseShipment', '', false, false)]
    local procedure OnAfterPostWhseShipment_FN3(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "Whse.-Post Shipment Functions";
    begin
        // [cronus-object-functions] FN-Funktionalität nach WA-Buchung.
        WhsePostShipmentFunctions_LC.AfterPostWhseShipment_FN(WarehouseShipmentHeader);
    end;
}

