namespace BeTerna.Fashion.WAIRConnector;
using Wair.Connector.Api.Batch;

codeunit 5241092 "WAIR Batch Export Master Data"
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
        ExportMasterData.ExportBrands(false);
        ExportMasterData.ExportCollections(false);
        ExportMasterData.ExportSeasons(false);
        ExportMasterData.ExportColors(false);
        ExportMasterData.ExportSizes(false);
        ExportMasterData.ExportUnitsOfMeasure(false);
        ExportMasterData.ExportImages(false, true);
        ExportMasterData.ExportImages(false, false);
        ExportMasterData.ExportMaterials(false);
        ExportMasterData.ExportMerchandiseCategories(false);
        ExportMasterData.ExportLocations(false);
        ExportMasterData.ExportItems(false);
        WairBatchHandler.BatchStop();
    end;
}