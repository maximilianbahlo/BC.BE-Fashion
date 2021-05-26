/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232553 "BET FN Job Queue Entry Funcs"
{
    // beterna KWE 15.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    procedure FillFNFieldsInInsertLogEntry(var JobQueueLogEntry_PT: Record "Job Queue Log Entry"; var JobQueueEntry_PT: Record "Job Queue Entry")
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB472 InsertLogEntry().
        // beterna USC 10.11.17 #1025...
        JobQueueLogEntry_PT."BET FN Success Notification" := JobQueueEntry_PT."BET FN Success Notification";
        JobQueueLogEntry_PT."BET FN Error Notification" := JobQueueEntry_PT."BET FN Error Notification";
    end;
}

