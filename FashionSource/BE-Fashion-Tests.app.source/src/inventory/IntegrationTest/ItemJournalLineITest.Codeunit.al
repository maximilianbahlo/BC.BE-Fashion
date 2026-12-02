namespace BeTerna.Fashion.Test.Inventory;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Pricing.Calculation;
using Microsoft.Pricing.PriceList;
using BeTerna.Fashion.Test.Pricing;
using Microsoft.Sales.Pricing;
using Microsoft.Inventory.Ledger;
using Microsoft.Pricing.Source;
using Microsoft.Pricing.Asset;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
/// <summary>
/// Contains Tests for item journal line
/// </summary>
codeunit 92030 "Item Journal Line ITest"
{
    Access = Internal;
    EventSubscriberInstance = Manual;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        InventoryScenario: Codeunit "InventoryScenario";
        TransferScenario: Codeunit "TransferScenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        DefaultSimpleLocationCode: Code[10];
        isInitialized: Boolean;


    /// <summary>
    /// REQ 43221: An item journal scan and its cancellation update the selected batch and notify subscribers after processing.
    /// </summary>
    [Test]
    procedure ItemJournalScanProcessesBufferedInput()
    var
        Item: Record Item;
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalTemplate: Record "Item Journal Template";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempScanDocumentBuffer: Record "BET FN Scan Document Buffer";
        BETFNBarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        ItemJournalScanSubscriber: Codeunit "Item Journal Line ITest";
        LazySetupFixture: Codeunit LazySetupFixture;
        MDEItemFactory: Codeunit MDEItemFactory;
        Barcode: Code[20];
        EntryType: Integer;
    begin
        LazySetupFixture.Run();
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
        LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);
        LibraryWarehouse.CreateLocation(Location);
        LibraryInventory.UpdateInventoryPostingSetup(Location, Item."Inventory Posting Group");

        ItemJournalLine."Journal Template Name" := ItemJournalTemplate.Name;
        ItemJournalLine."Journal Batch Name" := ItemJournalBatch.Name;
        ItemJournalLine.SetRange("Journal Template Name", ItemJournalTemplate.Name);
        ItemJournalLine.SetRange("Journal Batch Name", ItemJournalBatch.Name);
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        EntryType := ItemJournalLine."Entry Type".AsInteger();
        TempScanDocumentBuffer."Scan Input" := Barcode;
        BindSubscription(ItemJournalScanSubscriber);

        BETFNBarcodeScanMgt.ProcessItemJournalScan(ItemJournalLine, '', WorkDate(), 'SCAN', EntryType, TempScanDocumentBuffer);
        Assert.IsTrue(ItemJournalLine.IsEmpty(), 'A scan without a location must not create a journal line.');
        TempScanDocumentBuffer.TestField("Last Item Description", '');

        BETFNBarcodeScanMgt.ProcessItemJournalScan(ItemJournalLine, Location.Code, WorkDate(), 'SCAN', EntryType, TempScanDocumentBuffer);
        Assert.IsTrue(ItemJournalLine.FindFirst(), 'The scan must create a journal line in the selected batch.');
        ItemJournalLine.TestField("Item No.", Item."No.");
        ItemJournalLine.TestField("Variant Code", ItemVariant.Code);
        ItemJournalLine.TestField("Location Code", Location.Code);
        ItemJournalLine.TestField("Document No.", 'SCAN');
        ItemJournalLine.TestField("Posting Date", WorkDate());
        ItemJournalLine.TestField("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.TestField(Quantity, 1);
        TempScanDocumentBuffer.TestField(Barcode, Barcode);
        TempScanDocumentBuffer.TestField("Last Barcode", '');
        TempScanDocumentBuffer.TestField("Last Item Description", ItemJournalBatch.Name);

        TempScanDocumentBuffer.Cancel := true;
        BETFNBarcodeScanMgt.ProcessItemJournalScan(ItemJournalLine, Location.Code, WorkDate(), 'SCAN', EntryType, TempScanDocumentBuffer);
        Assert.IsTrue(ItemJournalLine.IsEmpty(), 'Cancelling the only scanned unit must remove the journal line.');
        TempScanDocumentBuffer.TestField("Last Item Description", ItemJournalBatch.Name);
        UnbindSubscription(ItemJournalScanSubscriber);
    end;

    [Test]
    procedure SalesLineCopyPreservesCoreAgent()
    var
        Agent: Record "BET FN Agent";
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        SalesLine: Record "Sales Line";
        LibraryUtility: Codeunit "Library - Utility";
    begin
        Initialize();
        Agent.Code := CopyStr(LibraryUtility.GenerateRandomCode(Agent.FieldNo(Code), Database::"BET FN Agent"), 1, MaxStrLen(Agent.Code));
        Agent.Insert(true);
        LibraryInventory.CreateItem(Item);
#pragma warning disable PC0037
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := Item."No.";
        SalesLine."BET FN Agent No" := Agent.Code;
#pragma warning restore PC0037

        ItemJournalLine.CopyFromSalesLine(SalesLine);

        ItemJournalLine.TestField("BET FN Agent No", Agent.Code);
    end;

    [Test]
    procedure CheckDirectUnitCostInItemJnlLineV16()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        BETFNKeyDataCalculateMgt: Codeunit "BET FN Key Data Calculate Mgt";
        UnitCost: Decimal;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetAverageUnitCostForItemJnlLine() --> avg unit cost is zero. 
        // [SCENARIO] Return item with no existing avg unit cost and check that purchase price is used.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item with variant
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [GIVEN] Create location
        Location.Get(GetDefaultSimpleLocationCode());

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";

        ItemJournalLine."Location Code" := Location.Code;

        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();

        // [THEN] Purchase price must be used as unit cost
        BETFNKeyDataCalculateMgt.GetAverageUnitCostForItemJnlLine(ItemJournalLine, 0, UnitCost);
        Assert.AreEqual(UnitCost, Item."Unit Cost", 'wrong unit cost');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CheckPositiveAdjmtSalesPrice()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check GetUnitAmount_FN(). Create item jnl line with positive adjustment and check if purchase price is used as average unit cost.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create item with variant
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [WHEN] Create item journal line
        ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        ItemJournalLine."Item No." := Item."No.";
        ItemJournalLine."Variant Code" := ItemVariant."Code";
        ItemJournalLine."BET FN Vendor No" := Item."Vendor No.";
        ItemJournalLine."Location Code" := Location.Code;
        ItemJournalLine."Unit of Measure Code" := Item."Base Unit of Measure";
        ItemJournalLine."Posting Date" := WorkDate();
        ItemJournalLine.Quantity := 1;
        ItemJournalLine.GetUnitAmount(0);

        // [THEN] direct unit cost must be set as unit amount in item jnl line
        Assert.AreEqual(ItemJournalLine."Unit Amount", Item."Last Direct Cost", 'sales price differs');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CheckGrossSalesPrice()
    var
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        PriceListFactory: Codeunit "PriceListFactory";
        LibraryRandom: Codeunit "Library - Random";
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if Gross Sales Price LCY fields on item journal line are filled when unit price includes VAT.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BET FN BE-Fashion");

        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create item with variant with sales price 10
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        // [GIVEN] Create sales price list for item with customer price group
        PriceListFactory.CreateSalesPriceListForItemIncludeVAT(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Item."No.",
            '',
            '',
            '',
            LibraryRandom.RandDecInRange(71, 100, 2),
            LibraryRandom.RandDecInRange(71, 100, 2)
        );

        // [WHEN] Post negative adjustment
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", Location.Code, '', 1);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Sale");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();

        FindFirstActiveSalesPriceForItem(PriceListLine, '', PriceListLine."Source Type"::"Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup(), Item."No.", '');

        // [THEN] Unit price must be set as unit amount in item jnl line
        Assert.AreEqual(ItemJournalLine."BET FN Gross Sales Price LCY", PriceListLine."Unit Price", 'sales price differs');
        Assert.AreEqual(ItemJournalLine."BET FN Real Gs Sales Pr LCY", PriceListLine."Unit Price", 'sales price differs');

        //#29271
        ItemJournalLine.TestField("BET FN Vendor Item No 50", Item."Vendor Item No.");

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInItemJournalLine()
    var
        ItemJournalLine: Record "Item Journal Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Create a sales order. Update the unit of measure code. Check if "BET FN Gross Sales Price LCY" has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        CustomerPriceGroup.Get(BETFNHelpersSetup.GetRetailPriceGroup());

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Location Price Group" := BETFNHelpersSetup.GetRetailPriceGroup();
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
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
            PriceListHeader.Status::Draft, // PriceStatus
            PriceListHeader."Amount Type"::Price, //PriceAmountType
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );
        // PriceListHeader."Price Includes VAT" := true;
        // PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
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
            49.95, // LineValue (Unit Price)
            0,  // DiscountValue (Line Discount)
            PriceListHeader.Status,
            '', // Currency Code
            Item."Base Unit of Measure", // Unit of Measure Code
            49.95, // Suggested Retail Price
            CustomerPriceGroup."Price Includes VAT",
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid // BET FN Source ID
        );

        // create price list line for base unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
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
            129.95, // LineValue (Unit Price)
            0,  // DiscountValue (Line Discount)
            PriceListHeader.Status,
            '', // Currency Code
            ItemUnitOfMeasureQty3.Code, // Unit of Measure Code
            129.95, // Suggested Retail Price
            CustomerPriceGroup."Price Includes VAT",
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create item journal line for given item and location. One item journal line each unit of measure (base and qty = 3)
#pragma warning disable AL0603
        TransferScenario.CreateItemJrnl_FN(ItemJournalLine, ItemJournalLine."Entry Type"::Sale, Item."No.", 1);
