namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Document;

codeunit 5399170 "Create Process Chain Hdr Tp As"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Hdr Tp As" = ri;

    var
        ProcessChainHdrTpAs: Record "Process Chain Hdr Tp As";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    begin
        if not ProcessChainHdrTpAs.Get(ProcessChainLabels.GetPcHdr001Tok(), 1) then begin
            ProcessChainHdrTpAs.Init();
            ProcessChainHdrTpAs."Document No." := ProcessChainLabels.GetPcHdr001Tok();
            ProcessChainHdrTpAs."Line No." := 1;
            ProcessChainHdrTpAs."Template Code" := ProcessChainLabels.GetTempl001Tok();
            ProcessChainHdrTpAs.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    begin
        if not ProcessChainHdrTpAs.Get(ProcessChainLabels.GetPcHdr002Tok(), 1) then begin
            ProcessChainHdrTpAs.Init();
            ProcessChainHdrTpAs."Document No." := ProcessChainLabels.GetPcHdr002Tok();
            ProcessChainHdrTpAs."Line No." := 1;
            ProcessChainHdrTpAs."Template Code" := ProcessChainLabels.GetTempl002Tok();
            ProcessChainHdrTpAs.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    begin
        if not ProcessChainHdrTpAs.Get(ProcessChainLabels.GetPcHdr003Tok(), 1) then begin
            ProcessChainHdrTpAs.Init();
            ProcessChainHdrTpAs."Document No." := ProcessChainLabels.GetPcHdr003Tok();
            ProcessChainHdrTpAs."Line No." := 1;
            ProcessChainHdrTpAs."Template Code" := ProcessChainLabels.GetTempl003Tok();
            ProcessChainHdrTpAs.Insert(true);
        end;
    end;
}