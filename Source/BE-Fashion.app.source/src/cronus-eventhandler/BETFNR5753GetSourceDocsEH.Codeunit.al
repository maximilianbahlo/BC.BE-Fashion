/// <summary>
/// Codeunit contains event subscribers for report 5753 "Get Source Documents".
/// Modules: [cronus-object-functions] [advice]
/// </summary>
codeunit 5232615 "BET FN R5753GetSourceDocsEH"
{
    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnSalesLineOnAfterCreateRcptHeader', '', false, false)]
    local procedure OnSalesLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; SalesHeader: Record "Sales Header"; WarehouseRequest: Record "Warehouse Request")
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from sales line.
        GetSourceDocumentsMgt_LC.FillFNFieldsForSalesLineOnRcptHeader_FN(WarehouseRequest, WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnSalesLineOnAfterCreateShptHeader', '', false, false)]
    local procedure OnSalesLineOnAfterGetRecordOnAfterCreateShptHeader_FN(var WhseShptHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean; SalesHeader: Record "Sales Header"; WarehouseRequest: Record "Warehouse Request")
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [cronus-object-functions] Fill FN fields from whse request.
        GetSourceDocumentsMgt_LC.FillFNFieldsFromWhseRequest(WarehouseRequest, WhseShptHeader);

        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASSalesHeader2WhseShptHeader(SalesHeader, WhseShptHeader); // beterna FD 02.11.2021
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnPurchaseLineOnAfterCreateRcptHeader', '', false, false)]
    local procedure OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; PurchaseHeader: Record "Purchase Header"; WarehouseRequest: Record "Warehouse Request")
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from purchase line.
        GetSourceDocumentsMgt_LC.FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest, WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnTransferLineOnAfterCreateRcptHeader', '', false, false)]
    local procedure OnTransferLineOnAfterGetRecordOnAfterCreateRcptHeader_FN(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; TransferHeader: Record "Transfer Header"; WarehouseRequest: Record "Warehouse Request")
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from transfer line.
        GetSourceDocumentsMgt_LC.FillFNFieldsForTransferLineOnRcptHeader_FN(WarehouseRequest, WhseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnBeforeWhseShptHeaderInsert', '', false, false)]
    local procedure OnBeforeWhseShptHeaderInsert_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line")
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in Warehouse Shipment Header.
        WhseShpmtHeaderFunctions_LC.FillFNFieldsInWhseShptHeader(WarehouseShipmentHeader, WarehouseRequest, SalesLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnAfterProcessDocumentLine', '', false, false)]
    local procedure OnAfterProcessDocumentLine_FN(WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LineCreated: Boolean)
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Sort warehouse document.
        GetSourceDocumentsMgt_LC.SortWhseDoc(WarehouseShipmentHeader, WarehouseRequest);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnBeforeWhseReceiptHeaderInsert', '', false, false)]
    local procedure OnBeforeWhseReceiptHeaderInsert_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WarehouseRequest: Record "Warehouse Request")
    var
        AdviceMgt: Codeunit "BET FN Advice Mgt";
    begin
        // [advice]
        AdviceMgt.SetCreateAdviceFlag(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader', '', false, false)]
    local procedure OnPurchaseLineOnAfterGetRecordOnAfterCreateRcptHeader(var PurchaseLine: Record "Purchase Line"; var WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var OneHeaderCreated: Boolean; var WhseHeaderCreated: Boolean; var LineCreated: Boolean; var ErrorOccured: Boolean)
    var
        GetSourceDocumentsMgt_LC: Codeunit "BET FN Get Source Docs Mgt";
    begin
        GetSourceDocumentsMgt_LC.FillFNFieldsForPurchaseLineOnRcptHeader_FN(WarehouseRequest, WarehouseReceiptHeader, OneHeaderCreated, LineCreated, PurchaseLine);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", 'OnPurchaseLineOnAfterCreateShptHeader', '', false, false)]
    local procedure OnPurchaseLineOnAfterCreateShptHeader_RO(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var WhseShptHeader: Record "Warehouse Shipment Header"; WarehouseRequest: Record "Warehouse Request"; WhseHeaderCreated: Boolean)
    var
        GetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        GetSourceDocsMgt.FillFNFieldsPurchHeaderOnShipmentHeader(WhseShptHeader, PurchaseHeader);
    end;
}
