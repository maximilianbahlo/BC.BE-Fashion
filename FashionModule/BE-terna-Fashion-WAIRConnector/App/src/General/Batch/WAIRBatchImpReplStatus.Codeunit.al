namespace BeTerna.Fashion.WAIRConnector;

codeunit 5241110 "WAIR Batch Imp. Repl. Status"
{
    Access = Public;

    trigger OnRun()
    var
        ImportMgt: Codeunit "Import Mgt.";
        ImportReplActivationData: Interface "IRetrieve WR ReplActStats Hndl";
    begin
        ImportMgt.ImportReplStatusUpdateFactory(ImportReplActivationData);
        ImportReplActivationData.RetrieveActivationStatus();
    end;
}