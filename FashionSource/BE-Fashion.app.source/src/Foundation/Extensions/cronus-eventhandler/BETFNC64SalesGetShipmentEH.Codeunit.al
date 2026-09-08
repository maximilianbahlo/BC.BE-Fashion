/// <summary>
/// Codeunit contains event subscribers for codeunit 64 "Sales-Get Shipment".
/// Modules: [cronus-object-functions] [freight-costs]
/// </summary>
codeunit 5407738 "BET FN C64SalesGetShipmentEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnRunAfterFilterSalesShpLine, '', false, false)]
    local procedure SalesGetShipment_OnRunAfterFilterSalesShpLine(var SalesShptLine: Record "Sales Shipment Line")
    var
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
    begin
        // [cronus-object-functions] Set SetCurrentKey() on shipment lines to be fetched (performance).
        SalesGetShipmentFunctions_LC.SetSalesShpLineFilters_FN(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnBeforeTransferLineToSalesDoc, '', false, false)]
    local procedure SalesGetShipment_OnBeforeTransferLineToSalesDoc(SalesShipmentHeader: Record "Sales Shipment Header"; SalesShipmentLine: Record "Sales Shipment Line"; var SalesHeader: Record "Sales Header"; var TransferLine: Boolean)
    var
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
    begin
        // [cronus-object-functions] FN function before transferring the sales shipment lines to the sales invoice.
        // Transfer of the FN fields from sales shipment header to sales header.
        SalesGetShipmentFunctions_LC.ProcessOnBeforeTransferLineToSalesDoc(SalesShipmentHeader, SalesShipmentLine, SalesHeader, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", OnAfterInsertLines, '', false, false)]
    local procedure SalesGetShipment_OnAfterInsertLines(var SalesHeader: Record "Sales Header")
    var
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // [freight-costs] Freight cost calculation when transferring the sales shipment lines to a sales invoice.
        WhseFreightCostMgt_LC.ProcessFreightCosts(SalesHeader);
    end;
}

