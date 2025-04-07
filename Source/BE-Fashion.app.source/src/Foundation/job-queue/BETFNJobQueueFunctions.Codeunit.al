/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
codeunit 5232579 "BET FN Job Queue Functions"
{
    Access = Public;
    procedure CalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; var NewRunDateTime: DateTime; var IsHandled: Boolean)
    begin
        IsHandled := false;

        if JobQueueEntry."BET FN No of Sec betw Runs" > 0 then
            NewRunDateTime := StartingDateTime + (JobQueueEntry."BET FN No of Sec betw Runs" * 1000);
    end;
}
