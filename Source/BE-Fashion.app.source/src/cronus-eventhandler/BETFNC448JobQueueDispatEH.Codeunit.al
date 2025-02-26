/// <summary>
/// Codeunit contains event subscribers for codeunit 448 "Job Queue Dispatcher".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232624 "BET FN C448JobQueueDispatEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue Dispatcher", OnBeforeCalcNextRunTimeForRecurringJob, '', false, false)]
    local procedure OnBeforeCalcNextRunTimeForRecurringJob_FN(JobQueueEntry: Record "Job Queue Entry"; StartingDateTime: DateTime; var NewRunDateTime: DateTime; var IsHandled: Boolean)
    var
        JobQueueFunctions_LC: Codeunit "BET FN Job Queue Functions";
    begin
        // [cronus-object-functions] Replacement for CalcNextRunTimeForRecurringJob().
        JobQueueFunctions_LC.CalcNextRunTimeForRecurringJob_FN(JobQueueEntry, StartingDateTime, NewRunDateTime, IsHandled);
    end;

}
