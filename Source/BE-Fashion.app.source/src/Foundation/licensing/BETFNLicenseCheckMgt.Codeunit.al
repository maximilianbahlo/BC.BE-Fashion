/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
codeunit 5079286 "BET FN License Check Mgt"
{
    Access = Public;
    Permissions = tabledata "All Profile" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Role Center Notifications" = rmi,
                      tabledata "User Personalization" = r;

    var
        BeFashionPrefixTok: Label 'FN', Locked = true;

    /// <summary>
    /// Check if a single modules is enabled. Best used for disabling actions etc.
    /// </summary>
    /// <param name="EnableMessage"></param>
    /// <param name="ThrowError"></param>
    /// <param name="ShowContact"></param>
    /// <returns></returns>
    procedure IsModuleEnabled(EnableMessage: Boolean; ThrowError: Boolean; ShowContact: Boolean): Boolean
    var
        BETLIZModuleMgt: Codeunit "BET LIZ Module Mgt.";
        BETFNBEFashionContact: Page "BET FN BE-Fashion Contact";
        IsEnabled: Boolean;
    begin
        IsEnabled := BETLIZModuleMgt.IsModuleEnabled(BeFashionPrefixTok, Enum::"BET LIZ Module"::FN_Trial, Enum::"BET LIZ Module"::FN_Basic, EnableMessage, ThrowError);
        if (not IsEnabled) and ShowContact then begin
            BETFNBEFashionContact.RunModal();
            Error(''); // make sure to break current action
        end;
        exit(IsEnabled);
    end;


    /// <summary>
    /// Full licence check that activates trial
    /// </summary>
    procedure CheckLicense()
    begin
        if not ShouldShowTermsAndConditions() then
            exit;

        IsModuleEnabled(true, false, true);
    end;

    // /// <summary>
    // /// Full licence check that activates trial
    // /// </summary>
    // procedure CheckLicense()
    // var
    //     IsTrialMode: Boolean;
    //     TrialIsOver: Boolean;
    //     EulaAcceppted: Boolean;
    //     BETLIZModuleMgt: Codeunit "BET LIZ Module Mgt.";
    //     BETFNBEFashionContact: Page "BET FN BE-Fashion Contact";
    // begin
    //     if not ShouldShowTermsAndConditions(CompanyName) then
    //         exit;

    //     // check if trial is active. if not, start trial.     
    //     IsTrialMode := BETLIZModuleMgt.CheckIsTrialMode2(BeFashionPrefixTok, Enum::"BET LIZ Module"::FN_Trial);
    //     if not IsTrialMode then begin
    //         // function will start the trail
    //         if ShowThirtyDayTrialDialog() then begin
    //             if not BETLIZModuleMgt.CheckIsTrialMode(BeFashionPrefixTok, Enum::"BET LIZ Module"::FN_Trial) then
    //                 Error(TrialStartErr);
    //             Commit();
    //         end;
    //     end;

    //     // EULA is not fully implemented in BC
    //     // EulaAcceppted := true;
    //     // if not EulaAcceppted then
    //     //     ShowLicenseAgreement();

    //     // check if module is active
    //     IsModuleEnabled(true, false, true);
    // end;

    #region notification

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Role Center Notification Mgt.", OnBeforeShowNotifications, '', false, false)]
    local procedure OnBeforeShowNotificationsBETFN()
    begin
        ShowEvaluationNotification();
    end;

    local procedure ShouldShowTermsAndConditions(): Boolean
    var
        EnvironmentInfo: Codeunit "Environment Information";
    begin
        if Session.GetCurrentModuleExecutionContext() = ExecutionContext::Upgrade then
            exit(false);

        if not EnvironmentInfo.IsSaaS() then
            exit(false);

        if EnvironmentInfo.IsSandbox() then // auskommentiert für dev
            exit(false);

        Commit();

        exit(true);
    end;

    local procedure ShowEvaluationNotification(): Boolean
    var
    begin
        if not IsEvaluationNotificationEnabled() then
            exit(false);

        CreateAndSendEvaluationNotification();
        exit(true);
    end;

    local procedure IsEvaluationNotificationEnabled(): Boolean
    var
        RoleCenterNotifications: Record "Role Center Notifications";
        ClientTypeManagement: Codeunit "Client Type Management";
    begin
        // Skip notification if a fashion setup is already existing
        if FashionSetupExisting() then
            exit;

        if not GuiAllowed then
            exit(false);

        if ClientTypeManagement.GetCurrentClientType() in [ClientType::Tablet, ClientType::Phone] then
            exit(false);

        InitializeRoleCenterNotifications();

        if GetEvaluationNotificationState() =
           RoleCenterNotifications."BET FN Evaluation Notif State"::Disabled
        then
            exit(false);

        exit(true);
    end;

    local procedure InitializeRoleCenterNotifications()
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        if not RoleCenterNotifications.Get(UserSecurityId()) then begin
            RoleCenterNotifications.Init();
            RoleCenterNotifications."User SID" := UserSecurityId();
            RoleCenterNotifications."First Session ID" := SessionId();
            RoleCenterNotifications."Last Session ID" := SessionId();
            RoleCenterNotifications."BET FN Evaluation Notif State" := RoleCenterNotifications."BET FN Evaluation Notif State"::Enabled;
            RoleCenterNotifications.Insert();
        end else
            if SessionId() <> RoleCenterNotifications."Last Session ID" then begin
                RoleCenterNotifications."Last Session ID" := SessionId();
                RoleCenterNotifications."BET FN Evaluation Notif State" := RoleCenterNotifications."BET FN Evaluation Notif State"::Enabled;
                RoleCenterNotifications.Modify();
            end;
    end;

    local procedure GetEvaluationNotificationState(): Integer
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        if RoleCenterNotifications.Get(UserSecurityId()) then
            exit(RoleCenterNotifications."BET FN Evaluation Notif State");
        exit(RoleCenterNotifications."BET FN Evaluation Notif State"::Disabled);
    end;

    local procedure CreateAndSendEvaluationNotification()
    var
        EvaluationNotification: Notification;
    begin
        EvaluationNotification.Id := GetEvaluationNotificationId();
        //EvaluationNotification.Message := StrSubstNo(EvaluationNotificationMsg, TrialTotalDays);
        EvaluationNotification.Message := EvaluationNotificationMsg; // current message is not meant to reference the trial duration
        EvaluationNotification.Scope := NotificationScope::LocalScope;
        EvaluationNotification.AddAction(
          EvaluationNotificationLinkTxt, Codeunit::"BET FN License Check Mgt", 'EvaluationNotificationAction');
        EvaluationNotification.AddAction(DontShowThisAgainMsg, Codeunit::"Role Center Notification Mgt.", 'DisableSandboxNotification');
        EvaluationNotification.Send();
    end;

    /// <summary>
    /// GetTrialTotalDays.
    /// </summary>
    /// <returns>Return value of type Integer.</returns>
    procedure GetTrialTotalDays(): Integer
    var
        TrialTotalDays: Integer;
    begin
        TrialTotalDays := 30;
        exit(TrialTotalDays);
    end;

    /// <summary>
    /// GetEvaluationNotificationId.
    /// </summary>
    /// <returns>Return value of type Guid.</returns>
    procedure GetEvaluationNotificationId(): Guid
    var
        EvaluationNotificationId: Guid;
    begin
        Evaluate(EvaluationNotificationId, EvaluationNotificationIdTxt);
        exit(EvaluationNotificationId);
    end;

    /// <summary>
    /// EvaluationNotificationAction.
    /// </summary>
    /// <param name="EvaluationNotification">Notification.</param>
    procedure EvaluationNotificationAction(EvaluationNotification: Notification)
    begin
        StartTrialFromCronusRC();
    end;

    /// <summary>
    /// Redirect user to BE-terna Fashion rolecenter
    /// </summary>
    local procedure StartTrialFromCronusRC()
    var
        UserPermissions: Codeunit "User Permissions";
        SessionSetting: SessionSettings;
        CompanyName: Text;
    begin
        if not (UserPermissions.IsSuper(UserSecurityId())) then begin
            CreateAndSendEvaluationNotification();
            exit;
        end;

        ClickEvaluationNotification();
        Commit();

        DisableEvaluationNotification();

        SessionSetting.Init();
        SessionSetting.Company(CompanyName);
        SetProfileForNewSession(SessionSetting);
        SessionSetting.RequestSessionUpdate(true);
    end;

    local procedure ClickEvaluationNotification()
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        SetEvaluationNotificationState(RoleCenterNotifications."BET FN Evaluation Notif State"::Clicked);
    end;

    /// <summary>
    /// DisableEvaluationNotification.
    /// </summary>
    procedure DisableEvaluationNotification()
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        SetEvaluationNotificationState(RoleCenterNotifications."BET FN Evaluation Notif State"::Disabled);
    end;

    /// <summary>
    /// Redirect user to BE-terna Fashion role center if trial is started.
    /// </summary>
    /// <param name="SessionSettings"></param>
    local procedure SetProfileForNewSession(var SessionSettings: SessionSettings)
    var
        AllProfile: Record "All Profile";
        UserPersonalization: Record "User Personalization";
    begin
        if not UserPersonalization.Get(UserSecurityId()) then
            exit;

        AllProfile.SetRange("Role Center ID", Page::"BET FN Fashion Role Center");
        if AllProfile.FindFirst() then begin

            if UserPersonalization."Profile ID" = AllProfile."Profile ID" then
                exit;

            SessionSettings.ProfileId := AllProfile."Profile ID";
            SessionSettings.ProfileAppId := AllProfile."App ID";
        end;
    end;

    /// <summary>
    /// SetEvaluationNotificationState.
    /// </summary>
    /// <param name="NewState">Option.</param>
    procedure SetEvaluationNotificationState(NewState: Option)
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        if RoleCenterNotifications.Get(UserSecurityId()) then begin
            RoleCenterNotifications."BET FN Evaluation Notif State" := NewState;
            RoleCenterNotifications.Modify();
        end;
    end;

    local procedure FashionSetupExisting(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        exit(BETFNFashionSetup.Get());
    end;

    #endregion notification


    var
        DontShowThisAgainMsg: Label 'Don''t show this again.';
        EvaluationNotificationIdTxt: Label '307bc1ca-1cac-45d0-9db7-30ae73d3f8a1', Locked = true;
        EvaluationNotificationLinkTxt: Label 'Set up a BE-terna Fashion company';
        // NoPermissionToEnterTrialErr: Label 'In order to open %1, your company must start a BE-terna Fashion trial. You must be an administrator to enter the trial period.', Comment = '%1 = Company Name';
        EvaluationNotificationMsg: Label 'Ready to try BE-terna Fashion for Business Central with your own company data? We’ll walk you through the setup.';
}
