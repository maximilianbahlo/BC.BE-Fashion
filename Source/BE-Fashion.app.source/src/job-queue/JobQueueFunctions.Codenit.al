codeunit 5232579 "Job Queue Functions"
{
    trigger OnRun()
    begin
        
    end;
    
    [Scope('OnPrem')]
    procedure CalcNextRunTimeForRecurringJob_FN(JobQueueEntry : Record "Job Queue Entry"; StartingDateTime : DateTime; VAR NewRunDateTime : DateTime; VAR IsHandled : Boolean)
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
            IF (JobQueueEntry."No. of Minutes between Runs" > 0) OR (JobQueueEntry."No. of Seconds between Runs" > 0) THEN BEGIN
                NewRunDateTime := JobQueueDispatcher.AddMinutesToDateTime(StartingDateTime,JobQueueEntry."No. of Minutes between Runs");
                NewRunDateTime += (JobQueueEntry."No. of Seconds between Runs" * 1000);
            END ELSE BEGIN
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
        with JobQueueEntry do begin
            TestField("Recurring Job");
            RunOnDate[1] := "Run on Mondays";
            RunOnDate[2] := "Run on Tuesdays";
            RunOnDate[3] := "Run on Wednesdays";
            RunOnDate[4] := "Run on Thursdays";
            RunOnDate[5] := "Run on Fridays";
            RunOnDate[6] := "Run on Saturdays";
            RunOnDate[7] := "Run on Sundays";

            NewRunDateTime := StartingDateTime;
            NoOfDays := 0;
            if ("Ending Time" <> 0T) and (NewRunDateTime > GetEndingDateTime(NewRunDateTime)) then begin
                NewRunDateTime := GetStartingDateTime(NewRunDateTime);
                NoOfDays := NoOfDays + 1;
            end;

            StartingWeekDay := Date2DWY(DT2Date(StartingDateTime), 1);
            Found := RunOnDate[(StartingWeekDay - 1 + NoOfDays) mod 7 + 1];
            while not Found and (NoOfExtraDays < 7) do begin
                NoOfExtraDays := NoOfExtraDays + 1;
                NoOfDays := NoOfDays + 1;
                Found := RunOnDate[(StartingWeekDay - 1 + NoOfDays) mod 7 + 1];
            end;

            if ("Starting Time" <> 0T) and (NewRunDateTime < GetStartingDateTime(NewRunDateTime)) then
                NewRunDateTime := GetStartingDateTime(NewRunDateTime);

            if (NoOfDays > 0) and (NewRunDateTime > GetStartingDateTime(NewRunDateTime)) then
                NewRunDateTime := GetStartingDateTime(NewRunDateTime);

            if ("Starting Time" = 0T) and (NoOfExtraDays > 0) and ("No. of Minutes between Runs" <> 0) then
                NewRunDateTime := CreateDateTime(DT2Date(NewRunDateTime), 0T);

            if Found then
                NewRunDateTime := CreateDateTime(DT2Date(NewRunDateTime) + NoOfDays, DT2Time(NewRunDateTime));
        end;
        exit(NewRunDateTime);
    end;
}