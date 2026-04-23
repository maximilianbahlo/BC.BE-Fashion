/// <summary>
/// [feature-management]
/// Provides functionality for feature management.
/// </summary>
codeunit 5079346 "BET FN Feature Mgt Impl."
{
    Access = Public;
    InherentEntitlements = X;
    InherentPermissions = X;
    Permissions = tabledata "Active Session" = r,
                  tabledata Company = r,
                  tabledata "BET FN Feature Key" = rimd,
                  tabledata "BET FN Feature Data Update Sts" = rimd,
                  tabledata "Session Event" = r,
                  tabledata "Scheduled Task" = r;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    var
        BETFNFeatureDataUpdate: Interface "BET FN Feature Data Update";
        ErrorTraceTagMsg: Label 'Error on the feature data update task for feature %1 in company %2: %3', Comment = '%1- Feature id; %2 - CompanyName; %3 - error message', Locked = true;
        FinishedTraceTagMsg: Label 'Data is updated for feature %1 in company %2.', Comment = '%1- Feature id; %2 - CompanyName', Locked = true;
        ScheduledTraceTagMsg: Label 'The task for updating data for feature %1 in company %2 is scheduled to start at %3.', Comment = '%1- Feature id; %2 - CompanyName; %3 - DateTime', Locked = true;
        SignInAgainMsg: Label 'You must sign out and then sign in again to make the changes take effect.', Comment = '"sign out" and "sign in" are the same terms as shown in the Business Central client.';
        SignInAgainNotificationGuidTok: Label '63b6f5ec-6db4-4e87-b103-c4bcb539f09e', Locked = true;
        StartedTraceTagMsg: Label 'The task for updating data for feature %1 in company %2 is started.', Comment = '%1- Feature id; %2 - CompanyName', Locked = true;
        TagCategoryTxt: Label 'Feature Data Update', Locked = true;
        ImplementedId: Text[50];

    /// <summary>
    /// Sends a notification to ask user to sign out and sign in again to make the changes take effect
    /// </summary>
    local procedure SendSignInAgainNotification()
    var
        SignInAgainNotification: Notification;
    begin
        SignInAgainNotification.Id := SignInAgainNotificationGuidTok;
        SignInAgainNotification.Message := SignInAgainMsg;
        SignInAgainNotification.Scope := NotificationScope::LocalScope;
        SignInAgainNotification.Send();
    end;

    /// <summary>
    /// Inserts record to "BET FN Feature Data Update Sts" table to show the feature status per company.
    /// </summary>
    local procedure InitializeBETFNFeatureDataUpdateSts(BETFNFeatureKey: Record "BET FN Feature Key"; var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        InitializeHandled: Boolean;
    begin
        if BETFNFeatureDataUpdateSts.Get(BETFNFeatureKey.ID, CompanyName()) then
            exit;

        BETFNFeatureDataUpdateSts.Init();
        BETFNFeatureDataUpdateSts."Feature Key" := BETFNFeatureKey.ID;
        BETFNFeatureDataUpdateSts."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(BETFNFeatureDataUpdateSts."Company Name"));
        BETFNFeatureDataUpdateSts."Data Update Required" := BETFNFeatureKey."Data Update Required";
        if not InitializeHandled then
            case BETFNFeatureKey.Enabled of
                BETFNFeatureKey.Enabled::Disabled:
                    BETFNFeatureDataUpdateSts."Feature Status" := BETFNFeatureDataUpdateSts."Feature Status"::Disabled;
                BETFNFeatureKey.Enabled::Enabled:
                    if BETFNFeatureDataUpdateSts."Data Update Required" then
                        BETFNFeatureDataUpdateSts."Feature Status" := BETFNFeatureDataUpdateSts."Feature Status"::Pending
                    else
                        BETFNFeatureDataUpdateSts."Feature Status" := BETFNFeatureDataUpdateSts."Feature Status"::Enabled;
            end;
        // If the table extension is not in sync during upgrade then Get() always returns False, 
        // so the following insert will fail if the record does exist.
        if BETFNFeatureDataUpdateSts.Insert() then;
    end;

    /// <summary>
    /// Updates the status in "BET FN Feature Data Update Sts" records related to all companies.
    /// Also sends the notification reminding user to sign in again after feature is enabled/disabled. 
    /// </summary>
    /// <param name="BETFNFeatureKey">the current "BET FN Feature Key" record</param>
    procedure AfterValidateEnabled(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
        if BETFNFeatureKey.Enabled = BETFNFeatureKey.Enabled::Disabled then
            DisableFeature(BETFNFeatureKey)
        else
            EnableFeature(BETFNFeatureKey);

        SendSignInAgainNotification();
    end;

    local procedure EnableFeature(BETFNFeatureKey: Record "BET FN Feature Key");
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", BETFNFeatureKey.ID);
        if BETFNFeatureKey."Data Update Required" then begin
            BETFNFeatureDataUpdateSts.SetFilter("Company Name", '<>%1', CompanyName());
            BETFNFeatureDataUpdateSts.ModifyAll("Feature Status", BETFNFeatureDataUpdateSts."Feature Status"::Pending);
        end else
            BETFNFeatureDataUpdateSts.ModifyAll("Feature Status", BETFNFeatureDataUpdateSts."Feature Status"::Enabled);
    end;

    local procedure DisableFeature(BETFNFeatureKey: Record "BET FN Feature Key");
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        BETFNFeatureDataUpdateSts.SetRange("Feature Key", BETFNFeatureKey.ID);
        BETFNFeatureDataUpdateSts.ModifyAll("Feature Status", BETFNFeatureDataUpdateSts."Feature Status"::Disabled);
    end;

    /// <summary>
    /// Returns the fresh values of the "BET FN Feature Data Update Sts" record for the current "Feature Key".
    /// </summary>
    /// <param name="BETFNFeatureKey">the current feature key record</param>
    /// <param name="BETFNFeatureDataUpdateSts">returned the fresh "BET FN Feature Data Update Sts" record</param>
    procedure GetBETFNFeatureDataUpdateSts(BETFNFeatureKey: Record "BET FN Feature Key"; var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        if BETFNFeatureDataUpdateSts.Get(BETFNFeatureKey.ID, CompanyName()) then begin
            if BETFNFeatureDataUpdateSts."Background Task" then
                UpdateBackgroundTaskStatus(BETFNFeatureDataUpdateSts);
        end else
            InitializeBETFNFeatureDataUpdateSts(BETFNFeatureKey, BETFNFeatureDataUpdateSts);
    end;

    /// <summary>
    /// Returns true if the user has confirmed the data update for the selected feature.
    /// Opens the "Schedule Feature Data Update" page where user can confirm the update or schedule it.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">the current feature status</param>
    /// <returns>if the data update has been confirmed</returns>
    procedure ConfirmDataUpdate(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") Confirmed: Boolean;
    var
        BETFNSchedFeatureDataUpd: Page "BET FN Sched Feature Data Upd";
    begin
        BETFNSchedFeatureDataUpd.Set(BETFNFeatureDataUpdateSts);
        if BETFNSchedFeatureDataUpd.RunModal() = Action::OK then begin
            BETFNFeatureDataUpdateSts.Find();
            Confirmed := BETFNFeatureDataUpdateSts.Confirmed;
        end;
    end;

    /// <summary>
    /// Returns true if the feature has an interface implementation.
    /// </summary>
    procedure GetImplementation(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") Implemented: Boolean;
    begin
        if ImplementedId <> BETFNFeatureDataUpdateSts."Feature Key" then
            Implemented := ImplementedId = BETFNFeatureDataUpdateSts."Feature Key";
    end;

    /// <summary>
    /// Returns the result of the interface's GetTaskDescription method.
    /// </summary>
    procedure GetTaskDescription(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") TaskDescription: Text;
    begin
        if GetImplementation(BETFNFeatureDataUpdateSts) then
            TaskDescription := BETFNFeatureDataUpdate.GetTaskDescription();
    end;

    /// <summary>
    /// Runs the interface's review data method.
    /// </summary>
    procedure ReviewData(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    begin
        if GetImplementation(BETFNFeatureDataUpdateSts) then
            if BETFNFeatureDataUpdate.IsDataUpdateRequired() then begin
                BETFNFeatureDataUpdate.ReviewData();
                exit(true);
            end;
    end;

    /// <summary>
    /// Schedules or starts update depending on the options picked on the wizard page.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">The current status record</param>
    /// <returns>true if user picked Update or Schedule and the task is scheduled or executed.</returns>
    procedure Update(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    begin
        if not BETFNFeatureDataUpdateSts."Data Update Required" then
            exit(true);
        if not ConfirmDataUpdate(BETFNFeatureDataUpdateSts) then
            exit(false);

        if BETFNFeatureDataUpdateSts."Background Task" then
            exit(ScheduleTask(BETFNFeatureDataUpdateSts));
        Codeunit.Run(Codeunit::"Update Feature Data", BETFNFeatureDataUpdateSts);
        exit(true);
    end;

    /// <summary>
    /// Runs the interface's data update method and updates the feature status.
    /// </summary>
    procedure UpdateData(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        if GetImplementation(BETFNFeatureDataUpdateSts) then
            UpdateData(BETFNFeatureDataUpdateSts, BETFNFeatureDataUpdate);
    end;

    /// <summary>
    /// Runs the interface's data update method and updates the feature status.
    /// </summary>
    procedure UpdateData(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; FeatureDataUpdateInterface: Interface "BET FN Feature Data Update")
    begin
        SendTraceTagOnStart(BETFNFeatureDataUpdateSts);
        SetSessionInProgress(BETFNFeatureDataUpdateSts);
        FeatureDataUpdateInterface.UpdateData(BETFNFeatureDataUpdateSts);
        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Complete;
        BETFNFeatureDataUpdateSts.Modify();
        FeatureDataUpdateInterface.AfterUpdate(BETFNFeatureDataUpdateSts);
        SendTraceTagOnFinish(BETFNFeatureDataUpdateSts);
    end;

    /// <summary>
    /// Sets Incomplete status and send trace tags.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">current status record</param>
    procedure HandleUpdateError(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        BETFNFeatureDataUpdateSts.ReadIsolation := BETFNFeatureDataUpdateSts.ReadIsolation::UpdLock;

        if not BETFNFeatureDataUpdateSts.Get(BETFNFeatureDataUpdateSts."Feature Key", BETFNFeatureDataUpdateSts."Company Name") then
            exit;

        BETFNFeatureDataUpdateSts."Feature Status" := BETFNFeatureDataUpdateSts."Feature Status"::Incomplete;
        BETFNFeatureDataUpdateSts."Session Id" := -1;
        BETFNFeatureDataUpdateSts."Server Instance Id" := -1;
        BETFNFeatureDataUpdateSts.Modify();

        SendTraceTagOnError(BETFNFeatureDataUpdateSts);
    end;

    /// <summary>
    /// Sets the "Feature Status" to the 'Updating' state, when the background task is started.
    /// </summary>
    local procedure SetSessionInProgress(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        if not BETFNFeatureDataUpdateSts."Background Task" then
            BETFNFeatureDataUpdateSts."Task Id" := CreateGuid();
        BETFNFeatureDataUpdateSts."Session Id" := SessionId();
        BETFNFeatureDataUpdateSts."Server Instance Id" := ServiceInstanceId();
        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Updating;
        BETFNFeatureDataUpdateSts.Modify();
    end;

    /// <summary>
    /// Updates the status of the background task based on its activity.
    /// </summary>
    /// <returns>the previous status</returns>
    local procedure UpdateBackgroundTaskStatus(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") OldStatus: Enum "BET FN Feature Status";
    begin
        OldStatus := BETFNFeatureDataUpdateSts."Feature Status";
        if IsNullGuid(BETFNFeatureDataUpdateSts."Task Id") then
            BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Pending
        else
            if BETFNFeatureDataUpdateSts."Feature Status" <> Enum::System.Environment.Configuration."Feature Status"::Complete then
                if BETFNFeatureDataUpdateSts."Session Id" = 0 then begin
                    if IsTaskScheduled(BETFNFeatureDataUpdateSts."Task Id") then
                        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Scheduled
                    else
                        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Incomplete;
                end else
                    if IsSessionActive(BETFNFeatureDataUpdateSts) then
                        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Updating
                    else begin
                        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Incomplete;
                        BETFNFeatureDataUpdateSts."Session Id" := -1;
                        BETFNFeatureDataUpdateSts."Server Instance Id" := -1;
                    end;
    end;

    /// <summary>
    /// Returns true if the feature is enabled and data update, if required, is complete.
    /// </summary>
    /// <param name="FeatureId">the feature id in the system table "Feature Key"</param>
    /// <returns>if the feature is fully enabled</returns>
    procedure IsEnabled(FeatureId: Text[50]): Boolean;
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
        BETFNFeatureKey: Record "BET FN Feature Key";
    begin
        if BETFNFeatureKey.Get(FeatureId) then begin
            InitializeBETFNFeatureDataUpdateSts(BETFNFeatureKey, BETFNFeatureDataUpdateSts);
            exit(BETFNFeatureDataUpdateSts."Feature Status" in ["BET FN Feature Status"::Complete, "BET FN Feature Status"::Enabled])
        end;
    end;

    local procedure IsSessionActive(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    var
        ActiveSession: Record "Active Session";
    begin
        if BETFNFeatureDataUpdateSts."Server Instance Id" = ServiceInstanceId() then
            exit(ActiveSession.Get(BETFNFeatureDataUpdateSts."Server Instance Id", BETFNFeatureDataUpdateSts."Session Id"));
        if BETFNFeatureDataUpdateSts."Server Instance Id" <= 0 then
            exit(false);
        exit(not IsSessionLoggedOff(BETFNFeatureDataUpdateSts));
    end;

    local procedure IsSessionLoggedOff(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    var
        SessionEvent: Record "Session Event";
    begin
        SessionEvent.SetRange("Server Instance ID", BETFNFeatureDataUpdateSts."Server Instance Id");
        SessionEvent.SetRange("Session ID", BETFNFeatureDataUpdateSts."Session Id");
        SessionEvent.SetRange("Event Type", SessionEvent."Event Type"::Logoff);
        SessionEvent.SetFilter("Event Datetime", '>%1', BETFNFeatureDataUpdateSts."Start Date/Time");
        SessionEvent.SetRange("User SID", UserSecurityId());
        exit(not SessionEvent.IsEmpty());
    end;

    local procedure IsTaskScheduled(var TaskId: Guid): Boolean
    begin
        exit(TaskScheduler.TaskExists(TaskId));
    end;

    /// <summary>
    /// Cancels the scheduled task before it is started.
    /// </summary>
    procedure CancelTask(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; ClearStartDateTime: Boolean)
    var
        ScheduledTask: Record "Scheduled Task";
    begin
        if not IsNullGuid(BETFNFeatureDataUpdateSts."Task Id") then begin
            if ScheduledTask.Get(BETFNFeatureDataUpdateSts."Task Id") then
                TaskScheduler.CancelTask(BETFNFeatureDataUpdateSts."Task Id");
            Clear(BETFNFeatureDataUpdateSts."Task Id");
        end;
        if ClearStartDateTime then
            BETFNFeatureDataUpdateSts."Start Date/Time" := 0DT;
        BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Pending;
        BETFNFeatureDataUpdateSts.Modify();
    end;

    /// <summary>
    /// Creates the task by using the task scheduler.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">current status record</param>
    /// <returns>id of the scheduled task</returns>
    procedure CreateTask(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") TaskId: Guid
    begin
        CancelTask(BETFNFeatureDataUpdateSts, false);
        AdjustStartDateTime(BETFNFeatureDataUpdateSts);
        TaskId :=
            TaskScheduler.CreateTask(
                Codeunit::"Update Feature Data", Codeunit::"Feature Data Error Handler",
                true, BETFNFeatureDataUpdateSts."Company Name", BETFNFeatureDataUpdateSts."Start Date/Time",
                BETFNFeatureDataUpdateSts.RecordId());
    end;

    /// <summary>
    /// Updates the status and properties related to scheduling and sends the trace tag.
    /// </summary>
    procedure ScheduleTask(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    var
        DoNotScheduleTask: Boolean;
        TaskID: Guid;
    begin
        if not TaskScheduler.CanCreateTask() then
            exit(false);

        if DoNotScheduleTask then
            BETFNFeatureDataUpdateSts."Task Id" := TaskID
        else
            BETFNFeatureDataUpdateSts."Task Id" :=
                CreateTask(BETFNFeatureDataUpdateSts);

        if IsNullGuid(BETFNFeatureDataUpdateSts."Task Id") then begin
            BETFNFeatureDataUpdateSts."Feature Status" := BETFNFeatureDataUpdateSts."Feature Status"::Pending;
            BETFNFeatureDataUpdateSts."Start Date/Time" := 0DT;
        end else
            BETFNFeatureDataUpdateSts."Feature Status" := "BET FN Feature Status"::Scheduled;
        BETFNFeatureDataUpdateSts."Server Instance Id" := 0;
        BETFNFeatureDataUpdateSts."Session Id" := 0;
        BETFNFeatureDataUpdateSts.Modify();
        SendTraceTagOnScheduling(BETFNFeatureDataUpdateSts);
        exit(true);
    end;

    local procedure AdjustStartDateTime(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        Delta: Duration;
    begin
        Delta := 500; // Time to update the status record before the task is started.
        if BETFNFeatureDataUpdateSts."Start Date/Time" = 0DT then
            BETFNFeatureDataUpdateSts."Start Date/Time" := CurrentDateTime() + Delta
        else
            if BETFNFeatureDataUpdateSts."Start Date/Time" - CurrentDateTime() < Delta then
                BETFNFeatureDataUpdateSts."Start Date/Time" := CurrentDateTime() + Delta;
    end;

    /// <summary>
    /// Opens the dialog for entering a date and time values.
    /// </summary>
    /// <param name="InitDateTime">default DataTime value</param>
    /// <returns>the new DataTime value entered by user</returns>
    procedure LookupDateTime(InitDateTime: DateTime) NewDateTime: DateTime
    var
        DateTimeDialog: Page "Date-Time Dialog";
    begin
        NewDateTime := InitDateTime;
        DateTimeDialog.SetDateTime(RoundDateTime(InitDateTime, 1000));
        if DateTimeDialog.RunModal() = Action::OK then
            NewDateTime := DateTimeDialog.GetDateTime();
        exit(NewDateTime);
    end;

    /// <summary>
    /// Sends the trace tag in case of error during feature data update.
    /// </summary>
    internal procedure SendTraceTagOnError(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        TelemetryCustomDimensions: Dictionary of [Text, Text];
    begin
        GetTelemetryCustomDimensions(BETFNFeatureDataUpdateSts, 'Error', TelemetryCustomDimensions);
        Session.LogMessage(
            '0000DE3',
            StrSubstNo(
                ErrorTraceTagMsg, BETFNFeatureDataUpdateSts."Feature Key",
                BETFNFeatureDataUpdateSts."Company Name", GetLastErrorText()),
            Verbosity::Error, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, TelemetryCustomDimensions);
    end;

    /// <summary>
    /// Sends the trace tag when the feature data update is scheduled.
    /// </summary>
    local procedure SendTraceTagOnScheduling(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        TelemetryCustomDimensions: Dictionary of [Text, Text];
    begin
        GetTelemetryCustomDimensions(BETFNFeatureDataUpdateSts, 'Schedule', TelemetryCustomDimensions);
        Session.LogMessage(
            '0000DE4',
            StrSubstNo(
                ScheduledTraceTagMsg, BETFNFeatureDataUpdateSts."Feature Key",
                BETFNFeatureDataUpdateSts."Company Name", Format(BETFNFeatureDataUpdateSts."Start Date/Time", 0, 9)),
            Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, TelemetryCustomDimensions);
    end;

    /// <summary>
    /// Sends the trace tag when the feature data update is started.
    /// </summary>
    local procedure SendTraceTagOnStart(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        TelemetryCustomDimensions: Dictionary of [Text, Text];
    begin
        GetTelemetryCustomDimensions(BETFNFeatureDataUpdateSts, 'Start', TelemetryCustomDimensions);
        Session.LogMessage(
            '0000EBB',
            StrSubstNo(
                StartedTraceTagMsg, BETFNFeatureDataUpdateSts."Feature Key", BETFNFeatureDataUpdateSts."Company Name"),
            Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, TelemetryCustomDimensions);
    end;

    /// <summary>
    /// Sends the trace tag when the feature data update is finished.
    /// </summary>
    local procedure SendTraceTagOnFinish(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    var
        TelemetryCustomDimensions: Dictionary of [Text, Text];
    begin
        GetTelemetryCustomDimensions(BETFNFeatureDataUpdateSts, 'Finish', TelemetryCustomDimensions);
        Session.LogMessage(
            '0000EBC',
            StrSubstNo(
                FinishedTraceTagMsg, BETFNFeatureDataUpdateSts."Feature Key", BETFNFeatureDataUpdateSts."Company Name"),
            Verbosity::Normal, DataClassification::SystemMetadata, TelemetryScope::ExtensionPublisher, TelemetryCustomDimensions);
    end;

    local procedure GetTelemetryCustomDimensions(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; Operation: Text; var TelemetryCustomDimensions: Dictionary of [Text, Text])
    var
        Company: Record Company;
    begin
        TelemetryCustomDimensions.Add('Category', TagCategoryTxt);
        TelemetryCustomDimensions.Add('Operation', Operation);
        TelemetryCustomDimensions.Add('FeatureKey', BETFNFeatureDataUpdateSts."Feature Key");
        TelemetryCustomDimensions.Add('CompanyName', BETFNFeatureDataUpdateSts."Company Name");
        if Company.Get(BETFNFeatureDataUpdateSts."Company Name") then
            TelemetryCustomDimensions.Add('EvaluationCompany', Format(Company."Evaluation Company", 0, 9));
    end;

    [EventSubscriber(ObjectType::Table, Database::Company, OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterCompanyDeleteRemoveReferences(var Rec: Record Company; RunTrigger: Boolean)
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        if Rec.IsTemporary() then
            exit;

        BETFNFeatureDataUpdateSts.SetRange("Company Name", Rec.Name);
        BETFNFeatureDataUpdateSts.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Table, Database::Company, OnAfterRenameEvent, '', false, false)]
    local procedure OnAfterCompanyRenameMoveReferences(var Rec: Record Company; var xRec: Record Company)
    var
        BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
        RenameBETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
    begin
        if Rec.IsTemporary() then
            exit;

        BETFNFeatureDataUpdateSts.SetRange("Company Name", xRec.Name);
        if not BETFNFeatureDataUpdateSts.FindSet(true) then
            exit;

        repeat
            RenameBETFNFeatureDataUpdateSts.GetBySystemId(BETFNFeatureDataUpdateSts.SystemId);
            RenameBETFNFeatureDataUpdateSts.Rename(RenameBETFNFeatureDataUpdateSts."Feature Key", Rec.Name);
        until BETFNFeatureDataUpdateSts.Next() = 0;
    end;
}
