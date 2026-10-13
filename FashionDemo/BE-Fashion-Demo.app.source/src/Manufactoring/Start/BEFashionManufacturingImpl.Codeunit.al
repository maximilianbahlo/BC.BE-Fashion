namespace BeTerna.Fashion.Demo.Manufacturing;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5399179 "BE-Fashion Manufacturing Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Purchase");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
    end;

    procedure CreateSetupData()
    var
        ManufactoringNoSeriesSetup: Codeunit "Manufacturing No. Series Setup";
        CreateProvidingSetup: Codeunit "Create Providing Setup";
        CreateManufacturingSetup: Codeunit "Create Manufacturing Setup";
    begin
        ManufactoringNoSeriesSetup.Run();
        CreateManufacturingSetup.Run();
        CreateProvidingSetup.Run();
    end;

    procedure CreateMasterData()
    var
        CreateFashionBOMProduction: Codeunit "Create Fashion BOM Production";
        CreateFashionAssemblyBOM: Codeunit "Create Fashion Assembly BOM";
    begin
        CreateFashionBOMProduction.Run();
        CreateFashionAssemblyBOM.Run();
    end;

    procedure CreateTransactionalData()
    var
    begin
    end;

    procedure CreateHistoricalData()
    begin

    end;
}
