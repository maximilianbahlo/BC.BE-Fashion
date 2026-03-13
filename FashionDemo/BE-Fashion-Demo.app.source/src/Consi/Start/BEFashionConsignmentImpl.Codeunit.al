namespace BeTerna.Fashion.Demo.Consi;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Tool;

codeunit 5594482 "BE-Fashion Consignment Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Order Type" = rimd,
        tabledata "BET FN Vendor Consgt Condition" = rimd;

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
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Finance");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Warehouse");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Purchase");
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Sales");
        exit(Dependencies);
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
    begin
        CreateConsignmentItem.Run();
    end;

    procedure CreateHistoricalData()
    begin
    end;
}