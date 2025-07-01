codeunit 5079498 "BET FN Shpg Stat Function"
{
    Access = Public;

    internal procedure CheckShippingStationFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            Error('Shipping Station feature is not enabled.');
    end;

    /// <summary>
    /// Updates assigned Printers in PrinterSelection Table for the logged in User
    /// </summary>
    internal procedure UpdatePrinterSelection(ShippingStationCode: Code[10])
    var
        PrinterSelectionTable: Record "Printer Selection";
        ShippingStationsRelatedReports: Record "BET FN Shpg Stations Rel Rpt";
    begin
        //delete printer selection for IDs that will be assigned through shipping station
        ShippingStationsRelatedReports.Reset();
        ShippingStationsRelatedReports.SetRange("Shipping Station Code", ShippingStationCode);
        if ShippingStationsRelatedReports.FindSet() then
            repeat
                PrinterSelectionTable.Reset();
                PrinterSelectionTable.SetRange("User ID", UserId);
                PrinterSelectionTable.SetRange("Report ID", ShippingStationsRelatedReports."Report ID");
                if not PrinterSelectionTable.IsEmpty() then
                    PrinterSelectionTable.DeleteAll();
            until ShippingStationsRelatedReports.Next() = 0;
        //assign new Printers for the User
        if ShippingStationsRelatedReports.FindSet() then
            repeat
                PrinterSelectionTable.Init();
                PrinterSelectionTable."User ID" := CopyStr(UserId, 1, MaxStrLen(PrinterSelectionTable."User ID"));
                PrinterSelectionTable."Report ID" := ShippingStationsRelatedReports."Report ID";
                PrinterSelectionTable."Printer Name" := ShippingStationsRelatedReports."Printer Name";
                OnBeforeInsertPrinterSelection(PrinterSelectionTable, ShippingStationCode, ShippingStationsRelatedReports);
                PrinterSelectionTable.Insert();
            until ShippingStationsRelatedReports.Next() = 0;
#pragma warning disable AL0432
        OnAfterInsertPrinterSelection(PrinterSelectionTable);
#pragma warning restore AL0432
    end;

    [Obsolete('#38744. Pending removal - Wrong placed event. Will be removed at version 29.2', '26.2')]
    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertPrinterSelection(var PrinterSelectionTable: Record "Printer Selection")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPrinterSelection(var PrinterSelectionTable: Record "Printer Selection"; var ShippingStationCode: Code[10]; var ShippingStationsRelatedReports: Record "BET FN Shpg Stations Rel Rpt")
    begin
    end;
}
