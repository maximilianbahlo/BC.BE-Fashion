namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5240960 "BE-Fashion Warehouse Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies(): List of [Enum "Contoso Demo Data Module"]
    var
        DemoDataHelper: Codeunit "Demo Tool Helper";

        Dependencies: List of [Enum "Contoso Demo Data Module"];
    begin
        Dependencies := DemoDataHelper.GetAllMSDemoDataModules();
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        exit(Dependencies);
    end;

    procedure CreateSetupData()
    var
        FashionWarehouseSetup: Codeunit "Fashion Warehouse Demo Setup";
        CreateWarehouseNoSeries: Codeunit "Create Warehouse No Series";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        FashionWarehouseSetup.Run();
        CreateWarehouseNoSeries.Run();
    end;

    procedure CreateMasterData()
    var
        CreateDeficiency: Codeunit "Create Deficiency";
    begin
        CreateDeficiency.Run();
    end;

    procedure CreateTransactionalData()
    begin

    end;

    procedure CreateHistoricalData()
    begin

    end;
}
