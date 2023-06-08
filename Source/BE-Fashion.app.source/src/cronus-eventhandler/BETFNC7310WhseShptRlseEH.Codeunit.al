/// <summary>
/// Codeunit contains event subscribers for codeunit 7310 "Whse.-Shipment Release".
/// Modules: [cronus-object-functions] [customer-block] [prepayment] [edi] [pmde]
/// </summary>
codeunit 5407806 "BET FN C7310WhseShptRlseEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", "OnBeforeRelease", '', false, false)]
    local procedure OnBeforeRelease_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        CustomerBlockReasonMgt_LC: Codeunit "BET FN Customer Block Rsn Mgt";
        WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
        PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
    begin
        // [customer-block] Prüfung ob Debitor für Lieferung gesperrt ist.
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforeReleaseWhseShpt(WarehouseShipmentHeader);

        // [cronus-object-functions] Prüfung Kreditlimit.
        WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(WarehouseShipmentHeader);

        // [cronus-object-functions] Prüfung Sperre durch Kreditlimit.
        WhseShipmentReleFunctions_LC.CheckIsBlocked(WarehouseShipmentHeader);

        // [prepayment] Prüfung Vorauskasse notwendig.
        PrepaymentFNMgt_LC.CheckPrepaymentNecessary(WarehouseShipmentHeader);
        OnAfterOnBeforeRelease(WarehouseShipmentHeader);


    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", "OnAfterRelease", '', false, false)]
    local procedure OnAfterRelease_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
    begin
        // [cronus-object-functions] FN Felder auf Zeilen bei Release füllen.
        WhseShipmentReleFunctions_LC.FillFNFieldsOnRelease(WarehouseShipmentHeader, WarehouseShipmentLine);

        // [edi] OUT ORDRSP Erstellung.
        EDIExportMgt_LC.SendWhseShipHeaderAsEDI(WarehouseShipmentHeader);

        // [pmde] Multi Order ermitteln.
        WhseShipmentReleFunctions_LC.CheckAndCalculatePickingTypInWhseShipment(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", "OnBeforeReopen", '', false, false)]
    local procedure OnBeforeReopen_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
    begin
        // [cronus-object-functions] Prüfung Kreditlimit.
        WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", "OnAfterReopen", '', false, false)]
    local procedure OnAfterReopen_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShipmentReleFunctions_LC: Codeunit "BET FN Whse Shpt Rlse Funcs";
    begin
        // [cronus-object-functions] Fill FN fields.
        WhseShipmentReleFunctions_LC.FillFNFieldsOnReopen(WarehouseShipmentHeader);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnAfterOnBeforeRelease(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;
}

