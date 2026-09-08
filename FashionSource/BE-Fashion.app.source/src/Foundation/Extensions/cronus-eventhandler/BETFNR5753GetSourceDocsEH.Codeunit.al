/// <summary>
/// Codeunit contains event subscribers for report 5753 "Get Source Documents".
/// Modules: [cronus-object-functions] [advice]
/// </summary>
codeunit 5232615 "BET FN R5753GetSourceDocsEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnBeforeCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnBeforeCreateRcptHeader(var SuppressCommit: Boolean)
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        BETFNSalesPostingFunctions.SuppressCommit(SuppressCommit);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnSalesLineOnAfterGetRecordOnBeforeCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnSalesLineOnAfterGetRecordOnBeforeCreateRcptHeader(var WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from sales line.
        BETFNGetSourceDocsMgt.FillFNFieldsForSalesLineOnRcptHeader_FN2(WarehouseRequest, WarehouseReceiptHeader, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnSalesLineOnAfterCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnSalesLineOnAfterCreateRcptHeader(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; WarehouseRequest: Record "Warehouse Request")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from sales line.
        BETFNGetSourceDocsMgt.FillFNFieldsForSalesLineOnRcptHeader_FN2(WarehouseRequest, WhseReceiptHeader, WhseHeaderCreated, true);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnSalesLineOnAfterGetRecordOnBeforeCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnSalesLineOnAfterGetRecordOnBeforeCreateShptHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean; var WarehouseRequest: Record "Warehouse Request")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForSalesLineOnShptHeader_FN(WarehouseRequest, WarehouseShipmentHeader, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnSalesLineOnAfterCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnSalesLineOnAfterCreateShptHeader(var WhseShptHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean; SalesHeader: Record "Sales Header"; WarehouseRequest: Record "Warehouse Request")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForSalesLineOnShptHeader_FN(WarehouseRequest, WhseShptHeader, WhseHeaderCreated, true);

        // [cronus-object-functions] Fill FN fields from whse request.
        BETFNGetSourceDocsMgt.FillFNFieldsFromWhseRequest(WarehouseRequest, WhseShptHeader);

        // [value-added-services]
        BETFNValueAddedServMgt.VASSalesHeader2WhseShptHeader(SalesHeader, WhseShptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnPurchaseLineOnAfterGetRecordOnBeforeCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnPurchaseLineOnAfterGetRecordOnBeforeCreateRcptHeader(PurchaseLine: Record "Purchase Line"; var WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from purchase line.
        BETFNGetSourceDocsMgt.FillFNFieldsForPurchaseLineOnRcptHeader_FN2(PurchaseLine, WarehouseRequest, WarehouseReceiptHeader, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnPurchaseLineOnAfterCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnPurchaseLineOnAfterCreateRcptHeader(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; PurchaseLine: Record "Purchase Line"; WarehouseRequest: Record "Warehouse Request")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from purchase line.
        BETFNGetSourceDocsMgt.FillFNFieldsForPurchaseLineOnRcptHeader_FN2(PurchaseLine, WarehouseRequest, WhseReceiptHeader, WhseHeaderCreated, true);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnTransferLineOnAfterGetRecordOnBeforeCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnTransferLineOnAfterGetRecordOnBeforeCreateRcptHeader(var WarehouseRequest: Record "Warehouse Request"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from transfer line.
        BETFNGetSourceDocsMgt.FillFNFieldsForTransferLineOnRcptHeader_FN2(WarehouseRequest, WarehouseReceiptHeader, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnTransferLineOnAfterCreateRcptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnTransferLineOnAfterCreateRcptHeader(var WhseReceiptHeader: Record "Warehouse Receipt Header"; WhseHeaderCreated: Boolean; WarehouseRequest: Record "Warehouse Request")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Fill FN fields on warehouse receipt header with values from transfer line.
        BETFNGetSourceDocsMgt.FillFNFieldsForTransferLineOnRcptHeader_FN2(WarehouseRequest, WhseReceiptHeader, WhseHeaderCreated, true);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnBeforeWhseShptHeaderInsert, '', false, false)]
    local procedure GetSourceDocuments_OnBeforeWhseShptHeaderInsert(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line")
    var
        BETFNWhseShptHdrFuncs: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // [cronus-object-functions] Fill FN fields in Warehouse Shipment Header.
        BETFNWhseShptHdrFuncs.FillFNFieldsInWhseShptHeader(WarehouseShipmentHeader, WarehouseRequest, SalesLine, TransferLine);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnAfterProcessDocumentLine, '', false, false)]
    local procedure GetSourceDocuments_OnAfterProcessDocumentLine(var WarehouseRequest: Record "Warehouse Request"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        // [cronus-object-functions] Sort warehouse document.
        BETFNGetSourceDocsMgt.SortWhseDoc(WarehouseShipmentHeader, WarehouseRequest);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnBeforeWhseReceiptHeaderInsert, '', false, false)]
    local procedure GetSourceDocuments_OnBeforeWhseReceiptHeaderInsert(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        BETFNAdviceMgt: Codeunit "BET FN Advice Mgt";
    begin
        // [advice]
        BETFNAdviceMgt.SetCreateAdviceFlag(WarehouseReceiptHeader);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnPurchaseLineOnAfterGetRecordOnBeforeCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnPurchaseLineOnAfterGetRecordOnBeforeCreateShptHeader(PurchaseLine: Record "Purchase Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForPurchLineOnShipmentHeader(WarehouseShipmentHeader, PurchaseLine, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnPurchaseLineOnAfterCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnPurchaseLineOnAfterCreateShptHeader(PurchaseLine: Record "Purchase Line"; var WhseShptHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForPurchLineOnShipmentHeader(WhseShptHeader, PurchaseLine, WhseHeaderCreated, true);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnTransferLineOnAfterGetRecordOnBeforeCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnTransferLineOnAfterGetRecordOnBeforeCreateShptHeader(TransferLine: Record "Transfer Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WhseHeaderCreated: Boolean; var OneHeaderCreated: Boolean)
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForTransferLineOnShipmentHeader(WarehouseShipmentHeader, TransferLine, WhseHeaderCreated, OneHeaderCreated);
    end;

    [EventSubscriber(ObjectType::Report, Report::"Get Source Documents", OnTransferLineOnAfterCreateShptHeader, '', false, false)]
    local procedure GetSourceDocuments_OnTransferLineOnAfterCreateShptHeader(var WhseShptHeader: Record "Warehouse Shipment Header"; WhseHeaderCreated: Boolean; TransferLine: Record "Transfer Line")
    var
        BETFNGetSourceDocsMgt: Codeunit "BET FN Get Source Docs Mgt";
    begin
        BETFNGetSourceDocsMgt.FillFNFieldsForTransferLineOnShipmentHeader(WhseShptHeader, TransferLine, WhseHeaderCreated, true);
    end;

}
