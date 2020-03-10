codeunit 5232553 "Job Queue Entry Functions"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInsertLogEntry_FN(var JobQueueLogEntry_PT: Record "Job Queue Log Entry"; var JobQueueEntry_PT: Record "Job Queue Entry")
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB472 InsertLogEntry().
        with JobQueueEntry_PT do begin
            // beterna USC 10.11.17 #1025...
            JobQueueLogEntry_PT."Success Notification" := "Success Notification";
            JobQueueLogEntry_PT."Error Notification" := "Error Notification";
            // ... beterna USC 10.11.17 #1025
        end;
    end;
}

