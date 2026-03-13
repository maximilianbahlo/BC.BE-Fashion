namespace BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.MerchandiseMgt;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Tool;

codeunit 5240933 "BE-Fashion MerchandiseMgt Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    var
        StoremanagerDemo: Codeunit "Storemanager Demo";
        ItemRequestDemo: Codeunit "Item Request Demo";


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
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        RetailSetup.Run();

        StoremanagerDemo.CreateSetupData();
        ItemRequestDemo.CreateSetupData();
    end;

    procedure CreateMasterData()
    var
        CreateShopClassification: Codeunit "Create Shop Clssfctn";
    begin
        CreateShopClassification.Run();

        StoremanagerDemo.CreateMasterData();
        ItemRequestDemo.CreateMasterData();
    end;

    procedure CreateTransactionalData()
    begin

        StoremanagerDemo.CreateTransactionalData();
        ItemRequestDemo.CreateTransactionalData();
    end;

    procedure CreateHistoricalData()
    begin

        StoremanagerDemo.CreateHistoricalData();
        ItemRequestDemo.CreateHistoricalData();
    end;
}