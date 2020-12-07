/// <summary>
/// Codeunit contains event subscribers for codeunit 5138662 "Whse.-Post Shipment FN".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407805 "BET FN C5138662WhsePostShptEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Warehouse Post Shpt FN", 'OnBeforeRun', '', false, false)]
    local procedure OnBeforeRun_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFunctions_LC: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [cronus-object-functions] FN-Prüfungen vor WA-Buchung
        WhsePostShipmentFunctions_LC.CheckBeforePosting(WarehouseShipmentLine);

        // [cronus-object-functions] "Zu liefern" initialisieren, Frachtkosten berechnen
        WhsePostShipmentFunctions_LC.PreparePosting_FN(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Warehouse Post Shpt FN", 'OnAfterPostWhseShipment', '', false, false)]
    local procedure OnAfterPostWhseShipment_FN3(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [cronus-object-functions] FN-Funktionalität nach WA-Buchung.
        WhsePostShipmentFunctions_LC.AfterPostWhseShipment_FN(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5138662, 'OnAfterPostWhseShipmentOnBeforeCreateInvoice_FN', '', false, false)]
    local procedure OnAfterPostWhseShipmentOnBeforeCreateInvoice_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // [freight-costs] Geb. WA Nebenkosten.
        WhseFreightCostMgt_LC.CreatePostedWhseAdditionalCosts(WarehouseShipmentHeader."No.", WarehouseShipmentHeader."Shipping No."); // BEDAV SF 26.02.16
    end;
}

