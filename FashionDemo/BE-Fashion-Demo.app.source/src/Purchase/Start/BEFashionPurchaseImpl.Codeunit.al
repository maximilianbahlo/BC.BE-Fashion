namespace BeTerna.Fashion.Demo.Purchase;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5241245 "BE-Fashion Purchase Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;
    Permissions =;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Finance");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Warehouse");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
    end;

    procedure CreateSetupData()
    var
        PurchaseNoSeriesSetup: Codeunit "Purchase No. Series Setup";
        PurchaseSetupSteps: Codeunit "Purchase Setup Steps";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        PurchaseNoSeriesSetup.Run();
        PurchaseSetupSteps.Run();
    end;

    procedure CreateMasterData()
    var
        CreateVendor: Codeunit "Create Vendor";
        CreateBrandAssignment: Codeunit "Create Brand Assignment";
        ModifyFashionItemVendor: Codeunit "Modify Fashion Item Vendor";
        CreateInventory: Codeunit "Create Inventory for Item";
        CreateAgenciesAssg: Codeunit "Create Agencies Assg.";
        CreateBranchRanking: Codeunit "Create Branch Ranking";
        CreateFactoriesAssg: Codeunit "Create Factories Assg.";
        CreateOverReceipt: Codeunit "Create Over Receipt";
        CreateSupplCondition: Codeunit "Create Suppl. Condition";
        CreateVendorColour: Codeunit "FD Create Vendor Colour";
        CreateVendorOversize: Codeunit "FD Create Vendor Oversize";
        CreateVendorColourAssign: Codeunit "Create Vendor Colour Assign";
        CreateItemCategoryVendor: Codeunit "Create Item Category Vendor";
    begin
        CreateVendor.Run();
        CreateBrandAssignment.Run();
        CreateItemCategoryVendor.Run();
        ModifyFashionItemVendor.Run();
        CreateInventory.Run();
        CreateAgenciesAssg.Run();
        CreateBranchRanking.Run();
        CreateFactoriesAssg.Run();
        CreateOverReceipt.Run();
        CreateSupplCondition.Run();
        CreateVendorColour.Run();
        CreateVendorOversize.Run();
        CreateVendorColourAssign.Run();
    end;

    procedure CreateTransactionalData()
    var
        CreatePurchaseOrders: Codeunit "Create Purchase Orders";
        CreateWhseReceipts: Codeunit "Create Whse Receipts";
    begin
        CreatePurchaseOrders.Run();
        CreateWhseReceipts.Run();
    end;

    procedure CreateHistoricalData()
    begin
    end;
}
