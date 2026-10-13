namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Utilities;

codeunit 5241280 "Company CreatWiz Subs"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions = tabledata "Fashion Demo Data Setup" = rim;

    [EventSubscriber(ObjectType::Page, Page::"Company Creation Wizard", OnAfterCreateNewCompany, '', false, false)]
    local procedure "Company Creation Wizard_OnAfterCreateNewCompany"(NewCompanyData: Enum "Company Demo Data Type"; NewCompanyName: Text[30])
    var
        FashionDemoDataSetupOld: Record "Fashion Demo Data Setup";
        FashionDemoDataSetupNew: Record "Fashion Demo Data Setup";
    begin
        if NewCompanyData <> Enum::"Company Demo Data Type"::"Evaluation - Contoso Sample Data" then
            exit;

        // Read the user's choices from the wizard (current company), then mirror them
        // into the new company so they survive the company switch.
        FashionDemoDataSetupOld.SetLoadFields("Data Creation Type", "Change Default Values");
        if not FashionDemoDataSetupOld.Get() then
            FashionDemoDataSetupOld.Init();

        FashionDemoDataSetupNew.ChangeCompany(NewCompanyName);
        if not FashionDemoDataSetupNew.Get() then begin
            FashionDemoDataSetupNew.Init();
            FashionDemoDataSetupNew.Insert(true);
        end;

        FashionDemoDataSetupNew.Validate("Data Creation Type", FashionDemoDataSetupOld."Data Creation Type");
        FashionDemoDataSetupNew.Validate("Change Default Values", FashionDemoDataSetupOld."Change Default Values");
        FashionDemoDataSetupNew.Modify(true);
    end;

}


