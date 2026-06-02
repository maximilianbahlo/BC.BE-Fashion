namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Template;

codeunit 5399169 "Create Process Chain Templ Hdr"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Templ Hdr" = ri;

    var
        ProcessChainTemplHdr: Record "Process Chain Templ Hdr";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    begin
        if not ProcessChainTemplHdr.Get(ProcessChainLabels.GetTempl001Tok()) then begin
            ProcessChainTemplHdr.Init();
            ProcessChainTemplHdr.Code := ProcessChainLabels.GetTempl001Tok();
            ProcessChainTemplHdr."Process Chain Type" := ProcessChainTemplHdr."Process Chain Type"::PDM;
            ProcessChainTemplHdr.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    begin
        if not ProcessChainTemplHdr.Get(ProcessChainLabels.GetTempl002Tok()) then begin
            ProcessChainTemplHdr.Init();
            ProcessChainTemplHdr.Code := ProcessChainLabels.GetTempl002Tok();
            ProcessChainTemplHdr."Process Chain Type" := ProcessChainTemplHdr."Process Chain Type"::Shipment;
            ProcessChainTemplHdr.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    begin
        if not ProcessChainTemplHdr.Get(ProcessChainLabels.GetTempl003Tok()) then begin
            ProcessChainTemplHdr.Init();
            ProcessChainTemplHdr.Code := ProcessChainLabels.GetTempl003Tok();
            ProcessChainTemplHdr."Process Chain Type" := ProcessChainTemplHdr."Process Chain Type"::PDM;
            ProcessChainTemplHdr.Insert(true);
        end;
    end;
}