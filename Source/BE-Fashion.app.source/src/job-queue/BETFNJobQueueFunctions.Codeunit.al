/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
codeunit 5232579 "BET FN Job Queue Functions"
{
    trigger OnRun()
    begin

    end;

    procedure CalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; var NewRunDateTime: DateTime; var IsHandled: Boolean)
    var
        NewRunDate: Date;
    begin
        // beterna CLI 31.03.2020 #1348
        // copied from Codeunit 448 "Job Queue Dispatcher" Procedure "CalcNextRunTimeForRecurringJob" 
        if (Format(JobQueueEntry."Next Run Date Formula") <> '') then begin
            NewRunDate := CalcDate(JobQueueEntry."Next Run Date Formula", DT2Date(StartingDateTime));
            // exit(CreateDateTime(NewRunDate, JobQueueEntry."Starting Time"));
            NewRunDateTime := CreateDateTime(NewRunDate, JobQueueEntry."Starting Time");
            IsHandled := true;
        end else begin

            // beterna CLI 30.03.2020 #1348...
            // statt:  if JobQueueEntry."No. of Minutes between Runs" > 0 then
            //           NewRunDateTime := TypeHelper.AddMinutesToDateTime(StartingDateTime,JobQueueEntry."No. of Minutes between Runs")
            //         else begin
            if (JobQueueEntry."No. of Minutes between Runs" > 0) or (JobQueueEntry."BET FN No of Sec betw Runs" > 0) then begin
                NewRunDateTime := AddMinutesToDateTime(StartingDateTime, JobQueueEntry."No. of Minutes between Runs");
                NewRunDateTime += (JobQueueEntry."BET FN No of Sec betw Runs" * 1000);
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

    /// <summary>
    /// Adds minutes to a DateTime.
    /// 
    /// Taken from codeunit 448 "Job Queue Dispatcher".
    /// </summary>
    /// <param name="SourceDateTime">The original DateTime.</param>
    /// <param name="NoOfMinutes">The amount of minutes to add.</param>
    /// <returns>The resulting DateTime.</returns>
    local procedure AddMinutesToDateTime(SourceDateTime: DateTime; NoOfMinutes: Integer) NewDateTime: DateTime
    var
        MillisecondsToAdd: BigInteger;
    begin
        MillisecondsToAdd := NoOfMinutes;
        MillisecondsToAdd := MillisecondsToAdd * 60000;
        NewDateTime := SourceDateTime + MillisecondsToAdd;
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
