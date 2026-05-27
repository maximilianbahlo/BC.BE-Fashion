namespace BeTerna.Fashion.Demo.MerchandiseMgt;

using BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5240933 "BE-Fashion MerchandiseMgt Impl" implements "Contoso Demo Data Module"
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
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Finance");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        exit(Dependencies);
    end;

    procedure CreateSetupData()
    var
        RetailSetup: Codeunit "Retail Setup";
        CreateItemRequestSetup: Codeunit "Create Item Request Setup";
        CreateStoremanagerSetup: Codeunit "Create Storemanager Setup";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        RetailSetup.Run();
        CreateItemRequestSetup.Run();
        CreateStoremanagerSetup.Run();
    end;

    procedure CreateMasterData()
    var
        CreateShopClassification: Codeunit "Create Shop Clssfctn";
    begin
        CreateShopClassification.Run();

    end;

    procedure CreateTransactionalData()
    var
        CreateItemRequests: Codeunit "Create Item Requests";
    begin
        CreateItemRequests.Run();
    end;

    procedure CreateHistoricalData()
    begin

    end;
}
