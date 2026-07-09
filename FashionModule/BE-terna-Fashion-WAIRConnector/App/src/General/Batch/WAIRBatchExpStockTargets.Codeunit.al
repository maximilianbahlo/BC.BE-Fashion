namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Batch;

codeunit 5241104 "WAIR Batch Exp. Stock Targets"
{
    Access = Public;

    trigger OnRun()
    var
        WairBatchHandler: Codeunit "Batch Api Handler WRG";
        ExportMgt: Codeunit "Export Mgt.";
        ExportMasterData: Interface "IExport Master Data Handler";
    begin
        ExportMgt.ExportMasterDataFactory(ExportMasterData);
        WairBatchHandler.BatchStart();
        ExportMasterData.ExportStockTargets(false);
        WairBatchHandler.BatchStop();
    end;
}