/// <summary>
/// [job-queue]
/// Modules: 
/// </summary>
codeunit 5232538 "BET FN Scheduler Error Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Notification Tmplt Hdr" = r,
                      tabledata "Comment Line" = r,
                      tabledata "Job Queue Log Entry" = rm;

    trigger OnRun()
    var
        NotificationTemplateHeader_LT: Record "BET FN Notification Tmplt Hdr";
        TempCommentLine_LTT: Record "Comment Line" temporary;
        JobQueueLogEntry_LT: Record "Job Queue Log Entry";
        JobQueueLogEntryMod_LT: Record "Job Queue Log Entry";
        RecRef_L: RecordRef;
    begin
        // Nicht gesendete Fehler versenden........................................................................
        JobQueueLogEntry_LT.SetCurrentKey(Status, "BET FN Error Notification", "BET FN Error Notification sent");
        JobQueueLogEntry_LT.SetRange(Status, JobQueueLogEntry_LT.Status::Error);
        JobQueueLogEntry_LT.SetFilter("BET FN Error Notification", '<>%1', '');
        JobQueueLogEntry_LT.SetRange("BET FN Error Notification sent", false);
        if JobQueueLogEntry_LT.FindSet(true) then
            repeat
                OnBeforeSentErrorNotification(JobQueueLogEntry_LT, TempCommentLine_LTT);

                Clear(RecRef_L);
                RecRef_L.GetTable(JobQueueLogEntry_LT);
                NotificationTemplateHeader_LT.SendNOT(JobQueueLogEntry_LT."BET FN Error Notification", RecRef_L, TempCommentLine_LTT);
                JobQueueLogEntryMod_LT := JobQueueLogEntry_LT;
                JobQueueLogEntryMod_LT."BET FN Error Notification sent" := true;
                this.OnBeforeJobQueueLogEntryModify(JobQueueLogEntryMod_LT, JobQueueLogEntry_LT, TempCommentLine_LTT);
                JobQueueLogEntryMod_LT.Modify();
            until JobQueueLogEntry_LT.Next() = 0;

        // Nicht gesendete Erfolge versenden........................................................................
        JobQueueLogEntry_LT.Reset();
        JobQueueLogEntry_LT.SetCurrentKey(Status, "BET FN Success Notification", "BET FN Succ Notification sent");
        JobQueueLogEntry_LT.SetRange(Status, JobQueueLogEntry_LT.Status::Success);
        JobQueueLogEntry_LT.SetFilter("BET FN Success Notification", '<>%1', '');
        JobQueueLogEntry_LT.SetRange("BET FN Succ Notification sent", false);
        if JobQueueLogEntry_LT.FindSet(true) then
            repeat
                OnBeforeSentSuccessNotification(JobQueueLogEntry_LT, TempCommentLine_LTT);

                Clear(RecRef_L);
                RecRef_L.GetTable(JobQueueLogEntry_LT);
                NotificationTemplateHeader_LT.SendNOT(JobQueueLogEntry_LT."BET FN Success Notification", RecRef_L, TempCommentLine_LTT);
                JobQueueLogEntryMod_LT := JobQueueLogEntry_LT;
                JobQueueLogEntryMod_LT."BET FN Succ Notification sent" := true;
                JobQueueLogEntryMod_LT.Modify();
            until JobQueueLogEntry_LT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSentErrorNotification(var JobQueueLogEntry_LT: Record "Job Queue Log Entry"; var TempCommentLine_LTT: Record "Comment Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSentSuccessNotification(var JobQueueLogEntry_LT: Record "Job Queue Log Entry"; var TempCommentLine_LTT: Record "Comment Line" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeJobQueueLogEntryModify(var JobQueueLogEntryMod: Record "Job Queue Log Entry"; JobQueueLogEntry: Record "Job Queue Log Entry"; var TempCommentLine: Record "Comment Line" temporary)
    begin
    end;
}

