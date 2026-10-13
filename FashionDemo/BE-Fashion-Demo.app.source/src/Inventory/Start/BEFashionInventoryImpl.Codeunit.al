namespace BeTerna.Fashion.Demo.Inventory;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.DemoData.Foundation;
using Microsoft.DemoTool;


codeunit 5241230 "BE-Fashion Inventory Impl" implements "Contoso Demo Data Module"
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
    end;

    procedure CreateSetupData()
    var
        InventoryNoSeries: Codeunit "Create Inventory No Series";
        InventoryPostSetup: Codeunit "Create Inventory Posting Setup";
        InventorySetupSteps: Codeunit "Inventory Setup Steps";
        DemoToolHelper: Codeunit "Demo Tool Helper";
    begin
        DemoToolHelper.ValidateGlobalLanguage();
        InventoryNoSeries.Run();
        InventoryPostSetup.Run();
        InventorySetupSteps.Run();
    end;

    procedure CreateMasterData()
    var
        CreateBrand: Codeunit "Create Brand";
        CreateCancelReason: Codeunit "Create Cancel Reason";
        CreateColour: Codeunit "Create Colour";
        CreateDivision: Codeunit "Create Division";
        CreateEntryExitPaths: Codeunit "Create Entry/Exit Paths";
        CreateFashionDocument: Codeunit "Create Fashion Document";
        CreateSize: Codeunit "Create Size";
        CreateSizeRun: Codeunit "Create Size Run";
        CreateSizeTranslations: Codeunit "Create Size Translations";
        CreateSizesAssigned: Codeunit "Create Sizes Assigned";
        CreateFashionItem: Codeunit "Create Fashion Item";
        CreateUnitOfMeasure: Codeunit "Create Unit of Measure Codes";
        CreateTransportMethods: Codeunit "Create Transport Mthds";
        CreateSeasonColour: Codeunit "Create Season Colour";
        CreateSeason: Codeunit "Create Season";
        CreateResources: Codeunit "Create Ressources";
        CreateMainWaregroup: Codeunit "Create Main Waregroup";
        CreateLabelType: Codeunit "Create Label Type";
        CreateItemTracking: Codeunit "Create Item Tracking";
        CreateItemCategory: Codeunit "Create Item Category";
        CreateItemCategorySizeRun: Codeunit "Create Item Category Size Run";
        CreateIngredientVariant: Codeunit "Create Ingredient Variant";
        CreateItemVariant: Codeunit "Create Item Variant";
        CreateLocation: Codeunit "Create Fashion Location";
        CreateIngredientGTIN: Codeunit "Create Ingredient GTIN";
        CreateGTIN: Codeunit "Create GTIN";
        CreateLot: Codeunit "Create Fashion Demo Lot";
        CreateLotAssigned: Codeunit "Create Lot Assigned";
        CreateAvailabilityEntries: Codeunit "Create Availability Entries";

    begin
        CreateBrand.Run();
        CreateCancelReason.Run();
        CreateColour.Run();
        CreateDivision.Run();
        CreateEntryExitPaths.Run();
        CreateFashionDocument.Run();
        CreateSizeRun.Run();
        CreateSize.Run();
        CreateSizesAssigned.Run();
        CreateSizeTranslations.Run();
        CreateTransportMethods.Run();
        CreateSeason.Run();
        CreateResources.Run();
        CreateMainWaregroup.Run();
        CreateLabelType.Run();
        CreateItemTracking.Run();
        CreateItemCategory.Run();
        CreateItemCategorySizeRun.Run();
        CreateUnitOfMeasure.Run(); // MUSS vor CreateFashionItem laufen!
        CreateFashionItem.Run();
        CreateSeasonColour.Run();
        CreateItemVariant.Run();
        CreateIngredientVariant.Run();
        CreateLocation.Run();
        CreateGTIN.Run();
        CreateIngredientGTIN.Run();
        CreateLot.Run();
        CreateLotAssigned.Run();
        CreateAvailabilityEntries.Run();
    end;

    procedure CreateTransactionalData()
    begin

    end;

    procedure CreateHistoricalData()
    begin

    end;
}
