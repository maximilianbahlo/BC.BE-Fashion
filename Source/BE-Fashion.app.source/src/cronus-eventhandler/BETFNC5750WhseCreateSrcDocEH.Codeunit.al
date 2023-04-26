/// <summary>
/// Codeunit contains event subscribers for codeunit 5750 "Whse.-Create Source Document".
/// Modules: [cronus-object-functions] [value-added-services]
/// </summary>
codeunit 5407901 "BET FN C5750WhseCreateSrcDocEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnAfterInitNewWhseShptLine', '', false, false)]
    local procedure OnAfterInitNewWhseShptLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line")
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseShptLineFunctions_LC.FillFNFieldsFromSalesLine(WhseShptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnBeforeCreateShptLineFromSalesLine', '', false, false)]
    local procedure OnBeforeCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseShptLineFunctions_LC.FillFNFieldsFromSalesLine2(WarehouseShipmentLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnSalesLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnSalesLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; SalesLine: Record "Sales Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseRcptLineFunctions_LC.FillFNFieldsInSalesLine2ReceiptLine(WhseReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnFromPurchLine2ShptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnFromPurchLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; PurchLine: Record "Purchase Line")
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseShptLineFunctions_LC.FillFNFieldsInPurchLine2ShptLine(WhseShptLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnPurchLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseLine: Record "Purchase Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseRcptLineFunctions_LC.FillFNFieldsInPurchLine2Receipt(WhseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine', '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; PurchaseLine: Record "Purchase Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseRcptLineFunctions_LC.FillFNFieldsInPurchLine2ReceiptLine(WarehouseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnFromTransLine2ShptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnFromTransLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; TransferLine: Record "Transfer Line")
    var
        WhseShptLineFunctions_LC: Codeunit "BET FN Warehouse Shpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseShptLineFunctions_LC.FillFNFieldsInTransLine2ShptLine(WhseShptLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnTransLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnTransLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; TransferLine: Record "Transfer Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "BET FN Warehouse Rcpt Ln Funcs";
    begin
        // [cronus-object-functions] Fill FN fields from Sales Line.
        WhseRcptLineFunctions_LC.FillFNFieldsInTransLine2Receipt(WhseReceiptLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnAfterCreateShptLineFromSalesLine', '', false, false)]
    local procedure OnAfterCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASSalesLine2WhseShptLine(SalesLine, WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnBeforePurchLine2ReceiptLine', '', false, false)]
    local procedure OnBeforePurchLine2ReceiptLine(WhseReceiptHeader: Record "Warehouse Receipt Header"; var PurchLine: Record "Purchase Line"; var IsHandled: Boolean; var Result: Boolean)
    var
        BETFNINDESADVMgt: Codeunit "BET FN IN DESADV Mgt";
    begin
        // [edi] Skip warehouse line creation in report 5753 if called from in desadv processing.
        BETFNINDESADVMgt.SetSkipWhseRecLineCreation(IsHandled);
    end;
}

