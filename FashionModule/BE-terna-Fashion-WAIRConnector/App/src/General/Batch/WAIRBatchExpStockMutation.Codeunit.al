namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Batch;

codeunit 5241090 "WAIR Batch Exp. Stock Mutation"
{
    Access = Public;
    Permissions =
        tabledata "Fashion-WAIR Setup" = r;

    trigger OnRun()
    var
        WAIRSetup: Record "Fashion-WAIR Setup";
        WairBatchHandler: Codeunit "Batch Api Handler WRG";
        ExportMgt: Codeunit "Export Mgt.";
        SetupMissingErr: Label 'Fashion-WAIR Connector not set up. Please run the setup wizard first.';
        ExportHistoricData: Interface "IExport Historic Data Handler";
        SplitTransmission: Boolean;
    begin
        WAIRSetup.SetLoadFields("Chunk Size Stock Mutations");
        if not WAIRSetup.Get() then
            Error(SetupMissingErr);
        SplitTransmission := WAIRSetup."Chunk Size Stock Mutations" > 0;
        ExportMgt.ExportHistoricDataFactory(ExportHistoricData);

        WairBatchHandler.BatchStart();
        ExportHistoricData.ExportStockMutations(SplitTransmission);
        WairBatchHandler.BatchStop();
    end;
}