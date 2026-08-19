/// <summary>
/// Codeunit BE-OLAP Wizard (ID 5079275).
/// [setup]
/// </summary>
codeunit 5232699 "BET FN OLAP Setup Wizard"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET FN OLAP Setup" = m;


    var
        BETFNWizardNotif: Notification;
        SetupTxt: Label 'Set up BE-OLAP';

    /// <summary>
    /// RegistrySetupWizard.
    /// </summary>
    procedure RegistrySetupWizard()
    var
        GuidedExperienceAssistedSetup: Codeunit "Guided Experience";
        Language: Codeunit Language;
        TranslationHelper: Codeunit "Translation Helper";
        CurrentGlobalLanguage: Integer;
    begin
        CurrentGlobalLanguage := GlobalLanguage();
        GuidedExperienceAssistedSetup.InsertAssistedSetup(SetupTxt, SetupTxt, SetupTxt, 1000, ObjectType::Page, Page::"BET FN OLAP Setup Wizard",
        "Assisted Setup Group"::"BET FN Setup BE OLAP", '', "Video Category"::Uncategorized, '');
        TranslationHelper.SetGlobalLanguageById(Language.GetDefaultApplicationLanguageId());
        GuidedExperienceAssistedSetup.AddTranslationForSetupObjectDescription(Enum::"Guided Experience Type"::"Assisted Setup", ObjectType::Page, Page::"BET FN OLAP Setup Wizard", Language.GetDefaultApplicationLanguageId(), SetupTxt);
        TranslationHelper.SetGlobalLanguageById(CurrentGlobalLanguage);
    end;

    /// <summary>
    /// OpenWizard.
    /// </summary>
    /// <param name="Runmode">Boolean.</param>
    procedure OpenWizard(Runmode: Boolean)
    begin
        if Runmode = true then
            Page.RunModal(Page::"BET FN OLAP Setup Wizard")
        else begin
            //BETFNWizardNotif.Id('BET FN OLAP Setup Wizard Notification ID');
            BETFNWizardNotif.Message('Do you need help setting up BE OLAP?');
            BETFNWizardNotif.AddAction('Go to setup wizard', Codeunit::"BET FN OLAP Setup Wizard", 'OpenWizardNotif');
            BETFNWizardNotif.Send();
        end;

    end;
    /// <summary>
    /// OpenWizardNotif.
    /// </summary>
    /// <param name="Notif">Notification.</param>
    procedure OpenWizardNotif(Notif: Notification)
    begin
        Page.RunModal(Page::"BET FN OLAP Setup Wizard");
    end;

    /// <summary>
    /// SetOLAPData.
    /// </summary>
    /// <param name="GetDataDefault">Boolean.</param>
    /// <param name="List ID">Code[10].</param>
    /// <param name="Description">Text[30].</param>
    /// <param name="OLEDBUser">Text[30].</param>
    /// <param name="OLEPWUser">Text[30].</param>
    /// <param name="Connection Timeout">Integer.</param>
    /// <param name="Command Timeout">Integer.</param>
    procedure SetOLAPData(GetDataDefault: Boolean; "List ID": Code[10]; Description: Text[30]; OLEDBUser: Text[30];
    OLEPWUser: Text[30]; "Connection Timeout": Integer; "Command Timeout": Integer)
    var
        BETFNOLAPSetup: Record "BET FN OLAP Setup";
        BETFNOLAPSetupCard: Page "BET FN OLAP Setup Card";
    begin
        if GetDataDefault = true then begin
            BETFNOLAPSetup."List ID" := "List ID";
            BETFNOLAPSetup.Description := Description;
            BETFNOLAPSetup."OLEDB User" := OLEDBUser;
            BETFNOLAPSetup."OLEDB PW" := OLEPWUser;
            BETFNOLAPSetup."Connection Timeout" := "Connection Timeout";
            BETFNOLAPSetup."Command Timeout" := "Command Timeout";
            BETFNOLAPSetup.Modify(GetDataDefault)
        end
        else
            BETFNOLAPSetupCard.Update();
    end;
}