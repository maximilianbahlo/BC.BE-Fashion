namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Utilities;

codeunit 5240980 "Company CreatWiz Subs"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions = tabledata "Fashion Demo Data Setup" = rim;

    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";

    [EventSubscriber(ObjectType::Page, Page::"Company Creation Wizard", OnAfterCreateNewCompany, '', false, false)]
    local procedure OnAfterCreateNewCompany(NewCompanyData: Enum "Company Demo Data Type"; NewCompanyName: Text[30])
    var
        FashionDemoDataSetupOld: Record "Fashion Demo Data Setup";
    begin
        if NewCompanyData <> Enum::"Company Demo Data Type"::"Evaluation - Contoso Sample Data" then
            exit;

        FashionDemoDataSetup.ChangeCompany(NewCompanyName);
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetupOld.SetLoadFields("Data Creation Type");
        if FashionDemoDataSetupOld.Get() then; // old setup may not exist, copy what we can
        FashionDemoDataSetup.Validate("Data Creation Type", FashionDemoDataSetupOld."Data Creation Type");

        FashionDemoDataSetup.Modify(true);
    end;
}
