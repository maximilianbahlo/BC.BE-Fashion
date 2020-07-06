codeunit 5232624 C_448_JobQueueDispatcher_EH
{
    trigger OnRun()
    begin
        
    end;
    
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue Dispatcher", 'OnBeforeCalcNextRunTimeForRecurringJob', '', false, false)]
    local procedure OnBeforeCalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; var NewRunDateTime: DateTime; var IsHandled: Boolean)
    var
        JobQueueFunctions_LC: Codeunit "Job Queue Functions";
    begin
        // beterna CLI 31.03.2020 #1348
        JobQueueFunctions_LC.CalcNextRunTimeForRecurringJob_FN(JobQueueEntry, StartingDateTime, NewRunDateTime, IsHandled);
    end;

}