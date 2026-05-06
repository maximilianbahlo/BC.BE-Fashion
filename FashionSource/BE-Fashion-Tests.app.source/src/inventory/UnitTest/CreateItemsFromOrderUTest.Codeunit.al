namespace BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Pricing;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Source;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92002 "Create Items From Order UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    trigger OnRun()
    begin
    end;

    var
        Assert: Codeunit Assert;
        PurchaseFactory: Codeunit "PurchaseFactory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        SalesFactory: Codeunit "SalesFactory";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsInitialized: Boolean;

    #region [core-data-creation]

    [Test]
    procedure CreateItemsFromOrder()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine.
        Initialize();

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor 
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Item must exist
        Item.Get(TempPurchaseLine."No.");
        Item.TestField("Vendor No.", TempPurchaseLine."Buy-from Vendor No.");
        Item.TestField(Description, TempPurchaseLine.Description);
        Item.TestField("Item Category Code", TempPurchaseLine."Item Category Code");
        Item.TestField(Description, TempPurchaseLine.Description);
        Item.TestField("Description 2", TempPurchaseLine."Description 2");
        Item.TestField("Vendor Item No.", TempPurchaseLine."Vendor Item No.");
        Item.TestField("BET FN Label Type", TempPurchaseLine."BET FN Label Type");
        Item.TestField("BET FN Ident Nos Type Enum", TempPurchaseLine."BET FN Ident Nos Type Enum");
        Item.TestField("BET FN Season", TempPurchaseLine."BET FN Season");
        Item.TestField("BET FN Brand", TempPurchaseLine."BET FN Brand");
        Item.TestField("BET FN Division", TempPurchaseLine."BET FN Division");
        Item.TestField("BET FN Main Waregroup", TempPurchaseLine."BET FN Main Waregroup");
        Item.TestField("Item Category Code", TempPurchaseLine."Item Category Code");
        Item.TestField("BET FN Sales Zone", TempPurchaseLine."BET FN Sales Zone");
        Item.TestField("BET FN Purchase Type", TempPurchaseLine."BET FN Purchase Type");
        Item.TestField("Last Direct Cost", TempPurchaseLine."Direct Unit Cost");
        Item.TestField("Price Includes VAT", true);
        Item.TestField("Unit Cost", TempPurchaseLine."Unit Cost (LCY)");
        Item.TestField("Standard Cost", TempPurchaseLine."Unit Cost (LCY)");
        Item.TestField("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        Item.TestField("BET FN Label Price LCY", TempPurchaseLine."BET FN Label Price LCY");
        Item.TestField("Global Dimension 1 Code", TempPurchaseLine."Shortcut Dimension 1 Code");
        Item.TestField("Global Dimension 2 Code", TempPurchaseLine."Shortcut Dimension 2 Code");
        Item.TestField("BET FN FDim1", TempPurchaseLine."BET FN FDim1");
        Item.TestField("BET FN FDim2", TempPurchaseLine."BET FN FDim2");
        Item.TestField("BET FN FDim3", TempPurchaseLine."BET FN FDim3");
        Item.TestField("BET FN FDim4", TempPurchaseLine."BET FN FDim4");
        Item.TestField("BET FN FDim5", TempPurchaseLine."BET FN FDim5");
        Item.TestField("BET FN FDim6", TempPurchaseLine."BET FN FDim6");
        Item.TestField("BET FN FDim7", TempPurchaseLine."BET FN FDim7");
        Item.TestField("BET FN FDim8", TempPurchaseLine."BET FN FDim8");
        Item.TestField("BET FN FDim9", TempPurchaseLine."BET FN FDim9");
        Item.TestField("BET FN FDim10", TempPurchaseLine."BET FN FDim10");

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.SetRange("Colour Code", TempPurchaseLine."BET FN Colour");
        Assert.RecordIsNotEmpty(BETFNColoursAssigned);
    end;

    [Test]
    procedure CreateItemsFromOrderUseNewSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine. Use new price list for the created sales price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseExistingSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
        NullGuid: Guid;
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine. Use existing price list for the created sales price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item without prices
        BETFNCreateItemsFromOrder.SetSkipPriceCreation(true);
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [GIVEN] Create Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '',
            Enum::"Price Source Group"::Customer,
            Enum::"Price Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Enum::"Price Type"::Sale,
            '', // always LCY
            0D,
            0D,
            Enum::"Price Status"::Draft,
            Enum::"Price Amount Type"::Price,
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Execute CreatePrices() for item creation
        BETFNCreateItemsFromOrder.CreatePrices(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Price list line must be added to the existing price list header
        PriceListLine.FindLast();
        Assert.AreEqual(PriceListHeader.Code, PriceListLine."Price List Code", 'Price list codes not matching');
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseDefaultSalesPriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine. Use default price list for the created sales price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in default price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("BET FN Suggested Retail Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetFilter("Currency Code", ''); // -> always LCY
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemFromOrderWithPredefinedItemNo()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        Item: Record Item;
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        ItemNo: Code[20];
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine. Use predefined item no. 
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [GIVEN] Create purchase line with fixed item no
        ItemNo := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("No."), Database::"Purchase Line");
        TempPurchaseLine."No." := ItemNo;

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Item must exist
        Item.Get(ItemNo);

        // [THEN] Sales Prices must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", BETFNHelpersSetup.GetRetailPriceGroup());
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange("Asset No.", ItemNo);
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", 0D);
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Unit Price", TempPurchaseLine."BET FN Gross Sales Price LCY");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        Assert.RecordCount(PriceListLine, 1);

        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseDefaultPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper CreateItemFromOrderLine. Use default price list for the created sales price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Setup default sales price list header
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in default price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseNewPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        ItemCategory: Record "Item Category";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use default price list for the created sales price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"New Price List");

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Price list line in new price list header must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListHeader.Status); // default price list is always active
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] New price list header must exist.
        PriceListLine.FindFirst();
        PriceListHeader.Get(PriceListLine."Price List Code");
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateItemsFromOrderUseExistingPurchasePriceListHeader()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNSeason: Record "BET FN Season";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ItemCategory: Record "Item Category";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        VendorItemNo: Code[50];
        BETFNGrossSalesPriceLCY: Decimal;
        BETFNLabelPriceLCY: Decimal;
        DirectUnitCost: Decimal;
        UnitCostLCY: Decimal;
        ItemDescription: Text[100];
        NullGuid: Guid;
    begin
        // [SCENARIO] Create an item from a purchase line using the wrapper codeunit 5079300. Use existing price list for the created purch price. 
        Initialize();

        // [GIVEN] Setup Fashion Setup
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        BETFNHelpersSetup.SetItemCreationPurchasePriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Existing Price List");

        // [GIVEN] Create core data (item cagetory, size run and sizes, colour)
        CreateItemCoreData(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);

        // [GIVEN] Disable default sales price list header
        LibraryPriceCalculation.ClearDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create purchase line
        CreatePurchaseLine(
            TempPurchaseLine,
            Vendor,
            BETFNSeason,
            BETFNBrand,
            ItemCategory,
            BETFNColour,
            BETFNSizeRunsTotal
        );

        // [WHEN] Call codeunit and create item without prices
        BETFNCreateItemsFromOrder.SetSkipPriceCreation(true);
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [GIVEN] Create Price List
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '',
            Enum::"Price Source Group"::Vendor,
            Enum::"Price Source Type"::Vendor,
            TempPurchaseLine."Buy-from Vendor No.",
            Enum::"Price Type"::Purchase,
            GeneralLedgerSetup.GetCurrencyCode(TempPurchaseLine."Currency Code"),
            TempPurchaseLine."Order Date",
            0D,
            Enum::"Price Status"::Draft,
            Enum::"Price Amount Type"::Price,
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Execute CreatePrices() for item creation
        BETFNCreateItemsFromOrder.CreatePrices(TempPurchaseLine);

        // [THEN] Price list line must exist.
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source No.", TempPurchaseLine."Buy-from Vendor No.");
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", TempPurchaseLine."No.");
        PriceListLine.SetRange("Currency Code", TempPurchaseLine."Currency Code");
        PriceListLine.SetRange("Starting Date", TempPurchaseLine."Order Date");
        PriceListLine.SetRange("Ending Date", 0D);
        PriceListLine.SetRange("Direct Unit Cost", TempPurchaseLine."Direct Unit Cost");
        PriceListLine.SetRange("Unit of Measure Code", TempPurchaseLine."Unit of Measure Code");
        PriceListLine.SetRange("Minimum Quantity", 0);
        PriceListLine.SetRange(Status, PriceListLine.Status::Draft);
        PriceListLine.SetRange("Amount Type", PriceListLine."Amount Type"::Price);
        Assert.RecordIsNotEmpty(PriceListLine);

        // [THEN] Price list line must be added to the existing price list header
        PriceListLine.FindLast();
        Assert.AreEqual(PriceListHeader.Code, PriceListLine."Price List Code", 'Price list codes not matching');
        Assert.RecordCount(PriceListLine, 1);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    local procedure CreateItemCoreData(var ItemCategory: Record "Item Category"; var BETFNSizesTotal: Record "BET FN Sizes Total"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var BETFNColour: Record "BET FN Colour"; var BETFNSeason: Record "BET FN Season"; var BETFNBrand: Record "BET FN Brand")
    var
        LibInventoryItem: Codeunit "InventoryItemFactory";
    begin
        LibInventoryItem.CreateCoreDateForItem(ItemCategory, BETFNSizesTotal, BETFNSizeRunsTotal, BETFNColour, BETFNSeason, BETFNBrand);
    end;

    local procedure CreatePurchaseLine(
        var TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        BETFNSeason: Record "BET FN Season";
        BETFNBrand: Record "BET FN Brand";
        ItemCategory: Record "Item Category";
        BETFNColour: Record "BET FN Colour";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total"
    )
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
        LibraryInventory: Codeunit "Library - Inventory";
    begin
        LibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup);

        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Posting Group" := InventoryPostingGroup.Code;
        TempPurchaseLine."VAT Prod. Posting Group" := ItemCategory."BET FN Def VAT Prod Post Gr";

        TempPurchaseLine.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        TempPurchaseLine."Order Date" := WorkDate();

        TempPurchaseLine."Direct Unit Cost" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."Unit Cost (LCY)" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."BET FN Gross Sales Price LCY" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."BET FN Label Price LCY" := LibraryRandom.RandDecInRange(1, 50, 2);

        TempPurchaseLine."BET FN Ident Nos Type Enum" := TempPurchaseLine."BET FN Ident Nos Type Enum"::GTIN;
        TempPurchaseLine."Vendor Item No." := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        TempPurchaseLine."Buy-from Vendor No." := Vendor."No.";
        TempPurchaseLine."BET FN Season" := BETFNSeason.Code;

        TempPurchaseLine."Item Category Code" := ItemCategory.Code;
        TempPurchaseLine."BET FN Brand" := BETFNBrand.Code;
        TempPurchaseLine."BET FN Division" := ItemCategory."BET FN Division";
        TempPurchaseLine."BET FN Main Waregroup" := ItemCategory."BET FN Main Waregroup";

        TempPurchaseLine."BET FN Colour" := BETFNColour.Code;
        TempPurchaseLine."BET FN Colour Description" := BETFNColour.Description;
        TempPurchaseLine."BET FN Size Run" := BETFNSizeRunsTotal.Code;
        TempPurchaseLine."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";
    end;

    [Test]
    procedure CreateItemsFromOrderWithoutItemCategory()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNColour: Record "BET FN Colour";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNDivision: Record "BET FN Division";
        BETFNMainWaregroup: Record "BET FN Main Waregroup";
        BETFNSeason: Record "BET FN Season";
        BETFNSalesZone: Record "BET FN Sales Zone";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
        BETFNSizesTotal: Record "BET FN Sizes Total";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        Item: Record Item;
        TempPurchaseLine: Record "Purchase Line" temporary;
        Vendor: Record Vendor;
        InventoryPostingGroup: Record "Inventory Posting Group";
        BETFNCreateItemsFromOrder: Codeunit "BET FN Create Items From Order";
        LibInventoryItem: Codeunit "InventoryItemFactory";
        LibraryInventory: Codeunit "Library - Inventory";
    begin
        // [SCENARIO] Create an item from a purchase line when Use Item Category = false.
        // This tests the else branch where Division, Main Waregroup, Sales Zone, and Purchase Type
        // are transferred from Purchase Line to Item without Item Category validation.
        Initialize();

        // [GIVEN] Disable Item Hierarchy (Use Item Category = false)
        BETFNHelpersSetup.DisableItemHierarchy();

        // [GIVEN] Create core data (size run and sizes, colour, season, brand, division, main waregroup)
        LibInventoryItem.CreateSizeRun(BETFNSizeRunsTotal);
        LibInventoryItem.CreateSize(BETFNSizesTotal);
        BETFNSizesAssigned.Init();
        BETFNSizesAssigned.Validate("Size Run", BETFNSizeRunsTotal.Code);
        BETFNSizesAssigned.Validate(Size, BETFNSizesTotal.Code);
        BETFNSizesAssigned.Validate(Description, BETFNSizesTotal.Description);
        BETFNSizesAssigned.Insert(true);

        LibInventoryItem.CreateColour(BETFNColour);
        LibInventoryItem.CreateSeason(BETFNSeason);
        LibInventoryItem.CreateBrand(BETFNBrand);
        LibInventoryItem.CreateDivision(BETFNDivision);
        LibInventoryItem.CreateMainWaregroup(BETFNMainWaregroup, BETFNDivision);

        // [GIVEN] Create Sales Zone
        BETFNSalesZone.Init();
        BETFNSalesZone.Code := LibraryUtility.GenerateRandomCode(BETFNSalesZone.FieldNo(Code), Database::"BET FN Sales Zone");
        BETFNSalesZone.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(BETFNSalesZone.Description)), 1, MaxStrLen(BETFNSalesZone.Description));
        BETFNSalesZone.Insert(true);

        // [GIVEN] Create vendor
        PurchaseFactory.CreateVendorWithVATBusinessPostingGroup(Vendor);

        // [GIVEN] Create Inventory Posting Group
        LibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup);

        // [GIVEN] Create purchase line WITHOUT Item Category Code but WITH Division, Main Waregroup, Sales Zone, Purchase Type
        TempPurchaseLine.Init();
        TempPurchaseLine.Type := TempPurchaseLine.Type::Item;
        TempPurchaseLine."Document Type" := TempPurchaseLine."Document Type"::Order;
        TempPurchaseLine."Posting Group" := InventoryPostingGroup.Code;
        TempPurchaseLine.Description := CopyStr(LibraryRandom.RandText(MaxStrLen(TempPurchaseLine.Description)), 1, MaxStrLen(TempPurchaseLine.Description));
        TempPurchaseLine."Order Date" := WorkDate();
        TempPurchaseLine."Direct Unit Cost" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."Unit Cost (LCY)" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."BET FN Gross Sales Price LCY" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."BET FN Label Price LCY" := LibraryRandom.RandDecInRange(1, 50, 2);
        TempPurchaseLine."BET FN Ident Nos Type Enum" := TempPurchaseLine."BET FN Ident Nos Type Enum"::GTIN;
        TempPurchaseLine."Vendor Item No." := LibraryUtility.GenerateRandomCode(TempPurchaseLine.FieldNo("Vendor Item No."), Database::"Purchase Line");
        TempPurchaseLine."Buy-from Vendor No." := Vendor."No.";
        TempPurchaseLine."BET FN Season" := BETFNSeason.Code;
        TempPurchaseLine."BET FN Brand" := BETFNBrand.Code;
        TempPurchaseLine."BET FN Colour" := BETFNColour.Code;
        TempPurchaseLine."BET FN Colour Description" := BETFNColour.Description;
        TempPurchaseLine."BET FN Size Run" := BETFNSizeRunsTotal.Code;
        TempPurchaseLine."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type";
        // Key fields for Use Item Category = false scenario
        TempPurchaseLine."Item Category Code" := ''; // No item category
        TempPurchaseLine."BET FN Division" := BETFNDivision.Code;
        TempPurchaseLine."BET FN Main Waregroup" := BETFNMainWaregroup.Code;
        TempPurchaseLine."BET FN Sales Zone" := BETFNSalesZone.Code;
        TempPurchaseLine."BET FN Purchase Type" := TempPurchaseLine."BET FN Purchase Type"::"Consigned Goods";

        // [WHEN] Call codeunit and create item
        BETFNCreateItemsFromOrder.CreateItemFromOrderLine(TempPurchaseLine);

        // [THEN] Item must exist with correct field values
        Item.Get(TempPurchaseLine."No.");
        Item.TestField("Vendor No.", TempPurchaseLine."Buy-from Vendor No.");
        Item.TestField(Description, TempPurchaseLine.Description);
        // Verify the key fields for Use Item Category = false scenario
        Item.TestField("Item Category Code", '');
        Item.TestField("BET FN Division", TempPurchaseLine."BET FN Division");
        Item.TestField("BET FN Main Waregroup", TempPurchaseLine."BET FN Main Waregroup");
        Item.TestField("BET FN Sales Zone", TempPurchaseLine."BET FN Sales Zone");
        Item.TestField("BET FN Purchase Type", TempPurchaseLine."BET FN Purchase Type");
        // Verify other fields still work
        Item.TestField("BET FN Season", TempPurchaseLine."BET FN Season");
        Item.TestField("BET FN Brand", TempPurchaseLine."BET FN Brand");

        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNSizeRunsAssigned);

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.SetRange("Colour Code", TempPurchaseLine."BET FN Colour");
        Assert.RecordIsNotEmpty(BETFNColoursAssigned);

        // teardown
        BETFNHelpersSetup.EnableItemHierarchy();
    end;

    #endregion [core-data-creation]

    local procedure Initialize()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        // Lazy Setup.
        LibraryVariableStorage.Clear();
        if IsInitialized then
            exit;

        // Create default price lists
        LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer);
        LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor);

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Initialize Fashion Setup
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        IsInitialized := true;
        Commit();
    end;
}



