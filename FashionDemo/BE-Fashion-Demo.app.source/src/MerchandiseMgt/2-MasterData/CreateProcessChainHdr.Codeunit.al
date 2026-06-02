namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Document;

codeunit 5399161 "Create Process Chain Hdr"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Hdr" = ri;

    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    local procedure CreateRecord1()
    begin
        if not ProcessChainHdr.Get(ProcessChainLabels.GetPcHdr001Tok()) then begin
            ProcessChainHdr.Init();
            ProcessChainHdr."No." := ProcessChainLabels.GetPcHdr001Tok();
            ProcessChainHdr."No. Series" := ProcessChainLabels.GetProcessChainHdrNoTok();
            ProcessChainHdr."Date Calculation Direction" := ProcessChainHdr."Date Calculation Direction"::Forward;
            ProcessChainHdr."Task Sequence" := ProcessChainHdr."Task Sequence"::Serial;
            ProcessChainHdr."Start/End Date for Calculation" := Today();
            ProcessChainHdr.Insert(true);
        end;
    end;

    local procedure CreateRecord2()
    begin
        if not ProcessChainHdr.Get(ProcessChainLabels.GetPcHdr002Tok()) then begin
            ProcessChainHdr.Init();
            ProcessChainHdr."No." := ProcessChainLabels.GetPcHdr002Tok();
            ProcessChainHdr."No. Series" := ProcessChainLabels.GetProcessChainHdrNoTok();
            ProcessChainHdr."Date Calculation Direction" := ProcessChainHdr."Date Calculation Direction"::Backward;
            ProcessChainHdr."Task Sequence" := ProcessChainHdr."Task Sequence"::Parallel;
            ProcessChainHdr."Start/End Date for Calculation" := Today() + 7;
            ProcessChainHdr.Insert(true);
        end;
    end;

    local procedure CreateRecord3()
    begin
        if not ProcessChainHdr.Get(ProcessChainLabels.GetPcHdr003Tok()) then begin
            ProcessChainHdr.Init();
            ProcessChainHdr."No." := ProcessChainLabels.GetPcHdr003Tok();
            ProcessChainHdr."No. Series" := ProcessChainLabels.GetProcessChainHdrNoTok();
            ProcessChainHdr."Date Calculation Direction" := ProcessChainHdr."Date Calculation Direction"::Forward;
            ProcessChainHdr."Task Sequence" := ProcessChainHdr."Task Sequence"::Serial;
            ProcessChainHdr."Start/End Date for Calculation" := Today() - 7;
            ProcessChainHdr.Insert(true);
        end;
    end;
}