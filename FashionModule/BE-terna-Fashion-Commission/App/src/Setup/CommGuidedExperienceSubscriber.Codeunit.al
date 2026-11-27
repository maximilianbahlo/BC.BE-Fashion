namespace BeTerna.Fashion.Commission.Setup;

using Microsoft.Foundation.NoSeries;
using System.Environment.Configuration;

codeunit 5595129 CommGuidedExperienceSubscriber
{
    Permissions = tabledata CommissionSetup = rmi;
    Access = Public;

    var
        CommissionSetupDescriptionTxt: Label 'Make general commission settings.';
        CommissionSetupKeywordsTxt: Label 'Commission';
        CommissionSetupShortTitleTxt: Label 'Commission';
        CommissionSetupTitleTxt: Label 'Commission Setup';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Guided Experience", OnRegisterManualSetup, '', false, false)]
    local procedure "Guided Experience_OnRegisterManualSetup"()
    var
        GuidedExperience: Codeunit "Guided Experience";
        ManualSetupCategory: Enum "Manual Setup Category";
    begin
        GuidedExperience.InsertManualSetup(CommissionSetupTitleTxt, CommissionSetupShortTitleTxt, CommissionSetupDescriptionTxt, 3, ObjectType::Page,
          Page::CommissionSetup, ManualSetupCategory::"BET FN BE-Fashion", CommissionSetupKeywordsTxt);
    end;
}