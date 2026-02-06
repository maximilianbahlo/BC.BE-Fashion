namespace BeTerna.Fashion.Demo.Tool;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Foundation.Company;
using Microsoft.DemoTool;

codeunit 5240974 "Demo Tool Event Subscribers"
{
    Access = Internal;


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
        DefaultSetupCreation: Codeunit "Default Setup Creation";
        DemoToolHelper: Codeunit "Demo Tool Helper";
        MicrosoftDemoDataModules: List of [Enum "Contoso Demo Data Module"];
    begin
        if DemoToolHelper.GetAllMSDemoDataModules().Contains(Module) then
            DefaultSetupCreation.CreateFashionContosoCompatibility();
    end;

}