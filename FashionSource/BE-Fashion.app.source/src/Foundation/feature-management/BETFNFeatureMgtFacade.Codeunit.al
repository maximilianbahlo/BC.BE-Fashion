/// <summary>
/// [feature-management]
/// </summary>
codeunit 5407578 "BET FN Feature Mgt Facade"
{
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = '#47029 will be removed and a new feature key management is introduced in the Be-Terna core app.';
    ObsoleteTag = '27.1';

    var
        BETFNFeatureMgtImpl: Codeunit "BET FN Feature Mgt Impl.";


    /// <summary>
    /// Returns true if the feature is enabled and data update, if required, is complete.
    /// </summary>
    /// <param name="FeatureId">the feature id in the system table "Feature Key"</param>
    /// <returns>if the feature is fully enabled</returns>
    procedure IsEnabled(FeatureId: Text[50]): Boolean;
    begin
        exit(BETFNFeatureMgtImpl.IsEnabled(FeatureId));
    end;

    /// <summary>
    /// Updates the status in "BET FN Feature Data Update Sts" records related to all companies.
    /// Also sends the notification reminding user to sign in again after feature is enabled/disabled. 
    /// </summary>
    /// <param name="FeatureKey">the current "Feature Key" record</param>
    procedure AfterValidateEnabled(FeatureKey: Record "BET FN Feature Key")
    begin
        BETFNFeatureMgtImpl.AfterValidateEnabled(FeatureKey);
    end;

    /// <summary>
    /// Returns true if the feature has an interface implementation.
    /// </summary>
    procedure GetImplementation(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") Implemented: Boolean;
    begin
        exit(BETFNFeatureMgtImpl.GetImplementation(BETFNFeatureDataUpdateSts));
    end;

    /// <summary>
    /// Retrurns the result of the interface's GetTaskDescription method.
    /// </summary>
    procedure GetTaskDescription(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts") TaskDescription: Text;
    begin
        exit(BETFNFeatureMgtImpl.GetTaskDescription(BETFNFeatureDataUpdateSts));
    end;

    /// <summary>
    /// Runs the interface's review data method.
    /// </summary>
    procedure ReviewData(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    begin
        exit(BETFNFeatureMgtImpl.ReviewData(BETFNFeatureDataUpdateSts));
    end;

    /// <summary>
    /// Schedules or starts update depending on the options picked on the wizard page.
    /// </summary>
    /// <param name="BETFNFeatureDataUpdateSts">The current status record</param>
    /// <returns>true if user picked Update or Schedule and the task is scheduled or executed.</returns>
    procedure Update(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"): Boolean;
    begin
        exit(BETFNFeatureMgtImpl.Update(BETFNFeatureDataUpdateSts));
    end;

    /// <summary>
    /// Cancels the scheduled task before it is started.
    /// </summary>
    procedure CancelTask(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; ClearStartDateTime: Boolean)
    begin
        BETFNFeatureMgtImpl.CancelTask(BETFNFeatureDataUpdateSts, ClearStartDateTime);
    end;

    /// <summary>
    /// Runs the interface's data updata method and updates the feature status.
    /// </summary>
    procedure UpdateData(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        BETFNFeatureMgtImpl.UpdateData(BETFNFeatureDataUpdateSts);
    end;

    internal procedure GetBETFNFeatureDataUpdateSts(BETFNFeatureKey: Record "BET FN Feature Key"; var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
        BETFNFeatureMgtImpl.GetBETFNFeatureDataUpdateSts(BETFNFeatureKey, BETFNFeatureDataUpdateSts);
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnGetImplementation(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; var BETFNFeatureDataUpdate: Interface "BET FN Feature Data Update"; var ImplementedId: Text[50])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnShowTaskLog(BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnInitializeFeatureDataUpdateStatus(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; var InitializeHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFeatureEnableConfirmed(var BETFNFeatureKey: Record "BET FN Feature Key")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterFeatureDisableConfirmed(BETFNFeatureKey: Record "BET FN Feature Key")
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeSetFeatureStatusForOtherCompanies(var BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts"; var IsHandled: Boolean)
    begin
    end;
}