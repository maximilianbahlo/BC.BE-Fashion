namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Batch;

codeunit 5241091 "WAIR Batch Export Sales"
{
    Access = Public;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r;

    trigger OnRun()
    var
        WAIRSetup: Record "Fashion-WAIR Setup";
        WairBatchHandler: Codeunit "Batch Api Handler WRG";
        ExportMgt: Codeunit "Export Mgt.";
        ExportHistoricData: Interface "IExport Historic Data Handler";
        SplitTransmission: Boolean;
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
    begin
        WAIRSetup.SetLoadFields("Send Sales Retail (ILE)", "Send Sales Retail (SLSRPT)", "Chunk Size Sales");
        if not WAIRSetup.Get() then
            Error(SetupMissingErr);
        SplitTransmission := WAIRSetup."Chunk Size Sales" > 0;
        ExportMgt.ExportHistoricDataFactory(ExportHistoricData);

        WairBatchHandler.BatchStart();
        if WAIRSetup."Send Sales Retail (ILE)" then
            ExportHistoricData.ExportSalesILE(SplitTransmission);

        if WAIRSetup."Send Sales Retail (SLSRPT)" then
            ExportHistoricData.ExportSalesSLSRPT(SplitTransmission);
        WairBatchHandler.BatchStop();
    end;
}