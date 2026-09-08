/// <summary>
/// Codeunit contains event subscribers for codeunit 448 "Job Queue Dispatcher".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5232624 "BET FN C448JobQueueDispatEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue Dispatcher", OnCalcNextRunTimeForRecurringJobOnAfterCalcNewRunDateTime, '', false, false)]
    local procedure JobQueueDispatcher_OnCalcNextRunTimeForRecurringJobOnAfterCalcNewRunDateTime(var JobQueueEntry: Record "Job Queue Entry"; var NewRunDateTime: DateTime; var IsHandled: Boolean; StartingDateTime: DateTime)
    var
        BETFNJobQueueFunctions: Codeunit "BET FN Job Queue Functions";
    begin
        BETFNJobQueueFunctions.CalcNextRunTimeForRecurringJob_FN(JobQueueEntry, StartingDateTime, NewRunDateTime, IsHandled);
    end;
}