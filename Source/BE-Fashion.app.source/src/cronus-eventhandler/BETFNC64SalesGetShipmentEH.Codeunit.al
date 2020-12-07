/// <summary>
/// Codeunit contains event subscribers for codeunit 64 "Sales-Get Shipment".
/// Modules: [cronus-object-functions] [freight-costs]
/// </summary>
codeunit 5407738 "BET FN C64SalesGetShipmentEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnRunAfterFilterSalesShpLine', '', false, false)]
    local procedure OnRunAfterFilterSalesShpLine(var SalesShptLine: Record "Sales Shipment Line"; SalesHeader: Record "Sales Header")
    var
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
    begin
        // [cronus-object-functions] SETCURRENTKEY auf zu holenden Lieferzeilen setzen (Performance).
        SalesGetShipmentFunctions_LC.SetSalesShpLineFilters_FN(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnBeforeTransferLineToSalesDoc', '', false, false)]
    local procedure OnBeforeTransferLineToSalesDoc(SalesShipmentHeader: Record "Sales Shipment Header"; SalesShipmentLine: Record "Sales Shipment Line"; var SalesHeader: Record "Sales Header"; var TransferLine: Boolean)
    var
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
    begin
        // [cronus-object-functions] FN-Funktion vor Übernahme der Verkaufslieferzeilen in die Verkaufsrechnung.
        // Übernahme der FN Felder von Verkaufslieferkopf auf Verkaufskopf.
        SalesGetShipmentFunctions_LC.ProcessOnBeforeTransferLineToSalesDoc(SalesShipmentHeader, SalesShipmentLine, SalesHeader, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnAfterInsertLines', '', false, false)]
    local procedure OnAfterInsertLines(var SalesHeader: Record "Sales Header")
    var
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // [freight-costs] Frachtkostenberechnung bei Übernahme der Verkaufslieferzeilen in eine Verkaufsrechnung.
        WhseFreightCostMgt_LC.ProcessFreightCosts(SalesHeader);
    end;
}

