/// <summary>
/// [feature-management]
/// </summary>
codeunit 5079347 "BET FN Feature Data Upd. Mgt."
{
    Access = Public;
    Permissions = tabledata "Job Queue Log Entry" = ri;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    local procedure ShowTaskLog(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        JobQueueLogEntry: Record "Job Queue Log Entry";
    begin
        JobQueueLogEntry.SetRange(ID, BETFNFeatureDataUpdateSts."Task Id");
        Page.RunModal(Page::"Job Queue Log Entries", JobQueueLogEntry);
    end;

    local procedure LogError(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        JobQueueLogEntry: Record "Job Queue Log Entry";
    begin
        JobQueueLogEntry.Init();
        JobQueueLogEntry."Entry No." := 0;
        JobQueueLogEntry.ID := BETFNFeatureDataUpdateSts."Task Id";
        JobQueueLogEntry."Object Type to Run" := JobQueueLogEntry."Object Type to Run"::Codeunit;
        JobQueueLogEntry."Object ID to Run" := Codeunit::"Update Feature Data";
        JobQueueLogEntry.Description := BETFNFeatureDataUpdateSts."Feature Key";
        JobQueueLogEntry.Status := JobQueueLogEntry.Status::Error;
        JobQueueLogEntry."Error Message" := CopyStr(GetLastErrorText(), 1, MaxStrLen(JobQueueLogEntry."Error Message"));
        JobQueueLogEntry.SetErrorCallStack(GetLastErrorCallStack());
        JobQueueLogEntry."Start Date/Time" := BETFNFeatureDataUpdateSts."Start Date/Time";
        JobQueueLogEntry."End Date/Time" := CurrentDateTime();
        JobQueueLogEntry."User ID" := CopyStr(UserId(), 1, MaxStrLen(JobQueueLogEntry."User ID"));

        JobQueueLogEntry.Insert(true);
    end;

    procedure LogTask(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; Description: Text; StartDateTime: DateTime)
    var
        JobQueueLogEntry: Record "Job Queue Log Entry";
    begin
        JobQueueLogEntry.Init();
        JobQueueLogEntry."Entry No." := 0;
        JobQueueLogEntry.ID := BETFNFeatureDataUpdateSts."Task Id";
        JobQueueLogEntry."Object Type to Run" := JobQueueLogEntry."Object Type to Run"::Codeunit;
        JobQueueLogEntry."Object ID to Run" := Codeunit::"Update Feature Data";
        if Description = '' then
            JobQueueLogEntry.Description := BETFNFeatureDataUpdateSts."Feature Key"
        else
            JobQueueLogEntry.Description := CopyStr(Description, 1, MaxStrLen(JobQueueLogEntry.Description));
        JobQueueLogEntry.Status := JobQueueLogEntry.Status::Success;
        JobQueueLogEntry."Start Date/Time" := StartDateTime;
        JobQueueLogEntry."End Date/Time" := CurrentDateTime();
        JobQueueLogEntry."User ID" := CopyStr(UserId(), 1, MaxStrLen(JobQueueLogEntry."User ID"));

        JobQueueLogEntry.Insert(true);
    end;

    procedure FeatureKeyMatches(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; BETFNFeatureToUpdate: Enum "BET FN Feature To Update"): Boolean
    begin
        if BETFNFeatureToUpdate.Names().Contains(BETFNFeatureDataUpdateSts."Feature Key") then
            exit(BETFNFeatureToUpdate.AsInteger() =
                BETFNFeatureToUpdate.Ordinals().Get(BETFNFeatureToUpdate.Names().IndexOf(BETFNFeatureDataUpdateSts."Feature Key")));
        exit(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Mgt Facade", OnGetImplementation, '', false, false)]
    local procedure OnGetImplementation(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; var BETFNFeatureDataUpdate: Interface "BET FN Feature Data Update"; var ImplementedId: Text[50]);
    var
        BETFNFeatureToUpdate: Enum "BET FN Feature To Update";
    begin
        if BETFNFeatureToUpdate.Names().Contains(BETFNFeatureDataUpdateSts."Feature Key") then begin
            BETFNFeatureToUpdate := Enum::"BET FN Feature To Update".FromInteger(BETFNFeatureToUpdate.Ordinals().Get(BETFNFeatureToUpdate.Names().IndexOf(BETFNFeatureDataUpdateSts."Feature Key")));
            BETFNFeatureDataUpdate := BETFNFeatureToUpdate;
            ImplementedId := BETFNFeatureDataUpdateSts."Feature Key";
        end else
            ImplementedId := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Data EH", OnLogError, '', false, false)]
    local procedure LogErrorHandler(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");
    begin
        LogError(BETFNFeatureDataUpdateSts);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Feature Mgt Facade", OnShowTaskLog, '', false, false)]
    local procedure OnShowTaskLog(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts");
    begin
        ShowTaskLog(BETFNFeatureDataUpdateSts);
    end;
}
