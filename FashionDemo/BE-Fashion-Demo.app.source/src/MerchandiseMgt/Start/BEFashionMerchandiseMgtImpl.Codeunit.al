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
        CreateProcessChainSetup: Codeunit "Create Process Chain Setup";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        RetailSetup.Run();
        CreateItemRequestSetup.Run();
        CreateStoremanagerSetup.Run();
        CreateProcessChainSetup.Run();
    end;

    procedure CreateMasterData()
    var
        CreateShopClassification: Codeunit "Create Shop Clssfctn";
        CreateProcessChainHdr: Codeunit "Create Process Chain Hdr";
        CreateProcessChainTask: Codeunit "Create Process Chain Task";
        CreateProcessChainTemplHdr: Codeunit "Create Process Chain Templ Hdr";
    begin
        CreateShopClassification.Run();

        CreateProcessChainHdr.Run();
        CreateProcessChainTask.Run();
        CreateProcessChainTemplHdr.Run();
    end;

    procedure CreateTransactionalData()
    var
        CreateItemRequests: Codeunit "Create Item Requests";
        CreateProcessChainHdrTpAs: Codeunit "Create Process Chain Hdr Tp As";
        CreateProcessChainLn: Codeunit "Create Process Chain Ln";
        CreateProcessChainTemplLn: Codeunit "Create Process Chain Templ Ln";
    begin
        CreateItemRequests.Run();
        CreateProcessChainHdrTpAs.Run();
        CreateProcessChainLn.Run();
        CreateProcessChainTemplLn.Run();
    end;

    procedure CreateHistoricalData()
    begin

    end;
}
