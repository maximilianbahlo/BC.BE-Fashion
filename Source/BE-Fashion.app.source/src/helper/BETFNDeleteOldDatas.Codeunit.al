/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5407528 "BET FN Delete Old Datas"
{

    trigger OnRun()
    begin
        ClearJobQuery();
        ClearPrintjobs();
        ClearPickingProposals();
    end;

    procedure ClearPrintjobs()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LabelPrintJobHeader_LT: Record "BET FN Label Print Job Header";
        DeleteDate_L: Date;
    begin
        FashionSetup_LT.Get();
        if Format(FashionSetup_LT."Delete Printjobs") = '' then
            exit;

        DeleteDate_L := CalcDate(FashionSetup_LT."Delete Printjobs", Today());
        if DeleteDate_L >= Today() then
            exit;

        // beterna THK 28.04.20...
        LabelPrintJobHeader_LT.Reset();
        LabelPrintJobHeader_LT.SetRange("Document Date", 0D, DeleteDate_L);
        if not LabelPrintJobHeader_LT.IsEmpty then
            LabelPrintJobHeader_LT.DeleteAll(true);
        // ...beterna THK 28.04.20
    end;

    procedure ClearJobQuery()
    var
        JobQueueEntry_LT: Record "Job Queue Entry";
        JobQueueLogEntry_LT: Record "Job Queue Log Entry";
        EmptyDateFormula_L: DateFormula;
        DeleteDateTime_L: DateTime;
        ZeroDateTime_L: DateTime;
        DeleteDate_L: Date;
    begin
        Clear(EmptyDateFormula_L);
        JobQueueEntry_LT.Reset();
        JobQueueEntry_LT.SetFilter("BET FN Del Date Form Job Q L", '<>%1', EmptyDateFormula_L);
        if JobQueueEntry_LT.FindSet(false, false) then begin
            repeat
                DeleteDate_L := CalcDate(JobQueueEntry_LT."BET FN Del Date Form Job Q L", Today());

                ZeroDateTime_L := CreateDateTime(0D, 0T);
                DeleteDateTime_L := CreateDateTime(DeleteDate_L, 0T);
                if DeleteDate_L >= Today() then
                    exit;

                JobQueueLogEntry_LT.Reset();
                JobQueueLogEntry_LT.SetRange(ID, JobQueueEntry_LT.ID);
                JobQueueLogEntry_LT.SetRange(Status, JobQueueLogEntry_LT.Status::Success);
                JobQueueLogEntry_LT.SetRange("Start Date/Time", ZeroDateTime_L, DeleteDateTime_L);
                if not JobQueueLogEntry_LT.IsEmpty() then
                    JobQueueLogEntry_LT.DeleteAll(true);

            until JobQueueEntry_LT.Next() = 0;
        end;
    end;

    procedure ClearPickingProposals()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        DeleteDate_L: Date;
    begin
        FashionSetup_LT.Get();
        if Format(FashionSetup_LT."Delete Picking Proposals") = '' then
            exit;

        DeleteDate_L := CalcDate(FashionSetup_LT."Delete Picking Proposals", Today());
        if DeleteDate_L >= Today() then
            exit;

        PickingProposalHeader_LT.Reset();
        PickingProposalHeader_LT.SetRange("Creation Date", 0D, DeleteDate_L);
        if not PickingProposalHeader_LT.IsEmpty() then
            PickingProposalHeader_LT.DeleteAll(true);
    end;

    [Obsolete('Pending removal - the records in table Session Event can be deleted by setting the parameter SessionEventTableRetainInterval on the Business Central Server Instance', '20.2')]
    procedure ClearSessionEvents()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SessionEvent_LT: Record "Session Event";
        DeleteDate_L: Date;
        TIme_L: Time;
        DeleteDateTime_L: DateTime;
    begin
        FashionSetup_LT.Get();
        if Format(FashionSetup_LT."Delete Session Events") = '' then
            exit;

        DeleteDate_L := CalcDate(FashionSetup_LT."Delete Session Events", Today());
        if DeleteDate_L >= Today() then
            exit;

        Clear(TIme_L);
        DeleteDateTime_L := CreateDateTime(DeleteDate_L, TIme_L);

        SessionEvent_LT.Reset();
        SessionEvent_LT.SetRange("Event Datetime", 0DT, DeleteDateTime_L);
        if not SessionEvent_LT.IsEmpty() then
            SessionEvent_LT.DeleteAll(true);
    end;
}

