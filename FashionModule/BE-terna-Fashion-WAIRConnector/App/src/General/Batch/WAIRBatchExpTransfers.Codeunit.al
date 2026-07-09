namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Batch;

codeunit 5241098 "WAIR Batch Exp. Transfers"
{
    Access = Public;

    trigger OnRun()
    var
        WairBatchHandler: Codeunit "Batch Api Handler WRG";
        ExportMgt: Codeunit "Export Mgt.";
        ExportOperationalData: Interface "IExport Operational Data Handler";
    begin
        WairBatchHandler.BatchStart();
        ExportMgt.ExportOperationalDataFactory(ExportOperationalData);
        ExportOperationalData.ExportTransfers(true);
        WairBatchHandler.BatchStop();
    end;
}