namespace BeTerna.Fashion.Demo.Warehouse;

using BeTerna.Fashion.Demo.Core;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5241260 "BE-Fashion Warehouse Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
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
        CreateQualityCheck: Codeunit "Create Quality Check";
    begin
        CreateDeficiency.Run();
        CreateQualityCheck.Run();
    end;

    procedure CreateTransactionalData()
    begin

    end;

    procedure CreateHistoricalData()
    begin

    end;
}
