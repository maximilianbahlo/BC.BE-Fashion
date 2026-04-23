codeunit 5079498 "BET FN Shpg Stat Function"
{
    Access = Public;
    Permissions = tabledata "BET FN Shipping Station" = rm,
                      tabledata "BET FN Shpg Stations Rel Rpt" = r,
                      tabledata "Printer Selection" = rid;

    ///<summary>
    /// Checks if Shipping Station feature is enabled.
    ///</summary>
    internal procedure CheckShippingStationFeature()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if not BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            Error('Shipping Station feature is not enabled.');
    end;

    /// <summary>
    /// Checks if Shipping Station Feature is enabled and sets "Shipping Station" field visibility
    /// </summary>
    internal procedure SetShippingStationVisibility(): Boolean
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
    begin
        if BETFNFeatureKeyMgt.IsShippingStationEnabled() then
            exit(true)
        else
            exit(false);
    end;

    /// <summary>
    /// Checks if User is already assigned to a shipping station different from the scanned one
    /// </summary>
    internal procedure CheckShippingStation(Input: Text): Boolean
    var
        ShippingStation: Record "BET FN Shipping Station";
    begin
        ShippingStation.Reset();
        ShippingStation.SetRange("User ID", UserId());
        if ShippingStation.FindFirst() then
            if LowerCase(ShippingStation.Code) <> LowerCase(Input) then
                exit(false)
            else
                exit(true);
        exit(true);
    end;

    /// <summary>
    /// Gets the Shipping Station Code for the logged in User
    ///</summary>
    internal procedure GetShippingStationCode(): Code[10]
    var
        ShippingStation: Record "BET FN Shipping Station";
    begin
        ShippingStation.Reset();
        ShippingStation.SetRange("User ID", UserId());
        if ShippingStation.FindFirst() then
            exit(ShippingStation.Code);
    end;

    /// <summary>
    /// Updates the Shipping Station Field
    /// returns Shipping Station Code
    /// </summary>
    internal procedure UpdateShippingStationValue(ShippingStation: Record "BET FN Shipping Station"): Code[10]
    var
        ShippingStationCode: Code[10];
    begin
        ShippingStationCode := ShippingStation.Code;
        ShippingStation."User ID" := CopyStr(UserId(), 1, MaxStrLen(ShippingStation."User ID"));
        ShippingStation."Login Date" := WorkDate();
        ShippingStation.Modify();
        exit(ShippingStationCode);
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
                PrinterSelectionTable.SetRange("User ID", UserId());
                PrinterSelectionTable.SetRange("Report ID", ShippingStationsRelatedReports."Report ID");
                if not PrinterSelectionTable.IsEmpty() then
                    PrinterSelectionTable.DeleteAll();
            until ShippingStationsRelatedReports.Next() = 0;
        //assign new Printers for the User
        if ShippingStationsRelatedReports.FindSet() then
            repeat
                PrinterSelectionTable.Init();
                PrinterSelectionTable."User ID" := CopyStr(UserId(), 1, MaxStrLen(PrinterSelectionTable."User ID"));
                PrinterSelectionTable."Report ID" := ShippingStationsRelatedReports."Report ID";
                PrinterSelectionTable."Printer Name" := ShippingStationsRelatedReports.Printer;
                OnBeforeInsertPrinterSelection(PrinterSelectionTable, ShippingStationCode, ShippingStationsRelatedReports);
                PrinterSelectionTable.Insert();
            until ShippingStationsRelatedReports.Next() = 0;
#pragma warning disable AL0432
        OnAfterInsertPrinterSelection(PrinterSelectionTable);
#pragma warning restore AL0432
    end;

    ///<summary>
    /// Resets the User ID and Login Date in the Shipping Station record (e.g. after Scanpage was closed).
    ///</summary>
    internal procedure ClosePageFunction()
    var
        ShippingStation: Record "BET FN Shipping Station";
    begin
        ShippingStation.Reset();
        ShippingStation.SetRange("User ID", UserId());
        if ShippingStation.FindFirst() then begin
            ShippingStation."User ID" := '';
            ShippingStation."Login Date" := 0D;
            ShippingStation.Modify();
        end;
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
