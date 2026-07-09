namespace BeTerna.Fashion.WAIRConnector;

codeunit 5241102 "WAIR Batch Imp. Stock Targets"
{
    Access = Public;

    trigger OnRun()
    var
        ImportMgt: Codeunit "Import Mgt.";
        ImportStockTargetData: Interface "IRetrieve WR Stock Targets Handler";
    begin
        ImportMgt.ImportStockTargetsFactory(ImportStockTargetData);
        ImportStockTargetData.RetrieveStockTargets();
    end;
}