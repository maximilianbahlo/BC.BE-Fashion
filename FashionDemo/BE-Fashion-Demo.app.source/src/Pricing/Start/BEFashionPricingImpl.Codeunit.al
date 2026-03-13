namespace BeTerna.Fashion.Demo.Pricing;
using Microsoft.DemoTool;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Sales.Pricing;


codeunit 5240938 "BE-Fashion Pricing Impl" implements "Contoso Demo Data Module"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Price Class Rngs" = R,
        tabledata "Customer Price Group" = R,
        tabledata "Customer Discount Group" = R,
        tabledata "BET FN Price Classification" = R;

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
        Dependencies.Add(Enum::"Contoso Demo Data Module"::"BET FN Fashion Inventory");
        exit(Dependencies);
    end;

    procedure CreateSetupData()
    var
        CreatePricingNoSeries: Codeunit "Create Pricing No Series";
        UpdateFNSetup4Pricing: Codeunit "Update FN Setup 4 Pricing";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        CreatePricingNoSeries.Run();
        UpdateFNSetup4Pricing.Run();
    end;

    procedure CreateMasterData()
    var
        CreateCustomerPriceGroup: Codeunit "Create Customer Price Group";
        CreatePriceClassification: Codeunit "Create Price Classification";
        CreateRoundedPrice: Codeunit "Create Rounded Price";
    begin
        CreateCustomerPriceGroup.Run();
        CreatePriceClassification.Run();
        CreateRoundedPrice.Run();
    end;

    procedure CreateTransactionalData()
    begin
    end;

    procedure CreateHistoricalData()
    begin
    end;
}