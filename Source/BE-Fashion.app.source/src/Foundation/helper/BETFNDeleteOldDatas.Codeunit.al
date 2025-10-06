/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5407528 "BET FN Delete Old Datas"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Event Journal" = rd,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Label Print Job Header" = rd,
                      tabledata "BET FN Picking Proposal Header" = rd,
                      tabledata "Job Queue Entry" = r,
                      tabledata "Job Queue Log Entry" = rd,
                      tabledata "Session Event" = rd;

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
        BETFNLabelPrintJobHeader.Reset();
        BETFNLabelPrintJobHeader.SetRange("Document Date", 0D, DeleteDate);
        if not BETFNLabelPrintJobHeader.IsEmpty() then
            BETFNLabelPrintJobHeader.DeleteAll(true);
    end;

    procedure ClearJobQuery()
    var
        JobQueueEntry: Record "Job Queue Entry";
        JobQueueLogEntry: Record "Job Queue Log Entry";
        EmptyDateFormula: DateFormula;
        DeleteDate: Date;
        DeleteDateTime: DateTime;
        ZeroDateTime: DateTime;
    begin
        Clear(EmptyDateFormula);
        JobQueueEntry.Reset();
        JobQueueEntry.SetFilter("BET FN Del Date Form Job Q L", '<>%1', EmptyDateFormula);
        if JobQueueEntry.FindSet(false) then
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
        BETFNPickingProposalHeader.SetRange(SystemCreatedAt, 0DT, CreateDateTime(DeleteDate, 0T));
        if not BETFNPickingProposalHeader.IsEmpty() then
            BETFNPickingProposalHeader.DeleteAll(true);
    end;

    procedure ClearEDIEventJournal()
    var
        BETFNEDIEventJournal: Record "BET FN EDI Event Journal";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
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
        DeleteDateTime: DateTime;
        TIme: Time;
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

