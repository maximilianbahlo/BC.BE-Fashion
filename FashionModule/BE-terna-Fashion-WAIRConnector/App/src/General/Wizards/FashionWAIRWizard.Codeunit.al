namespace BeTerna.Fashion.WAIRConnector;

using System.Environment.Configuration;
using System.Globalization;
using System.IO;
using System.Media;

codeunit 5241093 "Fashion-WAIR Wizard"
{
    Access = Public;

    var
        WizardNotif: Notification;
        SetupTxt: Label 'Set up BE-terna Fashion-WAIR Connector', MaxLength = 50;

    /// <summary>
    /// RegistrySetupWizard Registers the Fashion-WAIR assisted setup wizard.
    /// </summary>
    procedure RegistrySetupWizard()
    var
        AssistedSetup: Codeunit "Guided Experience";
        TranslationHelper: Codeunit "Translation Helper";
        Language: Codeunit Language;
        CurrentGlobalLanguage: Integer;
    begin
        CurrentGlobalLanguage := GlobalLanguage();
        AssistedSetup.InsertAssistedSetup(SetupTxt, SetupTxt, SetupTxt, 5, ObjectType::Page, Page::"Fashion-WAIR Wizard",
        "Assisted Setup Group"::"BET F2W Setup Fashion-WAIR", '', "Video Category"::Uncategorized, '');
        TranslationHelper.SetGlobalLanguageById(Language.GetDefaultApplicationLanguageId());
        AssistedSetup.AddTranslationForSetupObjectDescription(Enum::"Guided Experience Type"::"Assisted Setup", ObjectType::Page, Page::"Fashion-WAIR Wizard", Language.GetDefaultApplicationLanguageId(), SetupTxt);
        TranslationHelper.SetGlobalLanguageById(CurrentGlobalLanguage);
    end;

    /// <summary>
    /// OpenWizard.
    /// </summary>
    /// <param name="Runmode">Boolean.</param>
    procedure OpenWizard(Runmode: Boolean)
    begin
        if Runmode = true then
            Page.RunModal(Page::"Fashion-WAIR Wizard")
        else begin
            WizardNotif.Message('Do you need help setting up BE-terna Fashion-WAIR Connector?');
            WizardNotif.AddAction('Go to setup wizard', Codeunit::"Fashion-WAIR Wizard", 'OpenWizardNotif');
            WizardNotif.Send();
        end;

    end;

    /// <summary>
    /// OpenWizardNotif.
    /// </summary>
    /// <param name="Notif">Notification.</param>
    procedure OpenWizardNotif(Notif: Notification)
    begin
        Page.RunModal(Page::"Fashion-WAIR Wizard");
    end;
}