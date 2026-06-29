namespace BeTerna.Fashion.Demo.Consi;

using BeTerna.Fashion.Demo.Purchase;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoTool;

codeunit 5594482 "BE-Fashion Consignment Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;

    procedure RunConfigurationPage()
    begin
        Page.Run(Page::"Fashion Demo Data Setup");
    end;

    procedure GetDependencies() Dependencies: List of [Enum "Contoso Demo Data Module"]
    begin
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Core");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Finance");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Warehouse");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Purchase");
    end;

    procedure CreateSetupData()
    var
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
    end;

    procedure CreateMasterData()
    var
        ModifyItemCategoryPostinggroup: Codeunit "Mod Item Category Postinggrp";
    begin
        ModifyItemCategoryPostinggroup.Run();
    end;

    procedure CreateTransactionalData()
    var
        CreateConsignmentItem: Codeunit "Create Consignment Item";
        CreatePurchaseOrders: Codeunit "Create Purchase Orders";
    begin
        CreatePurchaseOrders.CreateConsignmentPurchaseOrders();
        CreateConsignmentItem.Run();
    end;

    procedure CreateHistoricalData()
    begin
    end;
}
