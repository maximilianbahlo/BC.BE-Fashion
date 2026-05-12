namespace BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Foundation.Company;

codeunit 5240974 "Demo Tool Event Subscribers"
{
    Access = Internal;
    InherentPermissions = X;
    InherentEntitlements = X;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnBeforeGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnBeforeGeneratingDemoData"(Module: Enum "Contoso Demo Data Module"; ContosoDemoDataLevel: Enum "Contoso Demo Data Level")
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure OnCompanyInitialize()
    var
        DefaultSetupCreation: Codeunit "Default Setup Creation";
    begin
        DefaultSetupCreation.CreateDefaultDemoDataSetup();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Contoso Demo Tool", OnAfterGeneratingDemoData, '', false, false)]
    local procedure "Contoso Demo Tool_OnAfterGeneratingDemoData"(Module: Enum "Contoso Demo Data Module"; ContosoDemoDataLevel: Enum "Contoso Demo Data Level")
    var
        BETFNContosoDemoToolSI: Codeunit "BET FN Contoso Demo Tool SI";
        DefaultSetupCreation: Codeunit "Default Setup Creation";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        BETFNContosoDemoToolSI.SetIsContosoDemoDataOnCompanyInitTransaction(false);

        if DemoToolHelper.GetAllMSDemoDataModules().Contains(Module) then
            DefaultSetupCreation.CreateFashionContosoCompatibility();
    end;
}
