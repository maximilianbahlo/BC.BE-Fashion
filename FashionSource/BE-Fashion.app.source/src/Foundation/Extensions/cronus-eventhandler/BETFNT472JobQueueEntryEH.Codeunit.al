/// <summary>
/// Codeunit contains event subscribers for table 472 "Job Queue Entry".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407643 "BET FN T472JobQueueEntryEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", OnBeforeInsertLogEntry, '', false, false)]
    local procedure JobQueueEntry_OnBeforeInsertLogEntry(var JobQueueLogEntry: Record "Job Queue Log Entry"; var JobQueueEntry: Record "Job Queue Entry")
    var
        JobQueueEntryFunctions_LC: Codeunit "BET FN Job Queue Entry Funcs";
    begin
        // [cronus-object-functions] Fill FN fields.
        JobQueueEntryFunctions_LC.FillFNFieldsInInsertLogEntry(JobQueueLogEntry, JobQueueEntry);
    end;
}

