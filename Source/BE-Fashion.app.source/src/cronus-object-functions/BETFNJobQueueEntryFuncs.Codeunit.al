/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232553 "BET FN Job Queue Entry Funcs"
{


    /// <summary>
    /// FillFNFieldsInInsertLogEntry.
    /// </summary>
    /// <param name="JobQueueLogEntry_PT">VAR Record "Job Queue Log Entry".</param>
    /// <param name="JobQueueEntry_PT">VAR Record "Job Queue Entry".</param>
    procedure FillFNFieldsInInsertLogEntry(var JobQueueLogEntry_PT: Record "Job Queue Log Entry"; var JobQueueEntry_PT: Record "Job Queue Entry")
    begin
        // beterna KWE 15.08.2019
        // Übernommen aus TAB472 InsertLogEntry().
        // beterna USC 10.11.17 #1025...
        JobQueueLogEntry_PT."BET FN Success Notification" := JobQueueEntry_PT."BET FN Success Notification";
        if (JobQueueEntry_PT."Maximum No. of Attempts to Run" <= JobQueueEntry_PT."No. of Attempts to Run") then
            JobQueueLogEntry_PT."BET FN Error Notification" := JobQueueEntry_PT."BET FN Error Notification"
        else
            JobQueueLogEntry_PT."BET FN Error Notification" := '';
    end;
}

