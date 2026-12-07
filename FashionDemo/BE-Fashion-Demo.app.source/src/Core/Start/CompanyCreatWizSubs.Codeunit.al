namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Utilities;

codeunit 5241280 "Company CreatWiz Subs"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions =
        tabledata "Fashion Demo Data Setup" = rim;

    [EventSubscriber(ObjectType::Page, Page::"Company Creation Wizard", OnAfterCreateNewCompany, '', false, false)]
    local procedure "Company Creation Wizard_OnAfterCreateNewCompany"(NewCompanyData: Enum "Company Demo Data Type"; NewCompanyName: Text[30])
    var
        WizardDemoDataSetup: Record "Fashion Demo Data Setup";
        CompanyCreatWizState: Codeunit "Company CreatWiz State";
    begin
        if NewCompanyData <> Enum::"Company Demo Data Type"::"Evaluation - Contoso Sample Data" then
            exit;

        // The wizard choices are kept in the session; mirror them into the new company.
        if not CompanyCreatWizState.Get(WizardDemoDataSetup) then
            WizardDemoDataSetup.Init();
        CompanyCreatWizState.Clear();

        MirrorDemoDataSetup(WizardDemoDataSetup, NewCompanyName, WizardDemoDataSetup."Demo IC Role", WizardDemoDataSetup."IC Partner Company Name");
    end;

    local procedure MirrorDemoDataSetup(FashionDemoDataSetupOld: Record "Fashion Demo Data Setup"; TargetCompanyName: Text[30]; DemoICRole: Enum "Demo IC Role"; ICPartnerCompanyName: Text[30])
    var
        FashionDemoDataSetupNew: Record "Fashion Demo Data Setup";
    begin
        FashionDemoDataSetupNew.ChangeCompany(TargetCompanyName);
        if not FashionDemoDataSetupNew.Get() then begin
            FashionDemoDataSetupNew.Init();
            FashionDemoDataSetupNew.Insert(true);
        end;

        FashionDemoDataSetupNew.Validate("Data Creation Type", FashionDemoDataSetupOld."Data Creation Type");
        FashionDemoDataSetupNew.Validate("Change Default Values", FashionDemoDataSetupOld."Change Default Values");
        FashionDemoDataSetupNew.Validate("Demo IC Role", DemoICRole);
        FashionDemoDataSetupNew.Validate("IC Partner Company Name", ICPartnerCompanyName);
        FashionDemoDataSetupNew.Modify(true);
    end;
}


