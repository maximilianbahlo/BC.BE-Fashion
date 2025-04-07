/// <summary>
/// Codeunit contains event subscribers for codeunit 5992 "Purchases Warehouse Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079378 "BET FN C5992PurchasesWhseMgtEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", OnFromPurchLine2ShptLineOnAfterInitNewLine, '', false, false)]
    local procedure OnFromPurchLine2ShptLineOnAfterInitNewLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PurchaseLine: Record "Purchase Line")
    var
        BETFNWarehouseShptLnFuncs: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseShptLnFuncs.FillFNFieldsInPurchLine2ShptLine(WarehouseShipmentLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", OnPurchLine2ReceiptLineOnAfterInitNewLine, '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterInitNewLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; WarehouseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNWarehouseRcptLnFuncs: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseRcptLnFuncs.FillFNFieldsInPurchLine2Receipt(WarehouseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine, '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; PurchaseLine: Record "Purchase Line")
    var
        BETFNWarehouseRcptLnFuncs: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        BETFNWarehouseRcptLnFuncs.FillFNFieldsInPurchLine2ReceiptLine(WarehouseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purchases Warehouse Mgt.", OnBeforePurchLine2ReceiptLine, '', false, false)]
    local procedure OnBeforePurchLine2ReceiptLine(WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean; var Result: Boolean)
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        // [edi] Skip warehouse line creation in report 5753 if called from in desadv processing.
        BETFNINDESADVMgt.SetSkipWhseRecLineCreation(IsHandled);
    end;
}