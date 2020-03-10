codeunit 5232615 R_5753_GetSourceDocumentsEH
{
    // beterna CLI 25.10.2019 - erstellt.

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnSalesLineOnAfterGetRecordOnAfterCreateRcptHeader_FN', '', false, false)]
    local procedure OnSalesLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
    begin
        // beterna CLI 25.10.19
        GetSourceDocumentsFunctions_LC.OnSalesLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnSalesLineOnAfterGetRecordOnAfterCreateShptHeader_FN', '', false, false)]
    local procedure OnSalesLineOnAfterGetRecordOnAfterCreateShptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean)
    var
        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
    begin
        // beterna CLI 25.10.19
        GetSourceDocumentsFunctions_LC.OnSalesLineOnAfterGetRecordOnAfterCreateShptHeader_FN(WarehouseRequest, WarehouseShipmentHeader, WhseHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnAfterProcessDocumentLine', '', false, false)]
    local procedure OnAfterProcessDocumentLine_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LineCreated: Boolean; RequestType: Option)
    var
        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
    begin
        // beterna CLI 25.10.19
        GetSourceDocumentsFunctions_LC.OnAfterProcessDocumentLine_FN(WarehouseShipmentHeader, RequestType);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader_FN', '', false, false)]
    local procedure OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
    begin
        // beterna CLI 25.10.19
        GetSourceDocumentsFunctions_LC.OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnTransferLineOnAfterGetRecordOnAfterCreateRcptHeader_FN', '', false, false)]
    local procedure OnTransferLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        GetSourceDocumentsFunctions_LC: Codeunit "Get Source Documents Functions";
    begin
        // beterna CLI 25.10.19
        GetSourceDocumentsFunctions_LC.OnTransferLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(WarehouseRequest, WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnBeforeWhseShptHeaderInsert', '', false, false)]
    local procedure OnBeforeWhseShptHeaderInsert_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line")
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna SKe 05.02.2020
        // var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line"
        WhseShpmtHeaderFunctions_LC.FillFNFieldsInWhseShptHeader(WarehouseShipmentHeader, WarehouseRequest, SalesLine, TransferLine);
    end;

}
