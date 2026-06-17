namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Utilities;

codeunit 5240980 "Company CreatWiz Subs"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;
    Permissions = tabledata "Fashion Demo Data Setup" = rim;

    [EventSubscriber(ObjectType::Page, Page::"Company Creation Wizard", OnAfterCreateNewCompany, '', false, false)]
    local procedure OnAfterCreateNewCompany(NewCompanyData: Enum "Company Demo Data Type"; NewCompanyName: Text[30])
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

    // Demo defaults must be applied AFTER all Contoso and Fashion demo data has been generated,
    // because they would otherwise change Contoso's expected setup and break its data creation.
    // Consignment is the last Fashion module in the dependency chain; Historical Data is the last level.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnAfterGeneratingDemoData, '', false, false)]
    local procedure ApplyDemoFashionSetupAfterAllDemoData(Module: Enum "Contoso Demo Data Module"; ContosoDemoDataLevel: Enum "Contoso Demo Data Level")
    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";
        CompanySetup: Codeunit "Company Setup";
    begin
        if Module <> Module::"BET FN Fashion Consignment" then
            exit;

        if ContosoDemoDataLevel <> ContosoDemoDataLevel::"Historical Data" then
            exit;

        FashionDemoDataSetup.SetLoadFields("Change Default Values");

        if not FashionDemoDataSetup.Get() then
            exit;

        if not FashionDemoDataSetup."Change Default Values" then
            exit;

        CompanySetup.ApplyDemoFashionSetupValues();
    end;
}


