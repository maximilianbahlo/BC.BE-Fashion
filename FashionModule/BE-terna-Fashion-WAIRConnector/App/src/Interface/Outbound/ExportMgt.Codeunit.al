namespace BeTerna.Fashion.WAIRConnector;
/// <summary>
/// Manages the export of various types of data to the WAIR integration.
/// </summary>
codeunit 5241086 "Export Mgt."
{
    Access = Internal;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r;

    /// <summary>
    /// Creates an instance of the master data export handler based on the current setup.
    /// </summary>
    /// <param name="ExportMasterData">The instance of the master data export handler to be created.</param>
    internal procedure ExportMasterDataFactory(var ExportMasterData: Interface "IExport Master Data Handler")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Master Export Implementation");
        GetWAIRSetup(FashionWAIRSetup);
        ExportMasterData := FashionWAIRSetup."Master Export Implementation";
    end;

    /// <summary>
    /// Creates an instance of the historic data export handler based on the current setup.
    /// </summary>
    /// <param name="ExportHistoricData">The instance of the historic data export handler to be created.</param>
    internal procedure ExportHistoricDataFactory(var ExportHistoricData: Interface "IExport Historic Data Handler")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Historic Export Implementation");
        GetWAIRSetup(FashionWAIRSetup);
        ExportHistoricData := FashionWAIRSetup."Historic Export Implementation";
    end;

    /// <summary>
    /// Creates an instance of the operational data export handler based on the current setup.
    /// </summary>
    /// <param name="ExportOperationalData">The instance of the operational data export handler to be created.</param>
    internal procedure ExportOperationalDataFactory(var ExportOperationalData: Interface "IExport Operational Data Handler")
    var
        FashionWAIRSetup: Record "Fashion-WAIR Setup";
    begin
        FashionWAIRSetup.SetLoadFields("Op. Export Implementation");
        GetWAIRSetup(FashionWAIRSetup);
        ExportOperationalData := FashionWAIRSetup."Op. Export Implementation";
    end;

    local procedure GetWAIRSetup(var FashionWAIRSetup: Record "Fashion-WAIR Setup")
    var
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
    begin
        if not FashionWAIRSetup.Get() then
            Error(SetupMissingErr);
    end;
}