/// <summary>
/// Codeunit contains event subscribers for codeunit 7310 "Whse.-Shipment Release".
/// </summary>
codeunit 5407806 C_7310_WhseShptRelease_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", 'OnBeforeRelease', '', false, false)]
    local procedure OnBeforeRelease_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        CustomerBlockReasonMgt_LC: Codeunit "Customer Block Reason Mgt.";
        WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
    begin
        // beterna SKe 11.07.2019
        // Prüfung ob Debitor für Lieferung gesperrt ist
        CustomerBlockReasonMgt_LC.CheckCustomerBlockedOnBeforeReleaseWhseShpt(WarehouseShipmentHeader);

        // Prüfung Kreditlimit
        WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(WarehouseShipmentHeader);

        // Prüfung Sperre durch Kreditlimit
        WhseShipmentReleFunctions_LC.CheckIsBlocked(WarehouseShipmentHeader);

        // Prüfung Vorauskasse notwendig
        WhseShipmentReleFunctions_LC.CheckPrepaymentNecessary(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", 'OnAfterRelease', '', false, false)]
    local procedure OnAfterRelease_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
    begin
        // beterna SKe 11.07.2019
        // FN Felder auf Zeilen bei Release füllen
        WhseShipmentReleFunctions_LC.FillFNFieldsOnRelease(WarehouseShipmentHeader, WarehouseShipmentLine);

        // OUT ORDRSP Erstellung
        WhseShipmentReleFunctions_LC.SendEdiOUTDocuments_FN(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", 'OnBeforeReopen', '', false, false)]
    local procedure OnBeforeReopen_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
    begin
        // beterna SKe 12.07.2019
        // Prüfung Kreditlimit
        WhseShipmentReleFunctions_LC.CheckCreditLimit_FN(WarehouseShipmentHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Shipment Release", 'OnAfterReopen', '', false, false)]
    local procedure OnAfterReopen_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WhseShipmentReleFunctions_LC: Codeunit "Whse.-Shipment Rele. Functions";
    begin
        // beterna SKe 12.07.2019
        WhseShipmentReleFunctions_LC.FillFNFieldsOnReopen(WarehouseShipmentHeader);
    end;
}

