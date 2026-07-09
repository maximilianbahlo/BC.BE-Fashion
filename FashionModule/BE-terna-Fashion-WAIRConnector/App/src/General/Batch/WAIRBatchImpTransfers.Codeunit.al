namespace BeTerna.Fashion.WAIRConnector;

codeunit 5241101 "WAIR Batch Imp. Transfers"
{
    Access = Public;

    trigger OnRun()
    var
        ImportMgt: Codeunit "Import Mgt.";
        ImportTransferData: Interface "IRetrieve WR Transfers Handler";
    begin
        ImportMgt.ImportTransfersFactory(ImportTransferData);
        ImportTransferData.RetrieveWRTransfers();
    end;
}