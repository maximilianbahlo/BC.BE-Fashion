/// <summary>
/// Codeunit contains event subscribers for codeunit 5995 "BET FN Service Warehouse Mgt.".
/// BETFNC5995ServiceWhseMgtEH.Codeunit
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232571 "BET FN C5995ServicesWhseMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Service Warehouse Mgt.", OnFromServiceLine2ShptLineOnBeforeCreateShptLine, '', false, false)]
    local procedure OnFromServiceLine2ShptLineOnBeforeCreateShptLine(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; ServiceHeader: Record "Service Header"; ServiceLine: Record "Service Line")
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseShptLnFuncs.FillFNFieldsInServiceLine2ShptLine(WarehouseShipmentLine, ServiceLine);
    end;
} 