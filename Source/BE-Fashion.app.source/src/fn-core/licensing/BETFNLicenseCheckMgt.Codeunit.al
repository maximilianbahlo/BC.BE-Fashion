/// <summary>
/// [fn-core] [licensing]
/// Modules: 
/// </summary>
codeunit 5079286 "BET FN License Check Mgt"
{

    var
        BeFashionPrefixTok: Label 'FN', Locked = true;
        TrialStartErr: Label 'Trial cannot be started.', Locked = true;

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
    var
        BETLIZModuleMgt: Codeunit "BET LIZ Module Mgt.";
        BETFNBEFashionContact: Page "BET FN BE-Fashion Contact";
        IsTrialMode: Boolean;
        TrialIsOver: Boolean;
        EulaAcceppted: Boolean;
    begin
        if not ShouldShowTermsAndConditions(CompanyName) then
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

    #region license agreement

    // is not fully implemented in BC
    local procedure ShowLicenseAgreement()
    var
        LicenseAgreement: Record "License Agreement";
        CompanyInformationMgt: Codeunit "Company Information Mgt.";
    begin
        if GuiAllowed then
            if LicenseAgreement.Get() then
                if LicenseAgreement.GetActive() and not LicenseAgreement.Accepted then begin
                    Page.RunModal(Page::"Additional Customer Terms");
                    LicenseAgreement.Get();
                    if not LicenseAgreement.Accepted then
                        Error(PartnerAgreementNotAcceptedErr)
                end;
    end;

    #endregion license agreement

    #region notification

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Role Center Notification Mgt.", "OnBeforeShowNotifications", '', false, false)]
    local procedure OnBeforeShowNotificationsBETFN()
    begin
        ShowEvaluationNotification();
    end;

    local procedure ShowThirtyDayTrialDialog(): Boolean
    var
        RoleCenterNotificationMgt: Codeunit "Role Center Notification Mgt.";
        BETFNThirtyDayTrialDialog: Page "BET FN Thirty Day Trial Dialog";
    begin
        BETFNThirtyDayTrialDialog.RunModal();

        if not BETFNThirtyDayTrialDialog.Confirmed() then begin
            if IsEvaluationNotificationClicked() then
                ShowEvaluationNotification();
            // Just to be sure that we do not save the Trial License State on the server side
            Error('');
        end else begin
            if BETFNThirtyDayTrialDialog.CreateDemoData() then
                ;
            exit(true);
        end;
    end;

    local procedure ShouldShowTermsAndConditions(NewCompanyName: Text[30]): Boolean
    var
        TenantLicenseState: Codeunit "Tenant License State";
        EnvironmentInfo: Codeunit "Environment Information";
        ClientTypeManagement: Codeunit "Client Type Management";
        SuppressApprovalForTrial: Boolean;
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

    local procedure IsEvaluationNotificationClicked(): Boolean
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        exit(RoleCenterNotifications.GetEvaluationNotificationState() = RoleCenterNotifications."Evaluation Notification State"::Clicked);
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
        EnvironmentInfo: Codeunit "Environment Information";
    begin
        // Skip notification if a fashion setup is already existing
        // if not EnvironmentInfo.IsSandbox() then // dev
        if FashionSetupExisting() then
            exit;

        if not AreNotificationsSupported() then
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

    local procedure AreNotificationsSupported(): Boolean
    var
        EnvironmentInfo: Codeunit "Environment Information";
    begin
        if not GuiAllowed then
            exit(false);

        if not EnvironmentInfo.IsSaaS() then
            exit(false);

        if EnvironmentInfo.IsSandbox() then
            exit(false);

        exit(true);
    end;

    local procedure CreateAndSendEvaluationNotification()
    var
        EvaluationNotification: Notification;
        TrialTotalDays: Integer;
    begin
        TrialTotalDays := GetTrialTotalDays();
        EvaluationNotification.Id := GetEvaluationNotificationId();
        //EvaluationNotification.Message := StrSubstNo(EvaluationNotificationMsg, TrialTotalDays);
        EvaluationNotification.Message := EvaluationNotificationMsg; // current message is not meant to reference the trial duration
        EvaluationNotification.Scope := NotificationScope::LocalScope;
        EvaluationNotification.AddAction(
          EvaluationNotificationLinkTxt, Codeunit::"BET FN License Check Mgt", 'EvaluationNotificationAction');
        EvaluationNotification.Send();
    end;

    procedure GetTrialTotalDays(): Integer
    var
        TrialTotalDays: Integer;
    begin
        TrialTotalDays := 30;
        exit(TrialTotalDays);
    end;

    procedure GetEvaluationNotificationId(): Guid
    var
        EvaluationNotificationId: Guid;
    begin
        Evaluate(EvaluationNotificationId, EvaluationNotificationIdTxt);
        exit(EvaluationNotificationId);
    end;

    procedure EvaluationNotificationAction(EvaluationNotification: Notification)
    begin
        StartTrialFromCronusRC();
    end;

    /// <summary>
    /// Redirect user to be-fashion rolecenter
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

    procedure DisableEvaluationNotification()
    var
        RoleCenterNotifications: Record "Role Center Notifications";
    begin
        SetEvaluationNotificationState(RoleCenterNotifications."BET FN Evaluation Notif State"::Disabled);
    end;

    /// <summary>
    /// Redirect user to be-fashion role center if trial is started.
    /// </summary>
    /// <param name="SessionSettings"></param>
    local procedure SetProfileForNewSession(var SessionSettings: SessionSettings)
    var
        UserPersonalization: Record "User Personalization";
        AllProfile: Record "All Profile";
    begin
        if not UserPersonalization.Get(UserSecurityId()) then
            exit;

        AllProfile.SetRange("Role Center ID", Page::"BET FN Fashion Role Center");
        if AllProfile.FindFirst() then begin

            if UserPersonalization."Profile ID" = AllProfile."Profile ID" then
                exit;

            SessionSettings.ProfileId := AllProfile."Profile ID";
            SessionSettings.ProfileAppId := AllProfile."App ID";
            SessionSettings.ProfileSystemScope := (AllProfile.Scope = AllProfile.Scope::System);
        end;
    end;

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

    local procedure CreateFashionSetup(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Init();
        BETFNFashionSetup."Key" := '';
        BETFNFashionSetup.Insert();
    end;

    #endregion notification


    var
        CanNotOpenCompanyFromDevicelMsg: Label 'Sorry, you can''t create a %1 from this device.', Comment = '%1 = Company Name';
        // NoPermissionToEnterTrialErr: Label 'In order to open %1, your company must start a BE-Fashion trial. You must be an administrator to enter the trial period.', Comment = '%1 = Company Name';
        EvaluationNotificationMsg: Label 'Ready to try BE-Fashion for Business Central with your own company data? We’ll walk you through the setup.';
        EvaluationNotificationLinkTxt: Label 'Set up a BE-Fashion company';
        EvaluationNotificationIdTxt: Label '307bc1ca-1cac-45d0-9db7-30ae73d3f8a1', Locked = true;
        PartnerAgreementNotAcceptedErr: Label 'Partner Agreement has not been accepted.';
}
