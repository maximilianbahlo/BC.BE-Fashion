/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
codeunit 5232579 "BET FN Job Queue Functions"
{
    trigger OnRun()
    begin

    end;

    [Scope('OnPrem')]
    procedure CalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; VAR NewRunDateTime: DateTime; VAR IsHandled: Boolean)
    var
        JobQueueDispatcher: Codeunit "Job Queue Dispatcher";  // ---> LÖSCHEN!!!
        NewRunDate: Date;
    begin
        // beterna CLI 31.03.2020 #1348
        // copied from Codeunit 448 "Job Queue Dispatcher" Procedure "CalcNextRunTimeForRecurringJob" 
        if JobQueueEntry.IsNextRunDateFormulaSet() then begin
            NewRunDate := CalcDate(JobQueueEntry."Next Run Date Formula", DT2Date(StartingDateTime));
            // exit(CreateDateTime(NewRunDate, JobQueueEntry."Starting Time"));
            NewRunDateTime := CreateDateTime(NewRunDate, JobQueueEntry."Starting Time");
            IsHandled := true;
        end else begin

            // beterna CLI 30.03.2020 #1348...
            // statt:  IF JobQueueEntry."No. of Minutes between Runs" > 0 THEN
            //           NewRunDateTime := TypeHelper.AddMinutesToDateTime(StartingDateTime,JobQueueEntry."No. of Minutes between Runs")
            //         ELSE BEGIN
            IF (JobQueueEntry."No. of Minutes between Runs" > 0) OR (JobQueueEntry."No. of Seconds between Runs" > 0) then begin
                NewRunDateTime := JobQueueDispatcher.AddMinutesToDateTime(StartingDateTime, JobQueueEntry."No. of Minutes between Runs");
                NewRunDateTime += (JobQueueEntry."No. of Seconds between Runs" * 1000);
            end else begin
                // ...beterna CLI 30.03.2020
                if JobQueueEntry."Earliest Start Date/Time" <> 0DT then
                    StartingDateTime := JobQueueEntry."Earliest Start Date/Time";
                NewRunDateTime := CreateDateTime(DT2Date(StartingDateTime) + 1, 0T);
            end;

            // exit(CalcRunTimeForRecurringJob(JobQueueEntry, NewRunDateTime));
            NewRunDateTime := CalcRunTimeForRecurringJob(JobQueueEntry, NewRunDateTime);
            IsHandled := true;
        end;
    end;

    local procedure CalcRunTimeForRecurringJob(var JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime): DateTime
    var
        NewRunDateTime: DateTime;
        RunOnDate: array[7] of Boolean;
        StartingWeekDay: Integer;
        NoOfExtraDays: Integer;
        NoOfDays: Integer;
        Found: Boolean;
    begin
        JobQueueEntry.TestField(JobQueueEntry."Recurring Job");
        RunOnDate[1] := JobQueueEntry."Run on Mondays";
        RunOnDate[2] := JobQueueEntry."Run on Tuesdays";
        RunOnDate[3] := JobQueueEntry."Run on Wednesdays";
        RunOnDate[4] := JobQueueEntry."Run on Thursdays";
        RunOnDate[5] := JobQueueEntry."Run on Fridays";
        RunOnDate[6] := JobQueueEntry."Run on Saturdays";
        RunOnDate[7] := JobQueueEntry."Run on Sundays";

        NewRunDateTime := StartingDateTime;
        NoOfDays := 0;
        if (JobQueueEntry."Ending Time" <> 0T) and (NewRunDateTime > JobQueueEntry.GetEndingDateTime(NewRunDateTime)) then begin
            NewRunDateTime := JobQueueEntry.GetStartingDateTime(NewRunDateTime);
            NoOfDays := NoOfDays + 1;
        end;

        StartingWeekDay := Date2DWY(DT2Date(StartingDateTime), 1);
        Found := RunOnDate[(StartingWeekDay - 1 + NoOfDays) mod 7 + 1];
        while not Found and (NoOfExtraDays < 7) do begin
            NoOfExtraDays := NoOfExtraDays + 1;
            NoOfDays := NoOfDays + 1;
            Found := RunOnDate[(StartingWeekDay - 1 + NoOfDays) mod 7 + 1];
        end;

        if (JobQueueEntry."Starting Time" <> 0T) and (NewRunDateTime < JobQueueEntry.GetStartingDateTime(NewRunDateTime)) then
            NewRunDateTime := JobQueueEntry.GetStartingDateTime(NewRunDateTime);

        if (NoOfDays > 0) and (NewRunDateTime > JobQueueEntry.GetStartingDateTime(NewRunDateTime)) then
            NewRunDateTime := JobQueueEntry.GetStartingDateTime(NewRunDateTime);

        if (JobQueueEntry."Starting Time" = 0T) and (NoOfExtraDays > 0) and (JobQueueEntry."No. of Minutes between Runs" <> 0) then
            NewRunDateTime := CreateDateTime(DT2Date(NewRunDateTime), 0T);

        if Found then
            NewRunDateTime := CreateDateTime(DT2Date(NewRunDateTime) + NoOfDays, DT2Time(NewRunDateTime));

        exit(NewRunDateTime);
    end;
}
