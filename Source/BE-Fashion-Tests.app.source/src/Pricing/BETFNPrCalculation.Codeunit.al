// [FEATURE] [fn core] [price-calculation]
codeunit 92058 "BET FN Pr Calculation"
{

    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibrarySales: Codeunit "Library - Sales";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibPricing: Codeunit "BET FN Lib Pricing";
        BETFNLibSales: Codeunit "BET FN Lib Sales";


        isInitialized: Boolean;

    #region price list
    [Test]
    procedure CheckCurrCodeFromCustPriceGroup()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Currency: Record "Currency";
        PriceListHeader: Record "Price List Header";
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if default currency code of a customer price group is copied to a sales price list header.

        Initialize();

        // [GIVEN] Create a customer price group and add the default currency code.
        LibraryERM.CreateCurrency(Currency);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup."BET FN Currency Code" := Currency.Code;
        CustomerPriceGroup.Modify();

        // [WHEN] Create a sales price list.
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, Enum::"Price Type"::Sale, Enum::"Price Source Type"::"Customer Price Group", CustomerPriceGroup.Code);

        // [THEN] Currency code of the sales price list corresponds to the default currency code.
        Assert.Equal(PriceListHeader."Currency Code", CustomerPriceGroup."BET FN Currency Code");
    end;

    [Test]
    procedure CheckCurrCodeCorrespondsToCustPriceGroup()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Currency: Record "Currency";
        Currency2: Record "Currency";
        PriceListHeader: Record "Price List Header";
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if the currency code of the price list header corresponds to the currency code of the customer price group.

        Initialize();

        // [GIVEN] Create a customer price group and add the default currency code
        LibraryERM.CreateCurrency(Currency);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup."BET FN Currency Code" := Currency.Code;
        CustomerPriceGroup.Modify();

        // [GIVEN] Create a sales price list
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, Enum::"Price Type"::Sale, Enum::"Price Source Type"::"Customer Price Group", CustomerPriceGroup.Code);

        // [WHEN] Change currency code on price list header
        // [THEN] Expect error 
        LibraryERM.CreateCurrency(Currency2);
        asserterror PriceListHeader.Validate("Currency Code", Currency2.Code);
    end;

    #endregion price list

    #region sales price calculation

    [Test]
    procedure GetSalesPrice()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        CurrentSalesPrice: Decimal;
        FoundSalesPrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetSalesPrice_FN() finds the current sales price of an item.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new sales price list for item and customer price group
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, '', true, true, false);
        BETFNLibPricing.CreateSalesPriceListForItem(
           PriceListHeader,
           PriceListLine,
           PriceListHeader."Source Type"::"Customer Price Group",
           CustomerPriceGroup.Code,
           Item."No.",
           LibraryRandom.RandDecInRange(71, 100, 2),
           LibraryRandom.RandDecInRange(71, 100, 2)
       );

        // [WHEN] Execute GetSalesPrice_FN()
        // find default price line that has been created for the item
        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", '');
        CurrentSalesPrice := PriceListLine."Unit Price";

        // use fn wrapper function GetSalesPrice_FN() to find sales price
        FoundSalesPrice := BETFNSalesPriceCalcFuncs.GetSalesPriceV16('', Item."No.", ItemVariant.Code, '', '', '', CustomerPriceGroup.Code, WorkDate());

        // [THEN] Sales price exists and has the same value
        Assert.AreEqual(FoundSalesPrice, CurrentSalesPrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetSalesPriceForItemVariant()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        CurrentSalesPrice: Decimal;
        FoundSalesPrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetSalesPrice_FN() finds the current sales price of an item variant.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new sales price list for item and customer price group
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, '', true, true, false);
        BETFNLibPricing.CreateSalesPriceListForItem(
           PriceListHeader,
           PriceListLine,
           PriceListHeader."Source Type"::"Customer Price Group",
           CustomerPriceGroup.Code,
           Item."No.",
           LibraryRandom.RandDecInRange(71, 100, 2),
           LibraryRandom.RandDecInRange(71, 100, 2)
       );

        // [GIVEN] Add variant price
        // find default price line that has been created for the item
        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", '');

        // add sales price = 10 for last item variant
        CurrentSalesPrice := 10;
        CreatePriceListLine(PriceListLine2, PriceListLine."Price List Code", PriceListLine."Price Type"::Sale, PriceListLine."Source Type"::"Customer Price Group", '', CustomerPriceGroup.Code, PriceListLine."Asset Type"::Item, Item."No.", ItemVariant.Code, CurrentSalesPrice, PriceListLine.Status::Active);

        // [WHEN] Execute GetSalesPrice_FN()
        // use fn wrapper function GetSalesPrice_FN() to find sales price
        FoundSalesPrice := BETFNSalesPriceCalcFuncs.GetSalesPriceV16('', Item."No.", ItemVariant.Code, '', '', '', CustomerPriceGroup.Code, WorkDate());

        // [THEN] Sales price exists and has the same value (10)
        Assert.AreEqual(CurrentSalesPrice, FoundSalesPrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetSalesPriceForItemVariantWithVAT()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        CurrentSalesPrice: Decimal;
        FoundSalesPrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetSalesPrice_FN() finds the current gross sales price of an item variant.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNLibPricing.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            LibraryRandom.RandDecInRange(71, 100, 2),
            LibraryRandom.RandDecInRange(71, 100, 2)
        );

        // [GIVEN] Add variant price
        // find default price line that has been created for the item
        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", '');

        // add sales price = 10 for last item variant
        CurrentSalesPrice := 10;
        CreatePriceListLine(PriceListLine2, PriceListLine."Price List Code", PriceListLine."Price Type"::Sale, PriceListLine."Source Type"::"Customer Price Group", '', CustomerPriceGroup.Code, PriceListLine."Asset Type"::Item, Item."No.", ItemVariant.Code, CurrentSalesPrice, PriceListLine.Status::Active);

        // [WHEN] Execute GetSalesPrice_FN()
        // use fn wrapper function GetSalesPrice_FN() to find sales price
        FoundSalesPrice := BETFNSalesPriceCalcFuncs.GetSalesPriceV16('', Item."No.", ItemVariant.Code, '', '', '', CustomerPriceGroup.Code, WorkDate());

        // [THEN] Sales price exists and has the same value (10)
        Assert.AreEqual(CurrentSalesPrice, FoundSalesPrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetGrossSalesPriceForLocation()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNLibPricing: Codeunit "BET FN Lib Pricing";
        CurrentSalesPrice: Decimal;
        FoundSalesPrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetGrossSalesPriceForLocation_FN() finds the current sales price of an item.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNLibPricing.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            LibraryRandom.RandDecInRange(71, 100, 2),
            LibraryRandom.RandDecInRange(71, 100, 2)
        );

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create new price list for item and customer price group
        CurrentSalesPrice := 10;
        BETFNLibPricing.CreateSalesPriceListForItem(PriceListHeader, PriceListLine, PriceListHeader."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", CurrentSalesPrice, CurrentSalesPrice);

        // [WHEN] Execute GetGrossSalesPriceForLocation_FN()
        // use fn wrapper function GetGrossSalesPriceForLocation_FN() to find sales price
        FoundSalesPrice := BETFNSalesPriceCalcFuncs.GetGrossSalesPriceForLocation_FN(Enum::"Sales Line Type"::Item, Item."No.", ItemVariant.Code, Location.Code, Item."Base Unit of Measure", WorkDate());

        // [THEN] Sales price exists and has the same value
        Assert.AreEqual(CurrentSalesPrice, FoundSalesPrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    #endregion sales price calculation

    #region purchase price calculation

    [Test]
    procedure GetPurchasePrice()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetPurchasePriceV16() finds the current purchase price of an item.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [WHEN] Execute GetPurchasePrice_FN()
        BETFNPurchasePrCalcFuncs.GetPurchPrice_FN(PurchaseLine, Item."Vendor No.", Item."No.", ItemVariant, '', WorkDate(), Item."Base Unit of Measure", '');

        // [THEN] Sales price exists and has the same value
        Assert.AreEqual(Item."Unit Cost", PurchaseLine."Direct Unit Cost", 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetPurchasePriceForItemVariant()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
        FoundPurchasePrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if GetPurchasePriceV16() finds the current purchase price of an item variant.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Add variant price 1.99
        CreatePriceListLine(PriceListLine2, PriceListHeader.Code, PriceListHeader."Price Type", PriceListLine."Source Type"::"All Vendors", '', '', PriceListLine."Asset Type"::Item, Item."No.", ItemVariant.Code, 1.99, PriceListLine.Status::Active);

        // [WHEN] Execute GetPurchasePrice_FN()
        // use fn wrapper function GetPurchasePrice_FN() to find purchase price
        FoundPurchasePrice := BETFNPurchasePrCalcFuncs.GetPurchasePriceV16(Item."Vendor No.", Item."No.", ItemVariant.Code, '', WorkDate(), Item."Base Unit of Measure", '');

        // [THEN] Sales price exists and has the same value (10)
        Assert.AreEqual(1.99, FoundPurchasePrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetPurchasePriceWithSurchargesForAllVendor()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
        FoundPurchasePrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if surcharges will be added to the purchase price. Do not speficy a specific vendor.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Add variant price 10
        CreatePriceListLine(PriceListLine2, PriceListHeader.Code, PriceListHeader."Price Type", PriceListLine."Source Type"::"All Vendors", '', '', PriceListLine."Asset Type"::Item, Item."No.", ItemVariant.Code, 10, PriceListLine.Status::Active);

        // [GIVEN] Add 10% surcharge
        AddSurcharge(Item."Vendor No.", ItemVariant."BET FN Size Run", ItemVariant."BET FN Size", 10);

        // [WHEN] Execute GetPurchasePrice_FN()
        // use fn wrapper function GetPurchasePrice_FN() to find purchase price
        FoundPurchasePrice := BETFNPurchasePrCalcFuncs.GetPurchasePriceV16(Item."Vendor No.", Item."No.", ItemVariant.Code, '', WorkDate(), Item."Base Unit of Measure", '');

        // [THEN] Purchase price must be 11 (10 + 10%)
        Assert.AreEqual(10 + 10 * 0.1, FoundPurchasePrice, 'surcharge not added');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure GetPurchasePriceWithSurcharges()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        PriceListLine2: Record "Price List Line";
        Vendor: Record Vendor;
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
        FoundPurchasePrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if surcharges will be added to the purchase price.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Purchase, Enum::"Price Source Group"::Vendor));

        // [GIVEN] Create Item.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());

        // [GIVEN] Add variant price 10
        CreatePriceListLine(PriceListLine2, PriceListHeader.Code, PriceListHeader."Price Type", PriceListLine."Source Type"::"All Vendors", '', '', PriceListLine."Asset Type"::Item, Item."No.", ItemVariant.Code, 10, PriceListLine.Status::Active);

        // [GIVEN] Add 10% surcharge
        AddSurcharge(Vendor."No.", ItemVariant."BET FN Size Run", ItemVariant."BET FN Size", 10);

        // [WHEN] Execute GetPurchasePrice_FN()
        // use fn wrapper function GetPurchasePrice_FN() to find purchase price
        FoundPurchasePrice := BETFNPurchasePrCalcFuncs.GetPurchasePriceV16(Vendor."No.", Item."No.", ItemVariant.Code, '', WorkDate(), Item."Base Unit of Measure", '');

        // [THEN] Purchase price must be 11 (10 + 10%)
        Assert.AreEqual(10 + 10 * 0.1, FoundPurchasePrice, 'surcharge not added');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CheckTotalDiscountForPurchaseOrderV16()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        Discount: Decimal;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Create purchase order, add total discount, update unit prices and check if discount is kept.
        // related test: CheckWholeDiscountForSalesReturnOrderV16

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [WHEN] Create purchase order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [GIVEN] Add 10% total discount on purchase header.
        Discount := 10.0;
        PurchaseHeader.Validate("BET FN Total Discount Pctg", Discount);
        PurchaseHeader.Modify(true);

        // [WHEN] Call UpdateDirectUnitCost() to trigger "Line Discount %"-modification.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.UpdateDirectUnitCost(0);
#pragma warning disable AA0214
            PurchaseLine.Modify(true);
#pragma warning restore AA0214
        until PurchaseLine.Next() = 0;

        // [THEN] Purchase lines still have 10% line discount.
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            PurchaseLine.TestField("Line Discount %", Discount);
        until PurchaseLine.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    #endregion purchase price calculation

    #region Pricelist

    [Test]
    procedure CreatePriceListHeader()
    var
        PriceListHeader: Record "Price List Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
    begin
        // [FEATURE] [price-calculation] [helpers]
        // [SCENARIO] Check generic helper function: CreatePriceListHeader().
        // [SCENARIO] Create a new price list header for customer price group.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Get existing customer price group
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);


        // [WHEN] Create a new sales price list header with generic helper function
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                '', // Description
                                                PriceListHeader."Source Group"::Customer, // SourceGroup
                                                PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                                CustomerPriceGroup.Code, // SourceNo
                                                PriceListHeader."Price Type"::Sale, // PriceType
                                                CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                                WorkDate(), // StartingDate
                                                WorkDate(), // EndingDate
                                                PriceListHeader.Status::Active, // PriceStatus
                                                PriceListHeader."Amount Type"::Price, //PriceAmountType
                                                false,
                                                Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                                 '', // BET FN Source No
                                                0, // BET FN Source Line No
                                                NullGuid, // BET FN Source ID
                                                false);

        // [THEN] Price list header exists
        PriceListHeader.Reset();
        PriceListHeader.SetRange("Source Group", PriceListHeader."Source Group"::Customer);
        PriceListHeader.SetRange("Source Type", PriceListHeader."Source Type"::"Customer Price Group");
        PriceListHeader.SetRange("Source No.", CustomerPriceGroup.Code);
        PriceListHeader.SetRange("Price Type", PriceListHeader."Price Type"::Sale);
        PriceListHeader.SetRange("Currency Code", CustomerPriceGroup."BET FN Currency Code");
        PriceListHeader.SetRange("Starting Date", WorkDate());
        PriceListHeader.SetRange("Ending Date", WorkDate());
        PriceListHeader.SetRange(Status, PriceListHeader.Status::Active);
        PriceListHeader.SetRange("Amount Type", PriceListHeader."Amount Type");
        PriceListHeader.SetRange("Parent Source No.", '');
        Assert.RecordIsNotEmpty(PriceListHeader);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePurchPriceListHeader()
    var
        PriceListHeader: Record "Price List Header";
        Vendor: Record Vendor;
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        EndingDate: Date;
        NullGuid: Guid;
    begin
        // [FEATURE] [price-calculation] [helpers]
        // [SCENARIO] Check generic helper function: CreatePriceListHeader().
        // [SCENARIO] Create a new price list header for purchase prices with status = draft and amount type = discount.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Create vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());
        EndingDate := CalcDate('<+7d>', WorkDate());

        // [WHEN] Create a new purchase price list for vendor with generic helper function
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                '', // Description
                                                PriceListHeader."Source Group"::Vendor, // SourceGroup
                                                PriceListHeader."Source Type"::Vendor, // SourceType
                                                Vendor."No.", // SourceNo
                                                PriceListHeader."Price Type"::Purchase, // PriceType
                                                '', // CurrencyCode
                                                WorkDate(), // StartingDate
                                                EndingDate, // EndingDate
                                                PriceListHeader.Status::Draft, // PriceStatus
                                                PriceListHeader."Amount Type"::Price, //PriceAmountType
                                                false,
                                                Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                                '', // BET FN Source No
                                                0, // BET FN Source Line No
                                                NullGuid, // BET FN Source ID
                                                false);

        // [THEN] Price list header exists
        PriceListHeader.Reset();
        PriceListHeader.SetRange("Source Group", PriceListHeader."Source Group"::Vendor);
        PriceListHeader.SetRange("Source Type", PriceListHeader."Source Type"::Vendor);
        PriceListHeader.SetRange("Source No.", Vendor."No.");
        PriceListHeader.SetRange("Price Type", PriceListHeader."Price Type"::Purchase);
        PriceListHeader.SetRange("Currency Code", '');
        PriceListHeader.SetRange("Starting Date", WorkDate());
        PriceListHeader.SetRange("Ending Date", EndingDate);
        PriceListHeader.SetRange(Status, PriceListHeader.Status::Draft);
        PriceListHeader.SetRange("Amount Type", PriceListHeader."Amount Type");
        PriceListHeader.SetRange("Parent Source No.", '');
        Assert.RecordIsNotEmpty(PriceListHeader);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePriceListLine()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
        NullGuid: Guid;
    begin
        // [FEATURE] [price-calculation] [helpers]
        // [SCENARIO] Check generic helper function: CreatePriceListLine().
        // [SCENARIO] Create a new price list header and add a line.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Create item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new sales price list header with generic helper function
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);

        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
                                                '', // Description
                                                PriceListHeader."Source Group"::Customer, // SourceGroup
                                                PriceListHeader."Source Type"::"Customer Price Group", // SourceType
                                                CustomerPriceGroup.Code, // SourceNo
                                                PriceListHeader."Price Type"::Sale, // PriceType
                                                CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
                                                WorkDate(), // StartingDate
                                                WorkDate(), // EndingDate
                                                PriceListHeader.Status::Active, // PriceStatus
                                                PriceListHeader."Amount Type"::Price, //PriceAmountType
                                                false, // Allow updating default
                                                Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                                '', // BET FN Source No
                                                0, // BET FN Source Line No
                                                NullGuid, // BET FN Source ID
                                                false);

        // [WHEN] Create price list line
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        10, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        '', // Unit of Measure Code
        10, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // [THEN] Price Line exists
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Source Type", PriceListHeader."Source Type");
        PriceListLine.SetRange("Source No.", PriceListHeader."Source No.");
        PriceListLine.SetRange("Price Type", PriceListHeader."Price Type");
        PriceListLine.SetRange("Currency Code", PriceListHeader."Currency Code");
        PriceListLine.SetRange("Starting Date", PriceListHeader."Starting Date");
        PriceListLine.SetRange("Ending Date", PriceListHeader."Ending Date");
        PriceListLine.SetRange(Status, PriceListHeader.Status);
        PriceListLine.SetRange("Amount Type", PriceListHeader."Amount Type");
        PriceListLine.SetRange("Parent Source No.", '');
        PriceListLine.SetRange("Unit Price", 10);
        PriceListLine.SetRange("Line Discount %", 0);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreateSuggestedRetailPrice()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
        NullGuid: Guid;
    begin
        // [FEATURE] [price-calculation] [helpers]
        // [SCENARIO] Check generic helper function: CreatePriceListLine().
        // [SCENARIO] Create a new price list header and add a line with a suggested retail price.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Create item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new sales price list header with generic helper function
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);

        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '', // Description
            PriceListHeader."Source Group"::Customer, // SourceGroup
            PriceListHeader."Source Type"::"Customer Price Group", // SourceType
            CustomerPriceGroup.Code, // SourceNo
            PriceListHeader."Price Type"::Sale, // PriceType
            CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
            WorkDate(), // StartingDate
            WorkDate(), // EndingDate
            PriceListHeader.Status::Active, // PriceStatus
            PriceListHeader."Amount Type"::Price, //PriceAmountType
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Create price list line
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        10, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        '', // Unit of Measure Code
        20, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // [THEN] Price Line exists
        PriceListLine.Reset();
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Source Type", PriceListHeader."Source Type");
        PriceListLine.SetRange("Source No.", PriceListHeader."Source No.");
        PriceListLine.SetRange("Price Type", PriceListHeader."Price Type");
        PriceListLine.SetRange("Currency Code", PriceListHeader."Currency Code");
        PriceListLine.SetRange("Starting Date", PriceListHeader."Starting Date");
        PriceListLine.SetRange("Ending Date", PriceListHeader."Ending Date");
        PriceListLine.SetRange(Status, PriceListHeader.Status);
        PriceListLine.SetRange("Amount Type", PriceListHeader."Amount Type");
        PriceListLine.SetRange("Parent Source No.", '');
        PriceListLine.SetRange("Unit Price", 10);
        PriceListLine.SetRange("BET FN Suggested Retail Price", 20);
        PriceListLine.SetRange("Line Discount %", 0);
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePurchasePriceListLine()
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        EndingDate: Date;
        NextLineNo: Integer;
        NullGuid: Guid;
    begin
        // [FEATURE] [price-calculation] [helpers]
        // [SCENARIO] Check generic helper function: CreatePriceListHeader().
        // [SCENARIO] Create a new price list header for purchase prices with status = draft and amount type = discount. Add additional line.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [GIVEN] Create vendor
        Vendor.Get(BETFNLibraryPurchase.CreateVendorNo());

        // [GIVEN] Create item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new purchase price list for vendor with generic helper function
        EndingDate := CalcDate('<+7d>', WorkDate());
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '', // Description
            PriceListHeader."Source Group"::Vendor, // SourceGroup
            PriceListHeader."Source Type"::Vendor, // SourceType
            Vendor."No.", // SourceNo
            PriceListHeader."Price Type"::Purchase, // PriceType
            '', // CurrencyCode
            WorkDate(), // StartingDate
            EndingDate, // EndingDate
            PriceListHeader.Status::Draft, // PriceStatus
            PriceListHeader."Amount Type"::Any, //PriceAmountType
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );

        // [WHEN] Create price list line
        NextLineNo := 20000;
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine, // PriceListLine
            NextLineNo, // LineNo
            PriceListHeader.Code, // PriceListCode
            PriceListHeader."Price Type", // PriceType
            PriceListHeader."Source Type", // SourceType
            PriceListHeader."Parent Source No.", // ParentSourceNo
            PriceListHeader."Source No.", // SourceNo
            PriceListHeader."Amount Type", // AmountType
            PriceListLine."Asset Type"::Item, // AssetType
            Item."No.", // AssetNo
            ItemVariant.Code, // VariantCode
            PriceListHeader."Starting Date", // StartingDate
            PriceListHeader."Ending Date", // EndingDate 
            10, // LineValue (Unit Price)
            10,  // DiscountValue (Line Discount)
            PriceListHeader.Status,
            '', // Currency Code
            '',
            10,
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid // BET FN Source ID
        );

        // [THEN] Price Line exists
        PriceListLine.Reset();
        PriceListLine.SetRange("Line No.", 20000);
        PriceListLine.SetRange("Price List Code", PriceListHeader.Code);
        PriceListLine.SetRange("Source Type", PriceListHeader."Source Type");
        PriceListLine.SetRange("Source No.", PriceListHeader."Source No.");
        PriceListLine.SetRange("Price Type", PriceListHeader."Price Type");
        PriceListLine.SetRange("Currency Code", PriceListHeader."Currency Code");
        PriceListLine.SetRange("Starting Date", PriceListHeader."Starting Date");
        PriceListLine.SetRange("Ending Date", PriceListHeader."Ending Date");
        PriceListLine.SetRange(Status, PriceListHeader.Status);
        PriceListLine.SetRange("Amount Type", PriceListHeader."Amount Type");
        PriceListLine.SetRange("Parent Source No.", '');
        PriceListLine.SetRange("Direct Unit Cost", 10);
        PriceListLine.SetRange("Line Discount %", 10);
        PriceListLine.SetRange("Unit of Measure Code", PriceListLine."Unit of Measure Code");
        Assert.RecordIsNotEmpty(PriceListLine);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CheckSuggestedRetailPriceOnSalesLine()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        SalesLine: Record "Sales Line";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        PriceListHeader: Record "Price List Header";
        CurrentSuggestedRetailPrice: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if suggested retail price is transfered from price list line to sales line.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create a new sales price list header
        BETFNLibSales.CreateCustomerPriceGroup(CustomerPriceGroup, '', true, true, false);
        BETFNLibPricing.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            LibraryRandom.RandDecInRange(51, 70, 2),
            LibraryRandom.RandDecInRange(51, 70, 2)
        );

        // [WHEN] Execute GetSalesPrice_FN()
        // find default price line that has been created for the item
        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", '');
        CurrentSuggestedRetailPrice := PriceListLine."BET FN Suggested Retail Price";

        // use fn wrapper function GetSalesPrice_FN() to find sales price
        BETFNSalesPriceCalcFuncs.GetSalesPrice_FN(SalesLine, '', Item."No.", ItemVariant, '', '', '', CustomerPriceGroup.Code, WorkDate());

        // [THEN] Sales price exists and has the same value
        Assert.AreEqual(SalesLine."BET FN Suggested Retail Price", CurrentSuggestedRetailPrice, 'prices not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CheckSalesPricePerShipmentDateV16()
    var
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        PriceListLine2: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLibPricing: Codeunit "BET FN Lib Pricing";
        CustomerNo: Code[20];
        FirstSalesPrice: Decimal;
        SecondSalesPrice: Decimal;
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        BETFNHelpersSetup.EnableSalesPricePerShipmentDate();

        // [GIVEN] Create item with 2 sales prices for same customer price group. 1st starts today and end today+6d, 2nd starts in today+7d.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        // create first sales price with ending date --> not valid on current work date/document date
        FirstSalesPrice := 10;
        BETFNLibPricing.CreateSalesPriceListForItem(PriceListHeader, PriceListLine2, PriceListHeader."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", FirstSalesPrice, FirstSalesPrice, 0D, CALCDATE('<+6d>', WorkDate()));

        // create second sales price with starting date --> valid on shipment date
        SecondSalesPrice := 20;
        BETFNLibPricing.CreateSalesPriceListForItem(PriceListHeader, PriceListLine2, PriceListHeader."Source Type"::"Customer Price Group", CustomerPriceGroup.Code, Item."No.", SecondSalesPrice, SecondSalesPrice, CALCDATE('<+7d>', WorkDate()), 0D);

        // [GIVEN] Create Customer with same customer price group as sales prices
        CustomerNo := BETFNLibrarySales.CreateCustomerNo();
        Customer.Get(CustomerNo);
        Customer.Validate("Customer Price Group", CustomerPriceGroup.Code);
        Customer.Modify();

        // [WHEN] Create sales order with 2 sales lines. 1st line shipment date today, 2nd shipment date today
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, CustomerNo);

        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.Validate("Shipment Date", WorkDate()); // Workdate
        SalesLine.Modify();

        LibrarySales.CreateSalesLine(SalesLine2, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine2.Validate("Shipment Date", CALCDATE('<+7d>', WorkDate())); // +7
        SalesLine2.Modify();

        // [THEN] 1st sales line must have sales line with sales price starting today
        SalesLine.TestField("Unit Price", FirstSalesPrice);

        // [THEN] 2nd sales line must have sales line with sales price starting today +7d
        SalesLine2.TestField("Unit Price", SecondSalesPrice);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableSalesPricePerShipmentDate();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CheckWholeDiscountForSalesReturnOrderV16()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Discount: Decimal;
    begin
        // [FEATURE] [Return]
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount is kept.
        // related test: CheckTotalDiscountForPurchaseOrderV16

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Add 10% whole discount on sales header.
        Discount := 10.0;
        SalesHeader.Validate("BET FN Whole Discount Pctg", Discount);
        SalesHeader.Modify(true);

        // [GIVEN] Sales lines have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("Line Discount %", Discount);
        until SalesLine.Next() = 0;

        // [WHEN] Call UpdateUnitPrice() to trigger "Line Discount %"-modification.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.UpdateUnitPrice(0);
#pragma warning disable AA0214
            SalesLine.Modify(true);
#pragma warning restore AA0214
        until SalesLine.Next() = 0;

        // [THEN] Sales lines still have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("Line Discount %", Discount);
        until SalesLine.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;
    #endregion 

    #region helper

    /// <summary>
    /// Find the first active sale price list line for the given parameters.
    /// </summary>
    /// <param name="PriceListLine"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="ItemNo"></param>
    /// <param name="VariantCode"></param>
    local procedure FindFirstActiveSalesPriceForItem(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; SourceType: Enum "Price Source Type"; SourceNo: code[20]; ItemNo: Code[20]; VariantCode: Code[20]);
    begin
        FindFirstPriceLine(PriceListLine, CurrencyCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, VariantCode, PriceListLine.Status::Active);
    end;

    /// <summary>
    /// Find the first price list line for the given parameters.
    /// </summary>
    /// <param name="PriceListLine"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="PriceAssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="VariantCode"></param>
    /// <param name="PriceStatus"></param>
    local procedure FindFirstPriceLine(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[20]; PriceStatus: Enum "Price Status")
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceType);
        PriceListLine.SetRange(Status, PriceStatus);
        PriceListLine.SetRange("Asset Type", PriceAssetType);
        PriceListLine.SetRange("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.SetRange("Source Type", SourceType);
        PriceListLine.SetRange("Source No.", SourceNo);
        if CurrencyCode <> '' then
            PriceListLine.SetRange("Currency Code", CurrencyCode);
        PriceListLine.FindFirst();
    end;

    /// <summary>
    /// Create a price list line for the given params.
    /// </summary>
    /// <param name="PriceListLine"></param>
    /// <param name="PriceListCode"></param>
    /// <param name="PriceType"></param>
    /// <param name="SourceType"></param>
    /// <param name="ParentSourceNo"></param>
    /// <param name="SourceNo"></param>
    /// <param name="AssetType"></param>
    /// <param name="AssetNo"></param>
    /// <param name="UnitPrice"></param>
    local procedure CreatePriceListLine(var PriceListLine: Record "Price List Line"; PriceListCode: Code[20]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; ParentSourceNo: Code[20]; SourceNo: Code[20]; AssetType: enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[10]; UnitPrice: Decimal; Status: Enum "Price Status")
    begin
        PriceListLine.Init();
        PriceListLine."Line No." := 0;
        PriceListLine."Price List Code" := PriceListCode;
        PriceListLine."Price Type" := PriceType;
        PriceListLine.Validate("Source Type", SourceType);
        PriceListLine.Validate("Parent Source No.", ParentSourceNo);
        PriceListLine.Validate("Source No.", SourceNo);
        PriceListLine.Validate("Asset Type", AssetType);
        PriceListLine.Validate("Asset No.", AssetNo);
        if VariantCode <> '' then
            PriceListLine.Validate("Variant Code", VariantCode);
        PriceListLine.Validate("Amount Type", PriceListLine."Amount Type"::Price);
        case PriceType of
            PriceType::Sale:
                PriceListLine.Validate("Unit Price", UnitPrice);
            PriceType::Purchase:
                PriceListLine.Validate("Direct Unit Cost", UnitPrice);
        end;
        PriceListLine.Status := Status;
        PriceListLine.Insert(true);
    end;

    local procedure AddSurcharge(VendorNo: Code[20]; SizeRunCode: Code[10]; SizeCode: Code[10]; OversizeChargePrct: Decimal)
    var
        BETFNVendorOversizes: Record "BET FN Vendor Oversizes";
    begin
        BETFNVendorOversizes.Init();
        BETFNVendorOversizes."Vendor No." := VendorNo;
        BETFNVendorOversizes."Size Run" := SizeRunCode;
        BETFNVendorOversizes.Size := SizeCode;
        BETFNVendorOversizes."Oversize Charge %" := OversizeChargePrct;
        BETFNVendorOversizes.Insert();
    end;

    #endregion helper

    local procedure FillPriceListNos()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        JobsSetup: Record "Jobs Setup";
    begin
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.Validate("Price List Nos.", LibraryERM.CreateNoSeriesCode('SAL'));
        SalesReceivablesSetup.Modify();

        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.Validate("Price List Nos.", LibraryERM.CreateNoSeriesCode('PUR'));
        PurchasesPayablesSetup.Modify();

        JobsSetup.Get();
        JobsSetup.Validate("Price List Nos.", LibraryERM.CreateNoSeriesCode('JOB'));
        JobsSetup.Modify();
    end;

    procedure SetAllowEditingActivePrice(PriceType: Enum "Price Type"): Boolean;
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        case PriceType of
            "Price Type"::Sale:
                begin
                    SalesReceivablesSetup.Get();
                    SalesReceivablesSetup."Allow Editing Active Price" := true;
                    SalesReceivablesSetup.Modify();
                end;
            "Price Type"::Purchase:
                begin
                    PurchasesPayablesSetup.Get();
                    PurchasesPayablesSetup."Allow Editing Active Price" := true;
                    PurchasesPayablesSetup.Modify();
                end;
        end;
    end;

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        SetAllowEditingActivePrice(Enum::"Price Type"::Purchase);
        SetAllowEditingActivePrice(Enum::"Price Type"::Sale);

        // FN Preisfindung aktivieren
        // LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        // Nummernserien
        FillPriceListNos();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;
}
