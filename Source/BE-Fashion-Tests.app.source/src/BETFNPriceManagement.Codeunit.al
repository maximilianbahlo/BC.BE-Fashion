// [FEATURE] [Sales] [PREV]
codeunit 92022 "BET FN Price Management"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        Assert: Codeunit Assert;
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;

    trigger OnRun()
    begin
    end;

    [Test]
    procedure CreatePriceManagementForOneItem()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new item and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPrice(SalesPrice, Item, ItemVariant, BETFNPriceMgtHeader."Customer Price Group");

        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindLast();
        BETFNPriceMgtLine.TestField("Curr. Gross Sales Price (LCY)", SalesPrice."Unit Price");
    end;

    [Test]
    procedure CreatePriceManagementForOneItemWithVariants()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        SalesPrice: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPrice(SalesPrice, Item, ItemVariant2, BETFNPriceMgtHeader."Customer Price Group");

        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindLast();
        BETFNPriceMgtLine.TestField("Curr. Gross Sales Price (LCY)", SalesPrice."Unit Price");
        BETFNPriceMgtLine.TestField("Variant Prices Exist", false);
    end;

    [Test]
    procedure CreatePriceManagementAndCheckDetailLines()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        SalesPrice: Record "Sales Price";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants and check detail lines
        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price mgt line
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Perform Reduction", true);
        PriceManagementLine.Modify(true);

        // [THEN] Detail lines must be created
        FindFirstSalesPrice(SalesPrice, Item, ItemVariant2, PriceManagement."Customer Price Group");

        PriceManagementLine.Reset();
        PriceManagementLine.SetRange("Document No.", PriceManagement."No.");

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            PriceManagementDetailLine.Reset();
            PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
            PriceManagementDetailLine.SetRange("Item No.", Item."No.");
            PriceManagementDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PriceManagementDetailLine.FindFirst();
            PriceManagementDetailLine.TestField("Curr. Gross Sales Price (LCY)", SalesPrice."Unit Price");
            PriceManagementDetailLine.TestField("Colour Code", ItemVariant."BET FN Colour");
            PriceManagementDetailLine.TestField("Customer Price Group", PriceManagement."Customer Price Group");
            // PriceManagementDetailLine.TestField("EAN-Code"); Feld ist nie gefüllt
            PriceManagementDetailLine.TestField("Item Category Code", Item."Item Category Code");
            PriceManagementDetailLine.TestField("Item No.", Item."No.");
            PriceManagementDetailLine.TestField(Season, Item."BET FN Season");
            PriceManagementDetailLine.TestField("Size Code", ItemVariant."BET FN Size");
            PriceManagementDetailLine.TestField("Size Run", ItemVariant."BET FN Size Run");
            PriceManagementDetailLine.TestField("Vendor Item No.", Item."Vendor Item No.");
            PriceManagementDetailLine.TestField("Vendor No.", Item."Vendor No.");
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure CreatePriceManagementWithVariantPrices()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants that have different sales prices

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Perform Reduction", true);
        PriceManagementLine.Modify(true);

        // [THEN] Line must contain current sales price and marked with "Variant Prices Exist"
        PriceManagementLine.Reset();
        PriceManagementLine.SetRange("Document No.", PriceManagement."No.");
        PriceManagementLine.FindLast();
        PriceManagementLine.TestField("Variant Prices Exist", true);

        // [THEN] Detail lines must contain variant prices
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            // find unit price
            SalesPrice.Reset();
            SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
            SalesPrice.SetRange("Sales Code", PriceManagement."Customer Price Group");
            SalesPrice.SetRange("Item No.", Item."No.");
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
            SalesPrice.FindFirst();

            PriceManagementDetailLine.Reset();
            PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
            PriceManagementDetailLine.SetRange("Item No.", Item."No.");
            PriceManagementDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PriceManagementDetailLine.FindFirst();
            Assert.AreNearlyEqual(SalesPrice."Unit Price", PriceManagementDetailLine."Curr. Gross Sales Price (LCY)", 0.0001, 'Unit Price differs');
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure ReduceByPercentageWithoutRoundedPricesTable()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Do not use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");

        // [WHEN] Reduce sales price by 10%
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine."Use Rounded Prices Table" := false;
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [THEN] Detail lines must contain new gross sales price reduced by 10%
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            FindFirstSalesPrice(SalesPrice, Item, ItemVariant, PriceManagement."Customer Price Group");

            PriceManagementDetailLine.Reset();
            PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
            PriceManagementDetailLine.SetRange("Item No.", Item."No.");
            PriceManagementDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PriceManagementDetailLine.FindFirst();
            Assert.AreNearlyEqual(PriceManagementDetailLine."Curr. Gross Sales Price (LCY)" * 0.9, PriceManagementDetailLine."New Gross Sales Price (LCY)", 0.01, 'New Gross Sales Price differs');
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure ReduceByPercentageWithRoundedPricesTable()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
        ReducedSalesPrice: Decimal;
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");

        // [WHEN] Reduce sales price by 10%
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [THEN] Detail lines must contain new rounded gross sales price found in rounded prices table.
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            FindFirstSalesPrice(SalesPrice, Item, ItemVariant, PriceManagement."Customer Price Group");

            ReducedSalesPrice := SalesPrice."Unit Price" * ((100 - 10) / 100); // 10%

            PriceManagementDetailLine.Reset();
            PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
            PriceManagementDetailLine.SetRange("Item No.", Item."No.");
            PriceManagementDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PriceManagementDetailLine.FindFirst();
            Assert.AreEqual(Round(GetRoundedPrice(ReducedSalesPrice, PriceManagementDetailLine), 2), Round(PriceManagementDetailLine."New Gross Sales Price (LCY)", 2), 'New rounded Gross Sales Price differs');
        until ItemVariant.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish')]
    procedure CreatePriceManagementForOneItemAndRelease()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item and release. Check created price items.

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management and reduce sales price by 10%
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [WHEN] Release price management
        FinishAndReleasePriceMgt(PriceManagement);

        // [THEN] New Sales prices must be created
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            PriceManagementDetailLine.Reset();
            PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
            PriceManagementDetailLine.SetRange("Item No.", Item."No.");
            PriceManagementDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PriceManagementDetailLine.FindFirst();

            // check old price
            SalesPrice.Reset();
            SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
            SalesPrice.SetRange("Sales Code", PriceManagement."Customer Price Group");
            SalesPrice.SetRange("Item No.", Item."No.");
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
            SalesPrice.SetRange("Ending Date", CalcDate('<-1D>', PriceManagementDetailLine."Reduction Date"));

            // check new price
            SalesPrice.Reset();
            SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
            SalesPrice.SetRange("Sales Code", PriceManagement."Customer Price Group");
            SalesPrice.SetRange("Item No.", Item."No.");
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
            SalesPrice.SetRange("Unit Price", PriceManagementDetailLine."New Gross Sales Price (LCY)"); // rounding issues may occur
            SalesPrice.FindFirst();
            SalesPrice.TestField("Starting Date", PriceManagementDetailLine."Reduction Date");
        until ItemVariant.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure CheckPostedPriceManagement()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        PostedPriceManagement: Record "BET FN Posted Price Mgt Header";
        PostedPriceManagementLine: Record "BET FN Posted Price Mgt Ln";
        PstdPriceMgtDetailLine: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        AddStockForItem(Item, 100, PriceManagement."Customer Price Group");
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement);
        PostPriceMgt(PriceManagement);

        // [THEN] Posted Document must exist
        PostedPriceManagement.Reset();
        PostedPriceManagement.SetRange("Source Document No.", PriceManagement."No.");
        PostedPriceManagement.FindFirst();

        PostedPriceManagementLine.Reset();
        PostedPriceManagementLine.SetRange("Document No.", PostedPriceManagement."No.");
        PostedPriceManagementLine.SetRange("Item No.", Item."No.");
        PostedPriceManagementLine.FindFirst();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            PstdPriceMgtDetailLine.Reset();
            PstdPriceMgtDetailLine.SetRange("Document No.", PostedPriceManagement."No.");
            PstdPriceMgtDetailLine.SetRange("Line No.", PostedPriceManagementLine."Line No.");
            PstdPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            PstdPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            PstdPriceMgtDetailLine.FindFirst();
            PstdPriceMgtDetailLine.TestField("Curr. Gross Sales Price (LCY)");
            PstdPriceMgtDetailLine.TestField("New Gross Sales Price (LCY)");
        until ItemVariant.Next() = 0;
    end;

    [Test]
    procedure UpdateReductionDate()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        PriceManagementDetailLine: Record "BET FN Price Mgt Detail Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
    begin
        // beterna SKe 13.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Update reduction date on price management and check updated lines

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create price management with reduction date = workdate
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);
        CreatePriceManagementHeader(PriceManagement, WorkDate(), '');

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [WHEN] Update reduction date to workdate+2d
        PriceManagement.Validate("Reduction Date", CalcDate('<+2d>', WorkDate()));
        PriceManagement.Modify(true);

        // [THEN] Price mananagement lines should be updated with new reduction date
        PriceManagementLine.Reset();
        PriceManagementLine.SetRange("Document No.", PriceManagement."No.");
        PriceManagementLine.FindSet();
        repeat
            PriceManagementLine.TestField("Reduction Date", PriceManagement."Reduction Date");
        until PriceManagementLine.Next() = 0;

        PriceManagementDetailLine.Reset();
        PriceManagementDetailLine.SetRange("Document No.", PriceManagement."No.");
        PriceManagementDetailLine.FindSet();
        repeat
            PriceManagementDetailLine.TestField("Reduction Date", PriceManagement."Reduction Date");
        until PriceManagementDetailLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckPriceMgtEntries()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        PostedPriceManagement: Record "BET FN Posted Price Mgt Header";
        PstdPriceMgtDetailLine: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceManagementEntry: Record "BET FN Price Mgt Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check price management entries

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');
        AddItemVariantSalesPrices(Item, PriceManagement, 100);
        AddStockForItem(Item, 100, PriceManagement."Customer Price Group");
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 10); // 10%
        PriceManagementLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement);
        PostPriceMgt(PriceManagement);

        // [THEN] Price management entries must exist
        PostedPriceManagement.Reset();
        PostedPriceManagement.SetRange("Source Document No.", PriceManagement."No.");
        PostedPriceManagement.FindFirst();

        PstdPriceMgtDetailLine.Reset();
        PstdPriceMgtDetailLine.SetRange("Document No.", PostedPriceManagement."No.");
        PstdPriceMgtDetailLine.FindSet();
        repeat
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.SetRange("Item No.", PstdPriceMgtDetailLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PstdPriceMgtDetailLine."Variant Code");
            ItemLedgerEntry.FindSet();
            repeat
                PriceManagementEntry.Reset();
                PriceManagementEntry.SetRange("Item No.", PstdPriceMgtDetailLine."Item No.");
                PriceManagementEntry.SetRange("Variant Code", PstdPriceMgtDetailLine."Variant Code");
                PriceManagementEntry.SetRange("Document No.", PstdPriceMgtDetailLine."Document No.");
                PriceManagementEntry.SetRange("Line No.", PstdPriceMgtDetailLine."Line No.");
                PriceManagementEntry.FindFirst();

                PriceManagementEntry.TestField("Posting Date", PostedPriceManagement."Posting Date");
                PriceManagementEntry.TestField("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                PriceManagementEntry.TestField("Item Ledger Entry Type", ItemLedgerEntry."Entry Type");
                PriceManagementEntry.TestField("Curr. Gross Sales Price (LCY)", PstdPriceMgtDetailLine."Curr. Gross Sales Price (LCY)");
                PriceManagementEntry.TestField("New Gross Sales Price (LCY)", PstdPriceMgtDetailLine."New Gross Sales Price (LCY)");
                PriceManagementEntry.TestField("Remaining Quantity", ItemLedgerEntry."Remaining Quantity");
                PriceManagementEntry.TestField("New Inventory Sales Value", PstdPriceMgtDetailLine."New Gross Sales Price (LCY)" * ItemLedgerEntry."Remaining Quantity");
                PriceManagementEntry.TestField("Reduction Amount", (PstdPriceMgtDetailLine."New Gross Sales Price (LCY)" - PstdPriceMgtDetailLine."Curr. Gross Sales Price (LCY)")
                                       * ItemLedgerEntry."Remaining Quantity");
                PriceManagementEntry.TestField("Location Code", ItemLedgerEntry."Location Code");
                PriceManagementEntry.TestField("Equation Location Code", ItemLedgerEntry."BET FN Equation Location Code");
            until ItemLedgerEntry.Next() = 0;
        until PstdPriceMgtDetailLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckStockValueEntries()
    var
        PriceManagement: Record "BET FN Price Mgt Header";
        PriceManagementLine: Record "BET FN Price Mgt Line";
        PostedPriceManagement: Record "BET FN Posted Price Mgt Header";
        PstdPriceMgtDetailLine: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemLedgerEntry: Record "Item Ledger Entry";
        StockValueEntry: Record "BET FN Stock Value Entry";
        SalesPrice: Record "Sales Price";
        OldValuationPrice: Decimal;
        NewValuationPrice: Decimal;
    begin
        // beterna SKe 17.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check stock value entries

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(PriceManagement, 0D, '');

        // Create variant prices
        SalesPrice.Reset();
        SalesPrice.SetRange("Item No.", Item."No.");
        SalesPrice.DeleteAll();
        AddItemVariantSalesPrices(Item, PriceManagement, 100);

        AddStockForItem(Item, 100, PriceManagement."Customer Price Group");
        CreatePriceManagementLine(PriceManagement, PriceManagementLine, Item."No.");
        PriceManagementLine.Validate("Reduction Method", PriceManagementLine."Reduction Method"::"Reduction %");
        PriceManagementLine.Validate(Value, 50); // 50%
        PriceManagementLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(PriceManagement);
        PostPriceMgt(PriceManagement);

        // [THEN] Stock value entries must exist
        PostedPriceManagement.Reset();
        PostedPriceManagement.SetRange("Source Document No.", PriceManagement."No.");
        PostedPriceManagement.FindFirst();

        PstdPriceMgtDetailLine.Reset();
        PstdPriceMgtDetailLine.SetRange("Document No.", PostedPriceManagement."No.");
        PstdPriceMgtDetailLine.FindSet();
        repeat
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.SetRange("Item No.", PstdPriceMgtDetailLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", PstdPriceMgtDetailLine."Variant Code");
            ItemLedgerEntry.FindSet();
            repeat
                Clear(OldValuationPrice);
                Clear(NewValuationPrice);

                StockValueEntry.Reset();
                StockValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                StockValueEntry.SetFilter("Document No.", '<>%1', PostedPriceManagement."No.");
                if not StockValueEntry.IsEmpty() then begin
                    StockValueEntry.CalcSums("Valuation Price");
                    OldValuationPrice := StockValueEntry."Valuation Price";
                end else
                    Clear(OldValuationPrice);

                NewValuationPrice := PstdPriceMgtDetailLine."New Gross Sales Price (LCY)" - OldValuationPrice;

                StockValueEntry.Reset();
                StockValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                StockValueEntry.SetRange("Document No.", PostedPriceManagement."No.");
                StockValueEntry.FindFirst();
                StockValueEntry.TestField("Posting Date", WorkDate());
                StockValueEntry.TestField("Item No.", ItemLedgerEntry."Item No.");
                StockValueEntry.TestField("Variant Code", ItemLedgerEntry."Variant Code");
                StockValueEntry.TestField("Location Code", ItemLedgerEntry."Location Code");
                StockValueEntry.TestField("Item Ledger Entry Type", ItemLedgerEntry."Entry Type");
                StockValueEntry.TestField("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                StockValueEntry.TestField(Positive, ItemLedgerEntry.Positive);
                StockValueEntry.TestField("Stock Value Entry Type", StockValueEntry."Stock Value Entry Type"::Reduction);
                StockValueEntry.TestField("Valued Quantity", ItemLedgerEntry."Remaining Quantity");
                StockValueEntry.TestField("Valuation Price", NewValuationPrice);
                StockValueEntry.TestField("Sales Stock Value", StockValueEntry."Valued Quantity" * StockValueEntry."Valuation Price");
                StockValueEntry.TestField("Reduction (Expected)", -StockValueEntry."Sales Stock Value");
                StockValueEntry.TestField("Reduction (Actual)", 0);
                StockValueEntry.TestField("Reduction Quantity", ItemLedgerEntry."Remaining Quantity");
                StockValueEntry.TestField(Expected, true);
                StockValueEntry.TestField("Equation Location Code", ItemLedgerEntry."BET FN Equation Location Code");
                StockValueEntry.TestField("Size Run", ItemLedgerEntry."BET FN Size Run");
                StockValueEntry.TestField(Size, ItemLedgerEntry."BET FN Size");
                StockValueEntry.TestField(Colour, ItemLedgerEntry."BET FN Colour");
                StockValueEntry.TestField("EAN-Code", ItemLedgerEntry."BET FN EAN Code");
                StockValueEntry.TestField("Ident Numbers Type", ItemLedgerEntry."BET FN Identification Nos Type");
                StockValueEntry.TestField("Serial No.", ItemLedgerEntry."Serial No.");
                StockValueEntry.TestField("Lot No.", ItemLedgerEntry."Lot No.");
            until ItemLedgerEntry.Next() = 0;
        until PstdPriceMgtDetailLine.Next() = 0;
    end;

    #region handler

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

    #endregion handler

    #region helpers

    local procedure AddStockForItem(Item: Record Item; Quantity: Decimal; CustPriceGr: Code[10])
    var
        Location: Record Location;
        ItemVariant: Record "Item Variant";
    begin
        // Add stock for item
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Location Price Group" := CustPriceGr;
        Location.Modify();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            AddStockForItemVariant(ItemVariant, Location, Quantity)
        until ItemVariant.Next() = 0;
    end;

    local procedure AddStockForItemVariant(ItemVariant: Record "Item Variant"; Location: Record Location; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        // Add stock for item variant
        clear(LibraryInventory);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, '', Quantity);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    local procedure FinishAndReleasePriceMgt(var PriceManagement: Record "BET FN Price Mgt Header")
    var
        PriceManagementMgt: Codeunit "BET FN Price Mgt";
    begin
        // Release
        PriceManagementMgt.FinishProcessing(PriceManagement);
        PriceManagementMgt.ReleasePriceManagement(PriceManagement);
    end;

    local procedure PostPriceMgt(var PriceManagement: Record "BET FN Price Mgt Header")
    var
        PostPriceManagement: Codeunit "BET FN Posting Price Mgt";
    begin
        // Post
        PostPriceManagement.Run(PriceManagement);
    end;

    local procedure GetRoundedPrice(Price: Decimal; PriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"): Decimal
    var
        RoundedPricesLine: Record "BET FN Rounded Prices Line";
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

    /// <summary>
    /// Find first sales price
    /// </summary>
    /// <param name="SalesPrice"></param>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="CustPriceGr"></param>
    local procedure FindFirstSalesPrice(var SalesPrice: Record "Sales Price"; Item: Record Item; ItemVariant: Record "Item Variant"; CustPriceGr: Code[10])
    begin
        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        SalesPrice.SetRange("Sales Code", CustPriceGr);
        SalesPrice.SetRange("Item No.", Item."No.");
        if ItemVariant.Code <> '' then
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
        SalesPrice.FindFirst();
    end;

    /// <summary>
    /// Find first sales price
    /// </summary>
    /// <param name="SalesPrice"></param>
    /// <param name="Item"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="CustPriceGr"></param>
    local procedure FindLastSalesPrice(var SalesPrice: Record "Sales Price"; Item: Record Item; ItemVariant: Record "Item Variant"; CustPriceGr: Code[10])
    begin
        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        SalesPrice.SetRange("Sales Code", CustPriceGr);
        SalesPrice.SetRange("Item No.", Item."No.");
        if ItemVariant.Code <> '' then
            SalesPrice.SetRange("Variant Code", ItemVariant.Code);
        SalesPrice.FindLast();
    end;

    /// <summary>
    /// Add sales price for each variant
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="PriceManagement"></param>
    /// <param name="BaseUnitPrice"></param>
    local procedure AddItemVariantSalesPrices(Item: Record Item; PriceManagement: Record "BET FN Price Mgt Header"; BaseUnitPrice: Decimal)
    var
        SalesPrice: Record "Sales Price";
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            SalesPrice.Init();
            SalesPrice."Sales Type" := SalesPrice."Sales Type"::"Customer Price Group";
            SalesPrice."Sales Code" := PriceManagement."Customer Price Group";
            SalesPrice.Validate("Item No.", Item."No.");
            SalesPrice.Validate("Variant Code", ItemVariant.Code);
            SalesPrice.Validate("Unit Price", BaseUnitPrice);
            BaseUnitPrice := BaseUnitPrice + BaseUnitPrice * 0.1;
            SalesPrice.insert(true);
        until ItemVariant.Next() = 0;
    end;

    local procedure SetFNSetupReductionLevel(Level: Option)
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        FashionSetup.Get();
        FashionSetup."Default Reduction Level" := Level;
        FashionSetup.Modify();
    end;

    /// <summary>
    /// Create Price Management Header
    /// </summary>
    /// <param name="PriceManagement"></param>
    /// <param name="RedDate"></param>
    /// <param name="CustPriceGroup_P"></param>
    local procedure CreatePriceManagementHeader(var PriceManagement: Record "BET FN Price Mgt Header"; RedDate: Date; CustPriceGroup_P: Code[10])
    var
        FashionSetup: Record "BET FN Fashion Setup";
    begin
        PriceManagement.Init();
        PriceManagement."No." := '';
        PriceManagement.Insert(true);
        if RedDate <> 0D then
            PriceManagement.Validate("Reduction Date", RedDate)
        else
            PriceManagement.Validate("Reduction Date", WorkDate());
        if CustPriceGroup_P <> '' then
            PriceManagement.Validate("Customer Price Group", CustPriceGroup_P)
        else begin
            FashionSetup.Get();
            PriceManagement.Validate("Customer Price Group", FashionSetup."Retail Price Group");
        end;
        PriceManagement.Modify();
    end;

    /// <summary>
    /// Create price management line
    /// </summary>
    /// <param name="PriceManagement"></param>
    /// <param name="PriceManagementLine"></param>
    /// <param name="ItemNo"></param>
    procedure CreatePriceManagementLine(PriceManagement: Record "BET FN Price Mgt Header"; var PriceManagementLine: Record "BET FN Price Mgt Line"; ItemNo: Code[20])
    var
        ExistPriceManagementLine: Record "BET FN Price Mgt Line";
        NextLineNo: Integer;
    begin
        ExistPriceManagementLine.Reset();
        ExistPriceManagementLine.SetRange("Document No.", PriceManagement."No.");
        if ExistPriceManagementLine.FindLast() then
            NextLineNo := ExistPriceManagementLine."Line No." + 10000
        else
            NextLineNo := 10000;

        PriceManagementLine.Init();
        PriceManagementLine."Document No." := PriceManagement."No.";
        PriceManagementLine."Line No." := NextLineNo;
        PriceManagementLine.Validate("Item No.", ItemNo);
        PriceManagementLine.Insert(true);
    end;

    #endregion helpers

    local procedure Initialize()
    var
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        Commit();
    end;

}

