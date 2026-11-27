namespace BeTerna.Fashion.Commission.Demo;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5595263 CommissionDemoImpl implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        // Sales creates the agents this module assigns commission to.
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Sales");
    end;

    procedure CreateSetupData()
    var
        CommissionDemoNoSeries: Codeunit CommissionDemoNoSeries;
    begin
        CommissionDemoNoSeries.Run();
    end;

    procedure CreateMasterData()
    var
        CreateDemoCommission: Codeunit CreateDemoCommission;
        AssignAgentCommission: Codeunit AssignAgentCommission;
    begin
        CreateDemoCommission.Run();
        AssignAgentCommission.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
    end;
}
