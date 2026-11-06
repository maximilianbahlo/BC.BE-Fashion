namespace BeTerna.Fashion.Demo.Planning;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5399188 "BE-Fashion Planning Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Purchase");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Sales");
    end;

    procedure CreateSetupData()
    var
        CreateNOSPlanningSetup: Codeunit "Create NOS Planning Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        CreateNOSPlanningSetup.Run();
    end;

    procedure CreateMasterData()
    var
        CreateNOSPlanningMasterData: Codeunit "Create NOS Planning Master";
    begin
        CreateNOSPlanningMasterData.Run();
    end;

    procedure CreateTransactionalData()
    var
        CreateNOSDispoData: Codeunit "Create NOS Dispo Data";
    begin
        CreateNOSDispoData.Run();
    end;

    procedure CreateHistoricalData()
    var
        CreateNOSPlanningHistory: Codeunit "Create NOS Planning History";
    begin
        CreateNOSPlanningHistory.Run();
    end;
}