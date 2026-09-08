/// <summary>
/// Codeunit contains event subscribers for codeunit 5993 "BET FN Transfer Warehouse Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079379 "BET FN C5993TransferWhseMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Warehouse Mgt.", OnFromTransLine2ShptLineOnAfterInitNewLine, '', false, false)]
    local procedure TransferWarehouseMgt_OnFromTransLine2ShptLineOnAfterInitNewLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; TransferLine: Record "Transfer Line")
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseShptLnFuncs.FillFNFieldsInTransLine2ShptLine(WarehouseShipmentLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Warehouse Mgt.", OnTransLine2ReceiptLineOnAfterInitNewLine, '', false, false)]
    local procedure TransferWarehouseMgt_OnTransLine2ReceiptLineOnAfterInitNewLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; TransferLine: Record "Transfer Line")
    var
        BETFNWarehouseRcptLnFuncs: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseRcptLnFuncs.FillFNFieldsInTransLine2Receipt(WarehouseReceiptLine, TransferLine);
    end;
}