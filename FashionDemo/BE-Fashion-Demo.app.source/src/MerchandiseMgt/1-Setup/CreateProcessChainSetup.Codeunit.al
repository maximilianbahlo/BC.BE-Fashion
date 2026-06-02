namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Setup;

codeunit 5399157 "Create Process Chain Setup"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Setup" = ri;

    var
        ProcessChainSetup: Record "Process Chain Setup";
        CreateMerchandiseNoSeries: Codeunit "Create Merchandise No Series";

    trigger OnRun()
    begin
        CreateSetup();
    end;

    local procedure CreateSetup()
    begin
        if ProcessChainSetup.Get() then
            exit;

        ProcessChainSetup.Init();
        ProcessChainSetup."Process Chain Document Nos" := CreateMerchandiseNoSeries.CreateProcessChainDocumentNoSeries();
        ProcessChainSetup."Show PO Proc. Chain on Item" := true;
        ProcessChainSetup."Auto Apply Template" := true;
        ProcessChainSetup.Insert(false);
    end;
}