codeunit 5407643 T_472_JobQueueEntry_EH
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", 'OnBeforeInsertLogEntry', '', false, false)]
    local procedure OnBeforeInsertLogEntry(var JobQueueLogEntry: Record "Job Queue Log Entry"; var JobQueueEntry: Record "Job Queue Entry")
    var
        JobQueueEntryFunctions_LC: Codeunit "Job Queue Entry Functions";
    begin
        // beterna KWE 15.08.2019
        JobQueueEntryFunctions_LC.FillFNFieldsInInsertLogEntry_FN(JobQueueLogEntry, JobQueueEntry);
    end;
}

