/// <summary>
/// Codeunit contains event subscribers for table 472 "Job Queue Entry".
/// </summary>
codeunit 5407643 T_472_JobQueueEntry_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", 'OnBeforeInsertLogEntry', '', false, false)]
    local procedure OnBeforeInsertLogEntry(var JobQueueLogEntry: Record "Job Queue Log Entry"; var JobQueueEntry: Record "Job Queue Entry")
    var
        JobQueueEntryFunctions_LC: Codeunit "Job Queue Entry Functions";
    begin
        // beterna KWE 15.08.2019
        JobQueueEntryFunctions_LC.FillFNFieldsInInsertLogEntry_FN(JobQueueLogEntry, JobQueueEntry);
    end;
}

