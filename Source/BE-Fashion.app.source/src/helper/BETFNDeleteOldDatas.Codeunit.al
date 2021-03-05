/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5407528 "BET FN Delete Old Datas"
{

    trigger OnRun()
    begin
        ClearJobQuery();
        ClearWebshopEventJournal();
        ClearWebshopChangeQueue();
        ClearPrintjobs();
        ClearPickingProposals();
        ClearSessionEvents();
    end;

    [Scope('OnPrem')]
    procedure ClearWebshopEventJournal()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        WebshopEventJournal_LT: Record "BET FN WS Event Journal";
        DeleteDate_L: Date;
    begin
        FashionSetup_LT.Get();
        if Format(FashionSetup_LT."Delete Formular WebshopJournal") = '' then
            exit;

        DeleteDate_L := CalcDate(FashionSetup_LT."Delete Formular WebshopJournal", Today());
        if DeleteDate_L >= Today() then
            exit;

        WebshopEventJournal_LT.Reset();
        WebshopEventJournal_LT.SetCurrentKey("Event Date");
        WebshopEventJournal_LT.SetRange("Event Date", 0D, DeleteDate_L);
        if not WebshopEventJournal_LT.IsEmpty() then begin
            WebshopEventJournal_LT.DeleteAll();
        end;
    end;

    procedure ClearWebshopChangeQueue()
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        HTTPRequestEntry: Record "BET FN HTTP Request Entry";
        WebshopChangeQueue_LT: Record "BET FN WS Change Queue";
        DeleteDate_L: Date;
        DeleteDateTime2_L: DateTime;
        DeleteDateTime_L: DateTime;
    begin
        FashionSetup_LT.Get();
        if Format(FashionSetup_LT."Delete Formular WebshopChange") = '' then
            exit;

        DeleteDate_L := CalcDate(FashionSetup_LT."Delete Formular WebshopChange", Today());
        if DeleteDate_L >= Today() then
            exit;

        WebshopChangeQueue_LT.Reset();
        WebshopChangeQueue_LT.SetRange("Last Send Date", 0D, DeleteDate_L);
        WebshopChangeQueue_LT.SetFilter("No. of HTTP Requests", '>%1', 0);
        WebshopChangeQueue_LT.SetRange("Latest Request Successful", true);
        WebshopChangeQueue_LT.LockTable();
        WebshopChangeQueue_LT.DeleteAll();

        DeleteDateTime_L := CREATEDATETIME(DeleteDate_L, 0T);
        DeleteDateTime2_L := CREATEDATETIME(0D, 0T);

        HTTPRequestEntry.Reset();
        HTTPRequestEntry.SetRange(SystemCreatedAt, DeleteDateTime2_L, DeleteDateTime_L);
        HTTPRequestEntry.SetRange("HTTP Status Successful", true);
        WebshopChangeQueue_LT.LockTable();
        WebshopChangeQueue_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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
        JobQueueEntry_LT.SetFilter("Delete Date Formular Job Q. L.", '<>%1', EmptyDateFormula_L);
        if JobQueueEntry_LT.FindSet(false, false) then begin
            repeat
                DeleteDate_L := CalcDate(JobQueueEntry_LT."Delete Date Formular Job Q. L.", Today());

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

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

