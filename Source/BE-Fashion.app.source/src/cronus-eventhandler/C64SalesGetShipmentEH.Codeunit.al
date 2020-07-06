codeunit 5407738 "C_64_Sales-GetShipment_EH"
{
    // beterna SKe 09.04.2019 - erstellt (#11601).


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnRunAfterFilterSalesShpLine', '', false, false)]
    local procedure OnRunAfterFilterSalesShpLine(var SalesShptLine: Record "Sales Shipment Line"; SalesHeader: Record "Sales Header")
    var
        SalesGetShipmentFunctions_LC: Codeunit "Sales-Get Shipment Functions";
    begin
        // beterna SKe 09.04.2019
        // SETCURRENTKEY auf zu holenden Lieferzeilen setzen (Performance)
        SalesGetShipmentFunctions_LC.SetSalesShpLineFilters_FN(SalesShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnBeforeTransferLineToSalesDoc', '', false, false)]
    local procedure OnBeforeTransferLineToSalesDoc(SalesShipmentHeader: Record "Sales Shipment Header"; SalesShipmentLine: Record "Sales Shipment Line"; var SalesHeader: Record "Sales Header"; var TransferLine: Boolean)
    var
        SalesGetShipmentFunctions_LC: Codeunit "Sales-Get Shipment Functions";
    begin
        // beterna SKe 10.04.2019
        // FN-Funktion vor Übernahme der Verkaufslieferzeilen in die Verkaufsrechnung.
        SalesGetShipmentFunctions_LC.ProcessOnBeforeTransferLineToSalesDoc(SalesShipmentHeader, SalesShipmentLine, SalesHeader, TransferLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Get Shipment", 'OnAfterInsertLines', '', false, false)]
    local procedure OnAfterInsertLines(var SalesHeader: Record "Sales Header")
    var
        WhseFreightCostMgt_LC: Codeunit "Whse. Freight Cost Mgt.";
    begin
        // beterna SKe 11.04.2019
        // Frachtkostenberechnung bei Übernahme der Verkaufslieferzeilen in eine Verkaufsrechnung
        WhseFreightCostMgt_LC.ProcessFreightCosts(SalesHeader);
    end;
}