#pragma warning restore AL0603
        ItemJournalLine.Validate(ItemJournalLine."Location Code", Location.Code);
        ItemJournalLine.Validate(ItemJournalLine."Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate(ItemJournalLine."Unit Cost", 10);
        ItemJournalLine.Modify(true);
        ItemJournalLine.TestField("BET FN Gross Sales Price LCY", 49.95);

        ItemJournalLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        ItemJournalLine.Modify(true);
        ItemJournalLine.TestField("BET FN Gross Sales Price LCY", 129.95);

        // [WHEN] Post item journal line
        LibraryInventory.PostItemJournalLine(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name");

        // [THEN] Check ILE
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", '1');
        ItemLedgerEntry.SetRange("Location Code", Location.Code);
        ItemLedgerEntry.FindFirst();
        Assert.AreEqual(129.95, ItemLedgerEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInItemJournalLineTransfer()
    var
        ItemJournalLine: Record "Item Journal Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ToLocation: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Create a sales order. Update the unit of measure code. Check if "BET FN Gross Sales Price LCY" has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        CustomerPriceGroup.Get(BETFNHelpersSetup.GetRetailPriceGroup());

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();
        LibraryWarehouse.CreateLocationWMS(ToLocation, false, false, false, false, false);
        ToLocation."BET FN Location Price Group" := CustomerPriceGroup.Code;
        ToLocation.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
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
            PriceListHeader.Status::Draft, // PriceStatus
            PriceListHeader."Amount Type"::Price, //PriceAmountType
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false);
        // PriceListHeader."Price Includes VAT" := true;
        // PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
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
        49.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        Item."Base Unit of Measure", // Unit of Measure Code
        49.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // create price list line for base unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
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
        129.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        ItemUnitOfMeasureQty3.Code, // Unit of Measure Code
        129.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Add stock to transfer-from location
#pragma warning disable AL0603
        TransferScenario.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", 10, 10, Location.Code, ItemVariant.Code);
#pragma warning restore AL0603

        // [GIVEN] Create item journal line for given item and location. One item journal line each unit of measure (base and qty = 3)
#pragma warning disable AL0603
        TransferScenario.CreateItemJrnl_FN(ItemJournalLine, ItemJournalLine."Entry Type"::Transfer, Item."No.", 1);
#pragma warning restore AL0603
        ItemJournalLine.Validate(ItemJournalLine."Location Code", Location.Code);
        ItemJournalLine.Validate(ItemJournalLine."New Location Code", ToLocation.Code);
        ItemJournalLine.Validate(ItemJournalLine."Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate(ItemJournalLine."Unit Cost", 10);
        ItemJournalLine.Modify(true);
        ItemJournalLine.TestField("BET FN Gross Sales Price LCY", 49.95);
        ItemJournalLine.TestField("BET FN New Gross Sales Pr LCY", 49.95);

        ItemJournalLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        ItemJournalLine.Modify(true);
        ItemJournalLine.TestField("BET FN Gross Sales Price LCY", 129.95);
        ItemJournalLine.TestField("BET FN New Gross Sales Pr LCY", 129.95);

        // [WHEN] Post item journal line
        LibraryInventory.PostItemJournalLine(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name");

        // [THEN] Check ILE
        // Transfer-from
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", '1');
        ItemLedgerEntry.SetRange("Location Code", Location.Code);
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.FindFirst();
        Assert.AreEqual(129.95, ItemLedgerEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // Transfer-to
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", '1');
        ItemLedgerEntry.SetRange("Location Code", ToLocation.Code);
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.FindFirst();
        Assert.AreEqual(129.95, ItemLedgerEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    #region helper

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode <> '' then
            exit(DefaultSimpleLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleLocationCode := Location.Code;
        exit(DefaultSimpleLocationCode);
    end;

    /// <summary>
    /// Find the first active sale price list line for the given parameters.
    /// </summary>
    local procedure FindFirstActiveSalesPriceForItem(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; ItemNo: Code[20]; VariantCode: Code[20])
    begin
        FindFirstPriceLine(PriceListLine, CurrencyCode, PriceListLine."Price Type"::Sale, SourceType, SourceNo, PriceListLine."Asset Type"::Item, ItemNo, VariantCode, PriceListLine.Status::Active);
    end;

    /// <summary>
    /// Find the first price list line for the given parameters.
    /// </summary>
    local procedure FindFirstPriceLine(var PriceListLine: Record "Price List Line"; CurrencyCode: Code[10]; PriceType: Enum "Price Type"; SourceType: Enum "Price Source Type"; SourceNo: Code[20]; PriceAssetType: Enum "Price Asset Type"; AssetNo: Code[20]; VariantCode: Code[20]; PriceStatus: Enum "Price Status")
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

    #endregion helper

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        SalesFactory: Codeunit "SalesFactory";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Create customer price group and set it on fashion setup
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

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

    #region handlers
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Barcode Scan Mgt", 'OnAfterProcessItemJournalScan', '', false, false)]
    local procedure SetItemJournalScanDescription(ItemJournalLine: Record "Item Journal Line"; var TempScanDocumentBuffer: Record "BET FN Scan Document Buffer")
    begin
        TempScanDocumentBuffer."Last Item Description" := ItemJournalLine."Journal Batch Name";
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;
    #endregion handlers

}


