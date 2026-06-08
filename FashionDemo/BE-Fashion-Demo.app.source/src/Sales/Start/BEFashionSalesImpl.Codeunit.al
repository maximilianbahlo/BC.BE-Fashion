namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;


codeunit 5240955 "BE-Fashion Sales Impl" implements "Contoso Demo Data Module"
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
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Warehouse");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Pricing");
        exit(Dependencies);
    end;

    procedure CreateSetupData()
    var
        SalesNoSeriesSetup: Codeunit "Sales No. Series Setup";
        CreateBatchSetup: Codeunit "Create Pick Prop Batch Setup";
        CreateContainerTypes: Codeunit "Create Container Types";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        SalesNoSeriesSetup.Run();
        CreateBatchSetup.Run();
        CreateContainerTypes.Run();
    end;

    procedure CreateMasterData()
    var
        CreateAgents: Codeunit "Create Agent";
        CreateCommission: Codeunit "Create Commission";
        CreateCustBlockRsn: Codeunit "Create Cust Block Rsn";
        CreateCustomer: Codeunit "Create Fashion Customer";
        CreateSalesBonus: Codeunit "Create Sales Bonus";
        CreateShipToAddresses: Codeunit "Create Ship To Adresses";

    begin
        CreateCommission.Run();
        CreateAgents.Run();
        CreateCustomer.Run();
        CreateCustBlockRsn.Run();
        CreateSalesBonus.Run();
        CreateShipToAddresses.Run();
    end;

    procedure CreateTransactionalData()
    var
        CreateSalesOrdShip: Codeunit "Create Sales Ord & Ship";
        CreateWarehouseShipments: Codeunit "Create Warehouse Shipments";
        CreatePickPropOrders: Codeunit "Create Pick Prop Sales Orders";
        CreatePurchaseOrders: Codeunit "Create Purchase Orders";
        CreateWhseReceipts: Codeunit "Create Whse Receipts";
    begin
        CreatePickPropOrders.Run();
        CreatePurchaseOrders.Run();
        CreateWhseReceipts.Run();
        CreateSalesOrdShip.Run();
        CreateWarehouseShipments.Run();
    end;

    procedure CreateHistoricalData()
    begin

    end;
}
