namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Sales.Document;
codeunit 92067 WhseShipmentScenario
{
    Access = Public;
    EventSubscriberInstance = Manual;

    var
        WarehouseHelperLib: Codeunit WarehouseHelper;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    begin
        WarehouseHelperLib.ShipWarehouseDocument(DocumentNo, LineNo_P, CreateInvoice_P);
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocumentCronus(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    begin
        WarehouseHelperLib.ShipWarehouseDocumentCronus(DocumentNo, LineNo_P, CreateInvoice_P);
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit based on the source document no.
    /// </summary>
    procedure ShipWarehouseDocumentCronusWithoutRelease(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    begin
        WarehouseHelperLib.ShipWarehouseDocumentCronusWithoutRelease(DocumentNo, LineNo_P, CreateInvoice_P);
    end;

    procedure PostWarehouseShipment(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    begin
        WarehouseHelperLib.PostWarehouseShipment(DocumentNo, CreateInvoice_P);
    end;

    procedure CreateWhseShipmentFromSO(SalesHeader: Record "Sales Header")
    var
        BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        BETFNPickingProposalMgt.CreatePickingPropFromSalesOrder(SalesHeader, false, false, false);
    end;

    procedure CreateInventory(SalesHeader: Record "Sales Header")
    begin
        WarehouseHelperLib.CreateInventoryForSalesHeader(SalesHeader);
    end;
}
