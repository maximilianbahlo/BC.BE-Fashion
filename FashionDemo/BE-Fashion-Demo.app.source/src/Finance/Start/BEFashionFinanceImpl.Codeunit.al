namespace BeTerna.Fashion.Demo.Finance;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;
using Microsoft.Finance.GeneralLedger.Account;


codeunit 5241219 "BE-Fashion Finance Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
    end;

    procedure CreateSetupData()
    var
        CreateGLAccounts: Codeunit "Create GL Accounts";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        CreateGLAccounts.Run();
    end;

    procedure CreateMasterData()
    var
        CreateCurrExchRate: Codeunit "Create Curr. Exch. Rate";
    begin
        CreateCurrExchRate.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
    end;
}
