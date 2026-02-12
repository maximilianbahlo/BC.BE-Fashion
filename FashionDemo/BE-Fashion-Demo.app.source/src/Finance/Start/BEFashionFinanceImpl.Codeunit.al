namespace BeTerna.Fashion.Demo.Finance;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Finance.GeneralLedger.Account;


codeunit 5240919 "BE-Fashion Finance Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;
    Permissions =
        tabledata "G/L Account" = R;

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
        exit(Dependencies);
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