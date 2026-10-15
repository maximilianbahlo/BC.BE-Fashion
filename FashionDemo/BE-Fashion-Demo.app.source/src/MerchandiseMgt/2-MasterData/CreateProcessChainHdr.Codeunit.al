namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.PDM.ProcessChain.Document;

codeunit 5399161 "Create Process Chain Hdr"
{
    Access = Internal;
    Permissions = tabledata "Process Chain Hdr" = ri;

    var
        ProcessChainLabels: Codeunit "Process Chain Labels";

    trigger OnRun()
    begin
        CreateRecord1();
        CreateRecord2();
        CreateRecord3();
    end;

    procedure CreateRecord1(): Code[20]
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        exit(FindOrCreate(ProcessChainLabels.GetPcHdrForwardSerialLbl(), ProcessChainHdr."Date Calculation Direction"::Forward, ProcessChainHdr."Task Sequence"::Serial, Today()));
    end;

    procedure CreateRecord2(): Code[20]
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        exit(FindOrCreate(ProcessChainLabels.GetPcHdrBackwardParallelLbl(), ProcessChainHdr."Date Calculation Direction"::Backward, ProcessChainHdr."Task Sequence"::Parallel, Today() + 7));
    end;

    procedure CreateRecord3(): Code[20]
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        exit(FindOrCreate(ProcessChainLabels.GetPcHdrForwardSerialPastLbl(), ProcessChainHdr."Date Calculation Direction"::Forward, ProcessChainHdr."Task Sequence"::Serial, Today() - 7));
    end;

#pragma warning disable LC0088
    local procedure FindOrCreate(Description: Text[50]; DateCalculationDirection: Option; TaskSequence: Option; StartEndDate: Date): Code[20]
#pragma warning restore LC0088
    var
        ProcessChainHdr: Record "Process Chain Hdr";
        ExistingProcessChainHdr: Record "Process Chain Hdr";
    begin
        ExistingProcessChainHdr.SetLoadFields("No.");
        ExistingProcessChainHdr.SetRange(Description, Description);
        if ExistingProcessChainHdr.FindFirst() then
            exit(ExistingProcessChainHdr."No.");

        ProcessChainHdr.Init();
        ProcessChainHdr.Description := Description;
        ProcessChainHdr."Date Calculation Direction" := DateCalculationDirection;
        ProcessChainHdr."Task Sequence" := TaskSequence;
        ProcessChainHdr."Start/End Date for Calculation" := StartEndDate;
        ProcessChainHdr.Insert(true);
        exit(ProcessChainHdr."No.");
    end;
}