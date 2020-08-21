/// <summary>
/// Codeunit contains event subscribers for codeunit 448 "Job Queue Dispatcher".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232624 C_448_JobQueueDispatcher_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue Dispatcher", 'OnBeforeCalcNextRunTimeForRecurringJob', '', false, false)]
    local procedure OnBeforeCalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; var NewRunDateTime: DateTime; var IsHandled: Boolean)
    var
        JobQueueFunctions_LC: Codeunit "Job Queue Functions";
    begin
        // [cronus-object-functions] Replacement for CalcNextRunTimeForRecurringJob().
        JobQueueFunctions_LC.CalcNextRunTimeForRecurringJob_FN(JobQueueEntry, StartingDateTime, NewRunDateTime, IsHandled);
    end;

}