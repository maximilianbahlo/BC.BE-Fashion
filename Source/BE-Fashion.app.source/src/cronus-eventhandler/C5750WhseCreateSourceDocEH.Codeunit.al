codeunit 5407901 C_5750_WhseCreateSourceDoc_EH
{
    // beterna CLI 24.07.19 Objekt angelegt, Code-Isolierung: FN-Code aus COD5750 ausgelagert
    // beterna CLI 25.07.19 Code-Isolierung


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnAfterInitNewWhseShptLine', '', false, false)]
    local procedure OnAfterInitNewWhseShptLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line")
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseShptLineFunctions_LC.OnAfterInitNewWhseShptLine_FN(WhseShptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnBeforeCreateShptLineFromSalesLine', '', false, false)]
    local procedure OnBeforeCreateShptLineFromSalesLine_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseShptLineFunctions_LC.OnBeforeCreateShptLineFromSalesLine_FN(WarehouseShipmentLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnSalesLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnSalesLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; SalesLine: Record "Sales Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseRcptLineFunctions_LC.OnSalesLine2ReceiptLineOnAfterInitNewLine_FN(WhseReceiptLine, SalesLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnFromPurchLine2ShptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnFromPurchLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; PurchLine: Record "Purchase Line")
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseShptLineFunctions_LC.OnFromPurchLine2ShptLineOnAfterInitNewLine_FN(WhseShptLine, PurchLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnPurchLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; PurchaseLine: Record "Purchase Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseRcptLineFunctions_LC.OnPurchLine2ReceiptLineOnAfterInitNewLine_FN(WhseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine', '', false, false)]
    local procedure OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine_FN(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; PurchaseLine: Record "Purchase Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        // beterna CLI 24.07.19
        WhseRcptLineFunctions_LC.OnPurchLine2ReceiptLineOnAfterSetQtysOnRcptLine_FN(WarehouseReceiptLine, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnFromTransLine2ShptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnFromTransLine2ShptLineOnAfterInitNewLine_FN(var WhseShptLine: Record "Warehouse Shipment Line"; WhseShptHeader: Record "Warehouse Shipment Header"; TransferLine: Record "Transfer Line")
    var
        WhseShptLineFunctions_LC: Codeunit "Whse. Shpt. Line Functions";
    begin
        // beterna CLI 25.07.19
        WhseShptLineFunctions_LC.OnFromTransLine2ShptLineOnAfterInitNewLine_FN(WhseShptLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Create Source Document", 'OnTransLine2ReceiptLineOnAfterInitNewLine', '', false, false)]
    local procedure OnTransLine2ReceiptLineOnAfterInitNewLine_FN(var WhseReceiptLine: Record "Warehouse Receipt Line"; WhseReceiptHeader: Record "Warehouse Receipt Header"; TransferLine: Record "Transfer Line")
    var
        WhseRcptLineFunctions_LC: Codeunit "Whse. Rcpt. Line Functions";
    begin
        // beterna CLI 25.07.19
        WhseRcptLineFunctions_LC.OnTransLine2ReceiptLineOnAfterInitNewLine_FN(WhseReceiptLine, TransferLine);
    end;
}

