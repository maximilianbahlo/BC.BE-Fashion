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
        ClearEDIEventJournal();
    end;

    procedure ClearPrintjobs()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        DeleteDate: Date;
    begin
        BETFNFashionSetup.Get();
        if Format(BETFNFashionSetup."Delete Printjobs") = '' then
            exit;

        DeleteDate := CalcDate(BETFNFashionSetup."Delete Printjobs", Today());
        if DeleteDate >= Today() then
            exit;

        // beterna THK 28.04.20...
        BETFNLabelPrintJobHeader.Reset();
        BETFNLabelPrintJobHeader.SetRange("Document Date", 0D, DeleteDate);
        if not BETFNLabelPrintJobHeader.IsEmpty then
            BETFNLabelPrintJobHeader.DeleteAll(true);
        // ...beterna THK 28.04.20
    end;

    procedure ClearJobQuery()
    var
        JobQueueEntry: Record "Job Queue Entry";
        JobQueueLogEntry: Record "Job Queue Log Entry";
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        EmptyDateFormula: DateFormula;
        DeleteDateTime: DateTime;
        ZeroDateTime: DateTime;
        DeleteDate: Date;
    begin
        Clear(EmptyDateFormula);
        JobQueueEntry.Reset();
        JobQueueEntry.SetFilter("BET FN Del Date Form Job Q L", '<>%1', EmptyDateFormula);
        if JobQueueEntry.FindSet(false, false) then begin
            repeat
                DeleteDate := CalcDate(JobQueueEntry."BET FN Del Date Form Job Q L", Today());

                ZeroDateTime := CreateDateTime(0D, 0T);
                DeleteDateTime := CreateDateTime(DeleteDate, 0T);
                if DeleteDate >= Today() then
                    exit;

                JobQueueLogEntry.Reset();
                JobQueueLogEntry.SetRange(ID, JobQueueEntry.ID);
                JobQueueLogEntry.SetRange(Status, JobQueueLogEntry.Status::Success);
                JobQueueLogEntry.SetRange("Start Date/Time", ZeroDateTime, DeleteDateTime);
                if not JobQueueLogEntry.IsEmpty() then
                    JobQueueLogEntry.DeleteAll(false);

            until JobQueueEntry.Next() = 0;
        end;
    end;

    procedure ClearPickingProposals()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header";
        DeleteDate: Date;
    begin
        BETFNFashionSetup.Get();
        if Format(BETFNFashionSetup."Delete Picking Proposals") = '' then
            exit;

        DeleteDate := CalcDate(BETFNFashionSetup."Delete Picking Proposals", Today());
        if DeleteDate >= Today() then
            exit;

        BETFNPickingProposalHeader.Reset();
        BETFNPickingProposalHeader.SetRange("Creation Date", 0D, DeleteDate);
        if not BETFNPickingProposalHeader.IsEmpty() then
            BETFNPickingProposalHeader.DeleteAll(true);
    end;

    procedure ClearEDIEventJournal()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        DeleteDate: Date;
    begin
        BETFNFashionSetup.Get();
        if Format(BETFNFashionSetup."Delete EDI Event Journals") = '' then
            exit;

        DeleteDate := CalcDate(BETFNFashionSetup."Delete EDI Event Journals", Today());
        if DeleteDate >= Today() then
            exit;

        BETFNEDIEventJournal.Reset();
        BETFNEDIEventJournal.SetRange(SystemCreatedAt, 0DT, CreateDateTime(DeleteDate, 0T));
        if not BETFNEDIEventJournal.IsEmpty() then
            BETFNEDIEventJournal.DeleteAll(true);
    end;

    [Obsolete('Pending removal - the records in table Session Event can be deleted by setting the parameter SessionEventTableRetainInterval on the Business Central Server Instance', '20.2')]
    procedure ClearSessionEvents()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SessionEvent: Record "Session Event";
        DeleteDate: Date;
        TIme: Time;
        DeleteDateTime: DateTime;
    begin
        BETFNFashionSetup.Get();
        if Format(BETFNFashionSetup."Delete Session Events") = '' then
            exit;

        DeleteDate := CalcDate(BETFNFashionSetup."Delete Session Events", Today());
        if DeleteDate >= Today() then
            exit;

        Clear(TIme);
        DeleteDateTime := CreateDateTime(DeleteDate, TIme);

        SessionEvent.Reset();
        SessionEvent.SetRange("Event Datetime", 0DT, DeleteDateTime);
        if not SessionEvent.IsEmpty() then
            SessionEvent.DeleteAll(false);
    end;
}

