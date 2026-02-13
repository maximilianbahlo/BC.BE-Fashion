namespace BeTerna.Fashion.Demo.POCs;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Tool;


codeunit 5240977 "BE-Fashion POCs Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    var
        ItemDistributionWithAI: Codeunit "Item Distribution With AI";

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
    var
        DemoDataHelper: Codeunit "Demo Tool Helper";
    begin
        exit(DemoDataHelper.GetAllMSDemoDataModules());
    end;

    procedure CreateSetupData()
    var
    begin
        ItemDistributionWithAI.CreateSetupData();
    end;

    procedure CreateMasterData()
    begin
        ItemDistributionWithAI.CreateMasterData();
    end;

    procedure CreateTransactionalData()
    begin
        ItemDistributionWithAI.CreateTransactionalData();
    end;

    procedure CreateHistoricalData()
    begin
        ItemDistributionWithAI.CreateHistoricalData();
    end;
}