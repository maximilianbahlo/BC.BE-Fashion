codeunit 92022 "FN Price Management"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [PREV]
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryResource: Codeunit "Library - Resource";
        LibraryUtility_GC: Codeunit "Library - Utility";
        isInitialized: Boolean;

    [Test]
    procedure CreatePriceManagementForOneItem()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new item and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Perform Reduction", true);
        PriceManagementLine_LT.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPrice(SalesPrice_LT, Item_LT, ItemVariant_LT, PriceManagement_LT."Customer Price Group");

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.FindLast();
        PriceManagementLine_LT.TestField("Curr. Gross Sales Price (LCY)", SalesPrice_LT."Unit Price");
    end;

    [Test]
    procedure CreatePriceManagementForOneItemWithVariants()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemVariant2_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Perform Reduction", true);
        PriceManagementLine_LT.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPrice(SalesPrice_LT, Item_LT, ItemVariant2_LT, PriceManagement_LT."Customer Price Group");

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.FindLast();
        PriceManagementLine_LT.TestField("Curr. Gross Sales Price (LCY)", SalesPrice_LT."Unit Price");
        PriceManagementLine_LT.TestField("Variant Prices Exist", false);
    end;

    [Test]
    procedure CreatePriceManagementAndCheckDetailLines()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemVariant2_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants and check detail lines
        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price mgt line
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Perform Reduction", true);
        PriceManagementLine_LT.Modify(true);

        // [THEN] Detail lines must be created
        FindFirstSalesPrice(SalesPrice_LT, Item_LT, ItemVariant2_LT, PriceManagement_LT."Customer Price Group");

        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        repeat
            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PriceManagementDetailLine_LT.FindFirst();
            PriceManagementDetailLine_LT.TestField("Curr. Gross Sales Price (LCY)", SalesPrice_LT."Unit Price");
            PriceManagementDetailLine_LT.TestField("Colour Code", ItemVariant_LT.Colour);
            PriceManagementDetailLine_LT.TestField("Customer Price Group", PriceManagement_LT."Customer Price Group");
            // PriceManagementDetailLine_LT.TestField("EAN-Code"); Feld ist nie gefüllt
            PriceManagementDetailLine_LT.TestField("Item Category Code", Item_LT."Item Category Code");
            PriceManagementDetailLine_LT.TestField("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.TestField(Season, Item_LT.Season);
            PriceManagementDetailLine_LT.TestField("Size Code", ItemVariant_LT.Size);
            PriceManagementDetailLine_LT.TestField("Size Run", ItemVariant_LT."Size Run");
            PriceManagementDetailLine_LT.TestField("Vendor Item No.", Item_LT."Vendor Item No.");
            PriceManagementDetailLine_LT.TestField("Vendor No.", Item_LT."Vendor No.");
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    procedure CreatePriceManagementWithVariantPrices()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants that have different sales prices

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Perform Reduction", true);
        PriceManagementLine_LT.Modify(true);

        // [THEN] Line must contain current sales price and marked with "Variant Prices Exist"
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.FindLast();
        PriceManagementLine_LT.TestField("Variant Prices Exist", true);

        // [THEN] Detail lines must contain variant prices
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        repeat
            // find unit price
            SalesPrice_LT.Reset();
            SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
            SalesPrice_LT.SetRange("Sales Code", PriceManagement_LT."Customer Price Group");
            SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
            SalesPrice_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            SalesPrice_LT.FindFirst();

            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PriceManagementDetailLine_LT.FindFirst();
            Assert_GC.AreNearlyEqual(SalesPrice_LT."Unit Price", PriceManagementDetailLine_LT."Curr. Gross Sales Price (LCY)", 0.0001, 'Unit Price differs');
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    procedure ReduceByPercentageWithoutRoundedPricesTable()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Do not use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");

        // [WHEN] Reduce sales price by 10%
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT."Use Rounded Prices Table" := false;
        PriceManagementLine_LT.Validate(Value, 10); // 10%
        PriceManagementLine_LT.Modify(true);

        // [THEN] Detail lines must contain new gross sales price reduced by 10%
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        repeat
            FindFirstSalesPrice(SalesPrice_LT, Item_LT, ItemVariant_LT, PriceManagement_LT."Customer Price Group");

            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PriceManagementDetailLine_LT.FindFirst();
            Assert_GC.AreNearlyEqual(PriceManagementDetailLine_LT."Curr. Gross Sales Price (LCY)" * 0.9, PriceManagementDetailLine_LT."New Gross Sales Price (LCY)", 0.01, 'New Gross Sales Price differs');
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    procedure ReduceByPercentageWithRoundedPricesTable()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        ReducedSalesPrice: Decimal;
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");

        // [WHEN] Reduce sales price by 10%
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT.Validate(Value, 10); // 10%
        PriceManagementLine_LT.Modify(true);

        // [THEN] Detail lines must contain new rounded gross sales price found in rounded prices table.
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        repeat
            FindFirstSalesPrice(SalesPrice_LT, Item_LT, ItemVariant_LT, PriceManagement_LT."Customer Price Group");

            ReducedSalesPrice := SalesPrice_LT."Unit Price" * ((100 - 10) / 100); // 10%

            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PriceManagementDetailLine_LT.FindFirst();
            Assert_GC.AreEqual(GetRoundedPrice(ReducedSalesPrice, PriceManagementDetailLine_LT), PriceManagementDetailLine_LT."New Gross Sales Price (LCY)", 'New rounded Gross Sales Price differs');
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish')]
    procedure CreatePriceManagementForOneItemAndRelease()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item and release. Check created price items.

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management and reduce sales price by 10%
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT.Validate(Value, 10); // 10%
        PriceManagementLine_LT.Modify(true);

        // [WHEN] Release price management
        FinishAndReleasePriceMgt(PriceManagement_LT);

        // [THEN] New Sales prices must be created
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        ItemVariant_LT.FindSet();
        repeat
            PriceManagementDetailLine_LT.Reset();
            PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PriceManagementDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PriceManagementDetailLine_LT.FindFirst();

            // check old price
            SalesPrice.Reset();
            SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
            SalesPrice.SetRange("Sales Code", PriceManagement_LT."Customer Price Group");
            SalesPrice.SetRange("Item No.", Item_LT."No.");
            SalesPrice.SetRange("Variant Code", ItemVariant_LT.Code);
            SalesPrice.SetRange("Ending Date", CalcDate('<-1D>', PriceManagementDetailLine_LT."Reduction Date"));

            // check new price
            SalesPrice.Reset();
            SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
            SalesPrice.SetRange("Sales Code", PriceManagement_LT."Customer Price Group");
            SalesPrice.SetRange("Item No.", Item_LT."No.");
            SalesPrice.SetRange("Variant Code", ItemVariant_LT.Code);
            SalesPrice.SetRange("Unit Price", PriceManagementDetailLine_LT."New Gross Sales Price (LCY)"); // rounding issues may occur
            SalesPrice.FindFirst();
            SalesPrice.TestField("Starting Date", PriceManagementDetailLine_LT."Reduction Date");
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagement()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        PostedPriceManagement_LT: Record "Posted Price Management";
        PostedPriceManagementLine_LT: Record "Posted Price Management Line";
        PstdPriceMgtDetailLine_LT: Record "Pstd. Price Mgt. Detail Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        AddStockForItem(Item_LT, 100, PriceManagement_LT."Customer Price Group");
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT.Validate(Value, 10); // 10%
        PriceManagementLine_LT.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement_LT);
        PostPriceMgt(PriceManagement_LT);

        // [THEN] Posted Document must exist
        PostedPriceManagement_LT.Reset();
        PostedPriceManagement_LT.SetRange("Source Document No.", PriceManagement_LT."No.");
        PostedPriceManagement_LT.FindFirst();

        PostedPriceManagementLine_LT.Reset();
        PostedPriceManagementLine_LT.SetRange("Document No.", PostedPriceManagement_LT."No.");
        PostedPriceManagementLine_LT.SetRange("Item No.", Item_LT."No.");
        PostedPriceManagementLine_LT.FindFirst();

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        ItemVariant_LT.FindSet();
        repeat
            PstdPriceMgtDetailLine_LT.Reset();
            PstdPriceMgtDetailLine_LT.SetRange("Document No.", PostedPriceManagement_LT."No.");
            PstdPriceMgtDetailLine_LT.SetRange("Line No.", PostedPriceManagementLine_LT."Line No.");
            PstdPriceMgtDetailLine_LT.SetRange("Item No.", Item_LT."No.");
            PstdPriceMgtDetailLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
            PstdPriceMgtDetailLine_LT.FindFirst();
            PstdPriceMgtDetailLine_LT.TestField("Curr. Gross Sales Price (LCY)");
            PstdPriceMgtDetailLine_LT.TestField("New Gross Sales Price (LCY)");
        until ItemVariant_LT.Next() = 0;
    end;

    [Test]
    procedure UpdateReductionDate()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Update reduction date on price management and check updated lines

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create price management with reduction date = workdate
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, WorkDate(), '');

        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");

        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");

        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");

        // [WHEN] Update reduction date to workdate+2d
        PriceManagement_LT.Validate("Reduction Date", CalcDate('<+2d>', WorkDate()));
        PriceManagement_LT.Modify(true);

        // [THEN] Price mananagement lines should be updated with new reduction date
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementLine_LT.FindSet();
        repeat
            PriceManagementLine_LT.TestField("Reduction Date", PriceManagement_LT."Reduction Date");
        until PriceManagementLine_LT.Next() = 0;

        PriceManagementDetailLine_LT.Reset();
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagement_LT."No.");
        PriceManagementDetailLine_LT.FindSet();
        repeat
            PriceManagementDetailLine_LT.TestField("Reduction Date", PriceManagement_LT."Reduction Date");
        until PriceManagementDetailLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckPriceMgtEntries()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        PostedPriceManagement_LT: Record "Posted Price Management";
        PstdPriceMgtDetailLine_LT: Record "Pstd. Price Mgt. Detail Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        PriceManagementEntry_LT: Record "Price Management Entry";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check price management entries

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);
        AddStockForItem(Item_LT, 100, PriceManagement_LT."Customer Price Group");
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT.Validate(Value, 10); // 10%
        PriceManagementLine_LT.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement_LT);
        PostPriceMgt(PriceManagement_LT);

        // [THEN] Price management entries must exist
        PostedPriceManagement_LT.Reset();
        PostedPriceManagement_LT.SetRange("Source Document No.", PriceManagement_LT."No.");
        PostedPriceManagement_LT.FindFirst();

        PstdPriceMgtDetailLine_LT.Reset();
        PstdPriceMgtDetailLine_LT.SetRange("Document No.", PostedPriceManagement_LT."No.");
        PstdPriceMgtDetailLine_LT.FindSet();
        repeat
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange(Open, true);
            ItemLedgerEntry_LT.SetRange("Item No.", PstdPriceMgtDetailLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PstdPriceMgtDetailLine_LT."Variant Code");
            ItemLedgerEntry_LT.FindSet();
            repeat
                PriceManagementEntry_LT.Reset();
                PriceManagementEntry_LT.SetRange("Item No.", PstdPriceMgtDetailLine_LT."Item No.");
                PriceManagementEntry_LT.SetRange("Variant Code", PstdPriceMgtDetailLine_LT."Variant Code");
                PriceManagementEntry_LT.SetRange("Document No.", PstdPriceMgtDetailLine_LT."Document No.");
                PriceManagementEntry_LT.SetRange("Line No.", PstdPriceMgtDetailLine_LT."Line No.");
                PriceManagementEntry_LT.FindFirst();

                PriceManagementEntry_LT.TestField("Posting Date", PostedPriceManagement_LT."Posting Date");
                PriceManagementEntry_LT.TestField("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");
                PriceManagementEntry_LT.TestField("Item Ledger Entry Type", ItemLedgerEntry_LT."Entry Type");
                PriceManagementEntry_LT.TestField("Curr. Gross Sales Price (LCY)", PstdPriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)");
                PriceManagementEntry_LT.TestField("New Gross Sales Price (LCY)", PstdPriceMgtDetailLine_LT."New Gross Sales Price (LCY)");
                PriceManagementEntry_LT.TestField("Remaining Quantity", ItemLedgerEntry_LT."Remaining Quantity");
                PriceManagementEntry_LT.TestField("New Inventory Sales Value", PstdPriceMgtDetailLine_LT."New Gross Sales Price (LCY)" * ItemLedgerEntry_LT."Remaining Quantity");
                PriceManagementEntry_LT.TestField("Reduction Amount", (PstdPriceMgtDetailLine_LT."New Gross Sales Price (LCY)" - PstdPriceMgtDetailLine_LT."Curr. Gross Sales Price (LCY)")
                                       * ItemLedgerEntry_LT."Remaining Quantity");
                PriceManagementEntry_LT.TestField("Location Code", ItemLedgerEntry_LT."Location Code");
                PriceManagementEntry_LT.TestField("Equation Location Code", ItemLedgerEntry_LT."Equation Location Code");
            until ItemLedgerEntry_LT.next = 0;
        until PstdPriceMgtDetailLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckStockValueEntries()
    var
        PriceManagement_LT: Record "Price Management";
        PriceManagementLine_LT: Record "Price Management Line";
        PriceManagementDetailLine_LT: Record "Price Management Detail Line";
        PostedPriceManagement_LT: Record "Posted Price Management";
        PstdPriceMgtDetailLine_LT: Record "Pstd. Price Mgt. Detail Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        StockValueEntry_LT: Record "Stock Value Entry";
        SalesPrice_LT: Record "Sales Price";
        OldValuationPrice_L: Decimal;
        NewValuationPrice_L: Decimal;
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check stock value entries

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        LibraryInventoryFN_GC.CreateItemWithDifferentVariants(Item_LT, ItemVariant_LT);
        CreatePriceManagementHeader(PriceManagement_LT, 0D, '');

        // Create variant prices
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        SalesPrice_LT.DeleteAll();
        AddItemVariantSalesPrices(Item_LT, PriceManagement_LT, 100);

        AddStockForItem(Item_LT, 100, PriceManagement_LT."Customer Price Group");
        CreatePriceManagementLine(PriceManagement_LT, PriceManagementLine_LT, Item_LT."No.");
        PriceManagementLine_LT.Validate("Reduction Method", PriceManagementLine_LT."Reduction Method"::"Reduction %");
        PriceManagementLine_LT.Validate(Value, 50); // 50%
        PriceManagementLine_LT.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement_LT);
        PostPriceMgt(PriceManagement_LT);

        // [THEN] Stock value entries must exist
        PostedPriceManagement_LT.Reset();
        PostedPriceManagement_LT.SetRange("Source Document No.", PriceManagement_LT."No.");
        PostedPriceManagement_LT.FindFirst();

        PstdPriceMgtDetailLine_LT.Reset();
        PstdPriceMgtDetailLine_LT.SetRange("Document No.", PostedPriceManagement_LT."No.");
        PstdPriceMgtDetailLine_LT.FindSet();
        repeat
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange(Open, true);
            ItemLedgerEntry_LT.SetRange("Item No.", PstdPriceMgtDetailLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", PstdPriceMgtDetailLine_LT."Variant Code");
            ItemLedgerEntry_LT.FindSet();
            repeat
                Clear(OldValuationPrice_L);
                Clear(NewValuationPrice_L);

                StockValueEntry_LT.Reset();
                StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");
                StockValueEntry_LT.SetFilter("Document No.", '<>%1', PostedPriceManagement_LT."No.");
                if not StockValueEntry_LT.IsEmpty() then begin
                    StockValueEntry_LT.CalcSums("Valuation Price");
                    OldValuationPrice_L := StockValueEntry_LT."Valuation Price";
                end else
                    Clear(OldValuationPrice_L);

                NewValuationPrice_L := PstdPriceMgtDetailLine_LT."New Gross Sales Price (LCY)" - OldValuationPrice_L;

                StockValueEntry_LT.Reset();
                StockValueEntry_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");
                StockValueEntry_LT.SetRange("Document No.", PostedPriceManagement_LT."No.");
                StockValueEntry_LT.FindFirst();
                StockValueEntry_LT.TestField("Posting Date", WorkDate());
                StockValueEntry_LT.TestField("Item No.", ItemLedgerEntry_LT."Item No.");
                StockValueEntry_LT.TestField("Variant Code", ItemLedgerEntry_LT."Variant Code");
                StockValueEntry_LT.TestField("Location Code", ItemLedgerEntry_LT."Location Code");
                StockValueEntry_LT.TestField("Item Ledger Entry Type", ItemLedgerEntry_LT."Entry Type");
                StockValueEntry_LT.TestField("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");
                StockValueEntry_LT.TestField(Positive, ItemLedgerEntry_LT.Positive);
                StockValueEntry_LT.TestField("Stock Value Entry Type", StockValueEntry_LT."Stock Value Entry Type"::Reduction);
                StockValueEntry_LT.TestField("Valued Quantity", ItemLedgerEntry_LT."Remaining Quantity");
                StockValueEntry_LT.TestField("Valuation Price", NewValuationPrice_L);
                StockValueEntry_LT.TestField("Sales Stock Value", StockValueEntry_LT."Valued Quantity" * StockValueEntry_LT."Valuation Price");
                StockValueEntry_LT.TestField("Reduction (Expected)", -StockValueEntry_LT."Sales Stock Value");
                StockValueEntry_LT.TestField("Reduction (Actual)", 0);
                StockValueEntry_LT.TestField("Reduction Quantity", ItemLedgerEntry_LT."Remaining Quantity");
                StockValueEntry_LT.TestField(Expected, true);
                StockValueEntry_LT.TestField("Equation Location Code", ItemLedgerEntry_LT."Equation Location Code");
                StockValueEntry_LT.TestField("Size Run", ItemLedgerEntry_LT."Size Run");
                StockValueEntry_LT.TestField(Size, ItemLedgerEntry_LT.Size);
                StockValueEntry_LT.TestField(Colour, ItemLedgerEntry_LT.Colour);
                StockValueEntry_LT.TestField("EAN-Code", ItemLedgerEntry_LT."EAN-Code");
                StockValueEntry_LT.TestField("Ident Numbers Type", ItemLedgerEntry_LT."Ident Numbers Type");
                StockValueEntry_LT.TestField("Serial No.", ItemLedgerEntry_LT."Serial No.");
                StockValueEntry_LT.TestField("Lot No.", ItemLedgerEntry_LT."Lot No.");
            until ItemLedgerEntry_LT.next = 0;
        until PstdPriceMgtDetailLine_LT.Next() = 0;
    end;

    local procedure AddStockForItem(Item: Record Item; Quantity: Decimal; CustPriceGr: Code[10])
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        Location: Record Location;
        ItemVariant: Record "Item Variant";
    begin
        // Add stock for item
        LibraryWarehouse_GC.CreateLocationWMS(Location, false, false, false, false, false);
        Location."Location Price Group" := CustPriceGr;
        Location.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            AddStockForItemVariant(ItemVariant, Location, Quantity, CustPriceGr)
        until ItemVariant.next = 0;
    end;

    local procedure AddStockForItemVariant(ItemVariant: Record "Item Variant"; Location: Record Location; Quantity: Decimal; CustPriceGr: Code[10])
    var
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
    begin
        // Add stock for item variant
        clear(LibraryInventory_GC);
        LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, '', Quantity);
        ItemJournalLine.VALIDATE("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.VALIDATE("Variant Code", ItemVariant.Code);
        ItemJournalLine.MODIFY;
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    local procedure FinishAndReleasePriceMgt(var PriceManagement: Record "Price Management")
    var
        PriceManagementMgt: Codeunit "Price Management Mgt.";
    begin
        // Release
        PriceManagementMgt.FinishProcessing(PriceManagement);
        PriceManagementMgt.ReleasePriceManagement(PriceManagement);
    end;

    local procedure PostPriceMgt(var PriceManagement: Record "Price Management")
    var
        PostPriceManagement: Codeunit "Post Price Management";
    begin
        // Post
        PostPriceManagement.Run(PriceManagement);
    end;

    [ConfirmHandler]
    procedure ConfirmHandlerFinish(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure MsgHandler(MessageHandler: Text[1024])
    begin
        ;
    end;

    procedure GetRoundedPrice(Price: Decimal; PriceMgtDetailLine: Record "Price Management Detail Line"): Decimal
    var
        RoundedPricesLine: Record "Rounded Prices Line";
        Item: Record Item;
    begin
        // Get rounded price
        Item.Get(PriceMgtDetailLine."Item No.");

        RoundedPricesLine.Reset();
        RoundedPricesLine.SetCurrentKey("Rounded Price Code", "Price To");
        RoundedPricesLine.SetFilter("Price To", '>=%1', Price);
        if RoundedPricesLine.FindFirst() then
            exit(RoundedPricesLine."Price On Label")
        else
            exit(Price);
    end;

    local procedure FindFirstSalesPrice(var SalesPrice: Record "Sales Price"; Item: Record Item; ItemVariant: Record "Item Variant"; CustPriceGr: Code[10])
    begin
        // beterna SKe 16.03.2020
        // Find first sales price
        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        SalesPrice.SetRange("Sales Code", CustPriceGr);
        SalesPrice.SetRange("Item No.", Item."No.");
        if ItemVariant.Code <> '' then
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
        SalesPrice.FindFirst();
    end;

    local procedure FindLastSalesPrice(var SalesPrice: Record "Sales Price"; Item: Record Item; ItemVariant: Record "Item Variant"; CustPriceGr: Code[10])
    begin
        // beterna SKe 16.03.2020
        // Find first sales price
        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        SalesPrice.SetRange("Sales Code", CustPriceGr);
        SalesPrice.SetRange("Item No.", Item."No.");
        if ItemVariant.Code <> '' then
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
        SalesPrice.FindLast();
    end;

    local procedure AddItemVariantSalesPrices(Item: Record Item; PriceManagement: Record "Price Management"; BaseUnitPrice: Decimal)
    var
        SalesPrice: Record "Sales Price";
        ItemVariant: Record "Item Variant";
    begin
        // beterna SKe 13.03.2020 
        // Add sales price for each variant
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            SalesPrice.Init();
            SalesPrice."Sales Type" := SalesPrice."Sales Type"::"Customer Price Group";
            SalesPrice."Sales Code" := PriceManagement."Customer Price Group";
            SalesPrice.validate("Item No.", Item."No.");
            SalesPrice.validate("Variant Code", ItemVariant.Code);
            SalesPrice.Validate("Unit Price", BaseUnitPrice);
            BaseUnitPrice := BaseUnitPrice + BaseUnitPrice * 0.1;
            SalesPrice.insert(true);
        until ItemVariant.Next() = 0;
    end;

    local procedure SetFNSetupReductionLevel(Level_P: Option)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Default Reduction Level" := Level_P;
        FashionSetup_LT.Modify();
    end;

    local procedure CreatePriceManagementHeader(var PriceManagement_PT: Record "Price Management"; RedDate_P: Date; CustPriceGroup_P: Code[10])
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 09.03.2020
        // Create Price Management Header
        PriceManagement_PT.Init();
        PriceManagement_PT."No." := '';
        PriceManagement_PT.Insert(true);
        if RedDate_P <> 0D then
            PriceManagement_PT.validate("Reduction Date", RedDate_P)
        else
            PriceManagement_PT.validate("Reduction Date", WorkDate());
        if CustPriceGroup_P <> '' then
            PriceManagement_PT.validate("Customer Price Group", CustPriceGroup_P)
        else begin
            FashionSetup_LT.get;
            PriceManagement_PT.validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        end;
        PriceManagement_PT.Modify();
    end;

    procedure CreatePriceManagementLine(PriceManagement_PT: Record "Price Management"; var PriceManagementLine_PT: Record "Price Management Line"; ItemNo_P: Code[20])
    var
        PriceManagementLine_LT: Record "Price Management Line";
        NextLineNo_L: Integer;
    begin
        // beterna SKe 09.03.2020
        // Create price management line
        PriceManagementLine_LT.Reset();
        PriceManagementLine_LT.SetRange("Document No.", PriceManagement_PT."No.");
        if PriceManagementLine_LT.FindLast() then
            NextLineNo_L := PriceManagementLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        PriceManagementLine_PT.Init();
        PriceManagementLine_PT."Document No." := PriceManagement_PT."No.";
        PriceManagementLine_PT."Line No." := NextLineNo_L;
        PriceManagementLine_PT.validate("Item No.", ItemNo_P);
        PriceManagementLine_PT.Insert(true);
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        SalesHeader: Record "Sales Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryApplicationArea.EnableFoundationSetup;
        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralLedgerSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        COMMIT;
    end;

}

