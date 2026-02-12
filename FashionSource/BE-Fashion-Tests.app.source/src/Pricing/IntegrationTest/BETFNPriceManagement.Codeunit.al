namespace BeTerna.Fashion.Test.Pricing;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Sales.Pricing;
using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Pricing.Calculation;
using Microsoft.Pricing.Source;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Posting;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
// [FEATURE] [Sales] [PREV]
codeunit 92022 "BET FN Price Management"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        isInitialized: Boolean;

    trigger OnRun()
    begin
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure CheckPostedPriceManagementV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPostedPriceMgtLn: Record "BET FN Posted Price Mgt Ln";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        LIbSales: Codeunit "Lib Sales";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        AddStockForItem(Item, 100, BETFNPriceMgtHeader."Customer Price Group");
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(BETFNPriceMgtHeader);
        PostPriceMgt(BETFNPriceMgtHeader);

        // [THEN] Posted Document must exist
        BETFNPostedPriceMgtHeader.Reset();
        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceMgtHeader."No.");
        BETFNPostedPriceMgtHeader.FindFirst();

        BETFNPostedPriceMgtLn.Reset();
        BETFNPostedPriceMgtLn.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
        BETFNPostedPriceMgtLn.SetRange("Item No.", Item."No.");
        BETFNPostedPriceMgtLn.FindFirst();

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            BETFNPostedPriceMgtDtlLn.Reset();
            BETFNPostedPriceMgtDtlLn.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
            BETFNPostedPriceMgtDtlLn.SetRange("Line No.", BETFNPostedPriceMgtLn."Line No.");
            BETFNPostedPriceMgtDtlLn.SetRange("Item No.", Item."No.");
            BETFNPostedPriceMgtDtlLn.SetRange("Variant Code", ItemVariant.Code);
            BETFNPostedPriceMgtDtlLn.FindFirst();
            BETFNPostedPriceMgtDtlLn.TestField("Curr. Gross Sales Price (LCY)");
            BETFNPostedPriceMgtDtlLn.TestField("New Gross Sales Price (LCY)");
        until ItemVariant.Next() = 0;

        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure UpdateReductionDate()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        LIbSales: Codeunit "Lib Sales";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Update reduction date on price management and check updated lines

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create price management with reduction date = workdate
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, WorkDate(), '');

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Update reduction date to workdate+2d
        BETFNPriceMgtHeader.Validate("Reduction Date", CalcDate('<+2d>', WorkDate()));
        BETFNPriceMgtHeader.Modify(true);

        // [THEN] Price mananagement lines should be updated with new reduction date
        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindSet();
        repeat
            BETFNPriceMgtLine.TestField("Reduction Date", BETFNPriceMgtHeader."Reduction Date");
        until BETFNPriceMgtLine.Next() = 0;

        BETFNPriceMgtDetailLine.Reset();
        BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtDetailLine.FindSet();
        repeat
            BETFNPriceMgtDetailLine.TestField("Reduction Date", BETFNPriceMgtHeader."Reduction Date");
        until BETFNPriceMgtDetailLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckPriceMgtEntriesV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNPriceMgtEntry: Record "BET FN Price Mgt Entry";
        ItemLedgerEntry: Record "Item Ledger Entry";
        PriceListHeader: Record "Price List Header";
        LIbSales: Codeunit "Lib Sales";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check price management entries

        Initialize();
        SetFNSetupReductionLevel(0);
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");
        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        AddStockForItem(Item, 100, BETFNPriceMgtHeader."Customer Price Group");
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(BETFNPriceMgtHeader);
        PostPriceMgt(BETFNPriceMgtHeader);

        // [THEN] Price management entries must exist
        BETFNPostedPriceMgtHeader.Reset();
        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceMgtHeader."No.");
        BETFNPostedPriceMgtHeader.FindFirst();

        BETFNPostedPriceMgtDtlLn.Reset();
        BETFNPostedPriceMgtDtlLn.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
        BETFNPostedPriceMgtDtlLn.FindSet();
        repeat
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.SetRange("Item No.", BETFNPostedPriceMgtDtlLn."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", BETFNPostedPriceMgtDtlLn."Variant Code");
            ItemLedgerEntry.FindSet();
            repeat
                BETFNPriceMgtEntry.Reset();
                BETFNPriceMgtEntry.SetRange("Item No.", BETFNPostedPriceMgtDtlLn."Item No.");
                BETFNPriceMgtEntry.SetRange("Variant Code", BETFNPostedPriceMgtDtlLn."Variant Code");
                BETFNPriceMgtEntry.SetRange("Document No.", BETFNPostedPriceMgtDtlLn."Document No.");
                BETFNPriceMgtEntry.SetRange("Line No.", BETFNPostedPriceMgtDtlLn."Line No.");
                BETFNPriceMgtEntry.FindFirst();

                BETFNPriceMgtEntry.TestField("Posting Date", BETFNPostedPriceMgtHeader."Posting Date");
                BETFNPriceMgtEntry.TestField("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNPriceMgtEntry.TestField("Item Ledger Entry Type", ItemLedgerEntry."Entry Type");
                BETFNPriceMgtEntry.TestField("Curr. Gross Sales Price (LCY)", BETFNPostedPriceMgtDtlLn."Curr. Gross Sales Price (LCY)");
                BETFNPriceMgtEntry.TestField("New Gross Sales Price (LCY)", BETFNPostedPriceMgtDtlLn."New Gross Sales Price (LCY)");
                BETFNPriceMgtEntry.TestField("Remaining Quantity", ItemLedgerEntry."Remaining Quantity");
                BETFNPriceMgtEntry.TestField("New Inventory Sales Value", BETFNPostedPriceMgtDtlLn."New Gross Sales Price (LCY)" * ItemLedgerEntry."Remaining Quantity");
                BETFNPriceMgtEntry.TestField("Reduction Amount", (BETFNPostedPriceMgtDtlLn."New Gross Sales Price (LCY)" - BETFNPostedPriceMgtDtlLn."Curr. Gross Sales Price (LCY)")
                                       * ItemLedgerEntry."Remaining Quantity");
                BETFNPriceMgtEntry.TestField("Location Code", ItemLedgerEntry."Location Code");
                BETFNPriceMgtEntry.TestField("Equation Location Code", ItemLedgerEntry."BET FN Equation Location Code");
            until ItemLedgerEntry.Next() = 0;
        until BETFNPostedPriceMgtDtlLn.Next() = 0;

        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    //v16
    [Test]
    procedure CreatePriceManagementForOneItemV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        LIbSales: Codeunit "Lib Sales";
        LibPriceList: Codeunit "Lib Price List";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new item and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);
        LibPriceList.CreateSalesPriceListForItemIncludeVAT(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            ItemVariant.Code,
            '',
            ''
        );

        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPriceV16(PriceListLine, Item, ItemVariant, BETFNPriceMgtHeader."Customer Price Group");

        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindLast();
        BETFNPriceMgtLine.TestField("Curr. Gross Sales Price (LCY)", PriceListLine."Unit Price");

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePriceManagementForOneItemWithVariantsV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        LibPriceList: Codeunit "Lib Price List";
        LIbSales: Codeunit "Lib Sales";
        LibraryRandom: Codeunit "Library - Random";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);
        LibPriceList.CreateSalesPriceListForItemIncludeVAT(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            '',
            '',
            Item."Base Unit of Measure"
        );

        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');

        // [WHEN] Create new line
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Line must contain current sales price
        FindFirstSalesPriceV16(PriceListLine, Item, ItemVariant2, BETFNPriceMgtHeader."Customer Price Group");

        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindLast();
        BETFNPriceMgtLine.TestField("Curr. Gross Sales Price (LCY)", PriceListLine."Unit Price");
        BETFNPriceMgtLine.TestField("Variant Prices Exist", false);

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePriceManagementAndCheckDetailLines16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemVariant2: Record "Item Variant";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        LIbSales: Codeunit "Lib Sales";
        LibPriceList: Codeunit "Lib Price List";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants and check detail lines
        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new price mgt line
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);

        LIbSales.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);
        LibPriceList.CreateSalesPriceListForItemIncludeVAT(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            CustomerPriceGroup.Code,
            Item."No.",
            '',
            '',
            Item."Base Unit of Measure"
        );

        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Detail lines must be created
        FindFirstSalesPriceV16(PriceListLine, Item, ItemVariant2, BETFNPriceMgtHeader."Customer Price Group");

        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            BETFNPriceMgtDetailLine.Reset();
            BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
            BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNPriceMgtDetailLine.FindFirst();
            BETFNPriceMgtDetailLine.TestField("Curr. Gross Sales Price (LCY)", PriceListLine."Unit Price");
            BETFNPriceMgtDetailLine.TestField("Colour Code", ItemVariant."BET FN Colour");
            BETFNPriceMgtDetailLine.TestField("Customer Price Group", BETFNPriceMgtHeader."Customer Price Group");
            // PriceManagementDetailLine.TestField("EAN-Code"); Feld ist nie gefüllt
            BETFNPriceMgtDetailLine.TestField("Item Category Code", Item."Item Category Code");
            BETFNPriceMgtDetailLine.TestField("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.TestField(Season, Item."BET FN Season");
            BETFNPriceMgtDetailLine.TestField("Size Code", ItemVariant."BET FN Size");
            BETFNPriceMgtDetailLine.TestField("Size Run", ItemVariant."BET FN Size Run");
            BETFNPriceMgtDetailLine.TestField("Vendor Item No. 50", Item."Vendor Item No.");
            BETFNPriceMgtDetailLine.TestField("Vendor No.", Item."Vendor No.");
        until ItemVariant.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CreatePriceManagementWithVariantPricesV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item with item variants that have different sales prices

        Initialize();
        SetFNSetupReductionLevel(0);
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);

        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Perform Reduction", true);
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Line must contain current sales price and marked with "Variant Prices Exist"
        BETFNPriceMgtLine.Reset();
        BETFNPriceMgtLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        BETFNPriceMgtLine.FindLast();
        BETFNPriceMgtLine.TestField("Variant Prices Exist", true);

        // [THEN] Detail lines must contain variant prices
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            // find unit price
            PriceListLine.Reset();
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
            PriceListLine.SetRange("Source No.", BETFNPriceMgtHeader."Customer Price Group");
            PriceListLine.SetRange("Asset No.", Item."No.");
            PriceListLine.SetRange("Variant Code", ItemVariant.Code);
            PriceListLine.FindFirst();

            BETFNPriceMgtDetailLine.Reset();
            BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
            BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNPriceMgtDetailLine.FindFirst();
            Assert.AreNearlyEqual(PriceListLine."Unit Price", BETFNPriceMgtDetailLine."Curr. Gross Sales Price (LCY)", 0.0001, 'Unit Price differs');
        until ItemVariant.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure ReduceByPercentageWithoutRoundedPricesTableV16()
    var
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Do not use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");

        // [WHEN] Reduce sales price by 10%
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine."Use Rounded Prices Table" := false;
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Detail lines must contain new gross sales price reduced by 10%
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            FindFirstSalesPriceV16(PriceListLine, Item, ItemVariant, BETFNPriceMgtHeader."Customer Price Group");

            BETFNPriceMgtDetailLine.Reset();
            BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
            BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNPriceMgtDetailLine.FindFirst();
            Assert.AreNearlyEqual(BETFNPriceMgtDetailLine."Curr. Gross Sales Price (LCY)" * 0.9, BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)", 0.01, 'New Gross Sales Price differs');
        until ItemVariant.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure ReduceByPercentageWithRoundedPricesTableV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        ReducedSalesPrice: Decimal;
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management. Reduce sales price by 10% and check detail lines. Use rounded prices table.

        Initialize();
        SetFNSetupReductionLevel(0);
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new item with variants and new price management document with retail cust. price group
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");

        // [WHEN] Reduce sales price by 10%
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [THEN] Detail lines must contain new rounded gross sales price found in rounded prices table.
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        repeat
            FindFirstSalesPriceV16(PriceListLine, Item, ItemVariant, BETFNPriceMgtHeader."Customer Price Group");

            ReducedSalesPrice := PriceListLine."Unit Price" * ((100 - 10) / 100); // 10%

            BETFNPriceMgtDetailLine.Reset();
            BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
            BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNPriceMgtDetailLine.FindFirst();
            Assert.AreEqual(Round(GetRoundedPrice(ReducedSalesPrice, BETFNPriceMgtDetailLine), 2), Round(BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)", 2), 'New rounded Gross Sales Price differs');
        until ItemVariant.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish')]
    procedure CreatePriceManagementForOneItemAndReleaseV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Create price management for one item and release. Check created price items.

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new price management and reduce sales price by 10%
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 10); // 10%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Release price management
        FinishAndReleasePriceMgt(BETFNPriceMgtHeader);

        // [THEN] New Sales prices must be created
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            BETFNPriceMgtDetailLine.Reset();
            BETFNPriceMgtDetailLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
            BETFNPriceMgtDetailLine.SetRange("Item No.", Item."No.");
            BETFNPriceMgtDetailLine.SetRange("Variant Code", ItemVariant.Code);
            BETFNPriceMgtDetailLine.FindFirst();

            // check old price
            PriceListLine.Reset();
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
            PriceListLine.SetRange("Source No.", BETFNPriceMgtHeader."Customer Price Group");
            PriceListLine.SetRange("Asset No.", Item."No.");
            PriceListLine.SetRange("Variant Code", ItemVariant.Code);
            PriceListLine.SetRange("Ending Date", CalcDate('<-1D>', BETFNPriceMgtDetailLine."Reduction Date"));
            PriceListLine.FindFirst();

            // check new price
            PriceListLine.Reset();
            PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
            PriceListLine.SetRange("Source No.", BETFNPriceMgtHeader."Customer Price Group");
            PriceListLine.SetRange("Asset No.", Item."No.");
            PriceListLine.SetRange("Variant Code", ItemVariant.Code);
            PriceListLine.SetRange("Unit Price", BETFNPriceMgtDetailLine."New Gross Sales Price (LCY)"); // rounding issues may occur
            PriceListLine.SetRange("BET FN Source Type", Enum::"BET FN Price List Source Type"::"Price Management");
            PriceListLine.SetRange("BET FN Source No", BETFNPriceMgtDetailLine."Document No.");
            PriceListLine.SetRange("BET FN Source Line No", BETFNPriceMgtDetailLine."Line No.");
            PriceListLine.SetRange("BET FN Source ID", BETFNPriceMgtDetailLine.SystemId);
            PriceListLine.FindFirst();
            PriceListLine.TestField("Starting Date", BETFNPriceMgtDetailLine."Reduction Date");
        until ItemVariant.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure PostPriceManagementAndCheckStockValueEntriesV16()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNStockValueEntry: Record "BET FN Stock Value Entry";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
        OldValuationPrice: Decimal;
        NewValuationPrice: Decimal;
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check stock value entries

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');

        // Create variant prices
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.DeleteAll();
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);

        AddStockForItem(Item, 100, BETFNPriceMgtHeader."Customer Price Group");
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 50); // 50%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(BETFNPriceMgtHeader);
        PostPriceMgt(BETFNPriceMgtHeader);

        // [THEN] Stock value entries must exist
        BETFNPostedPriceMgtHeader.Reset();
        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceMgtHeader."No.");
        BETFNPostedPriceMgtHeader.FindFirst();

        BETFNPostedPriceMgtDtlLn.Reset();
        BETFNPostedPriceMgtDtlLn.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
        BETFNPostedPriceMgtDtlLn.FindSet();
        repeat
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.SetRange("Item No.", BETFNPostedPriceMgtDtlLn."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", BETFNPostedPriceMgtDtlLn."Variant Code");
            ItemLedgerEntry.FindSet();
            repeat
                Clear(OldValuationPrice);
                Clear(NewValuationPrice);

                BETFNStockValueEntry.Reset();
                BETFNStockValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNStockValueEntry.SetFilter("Document No.", '<>%1', BETFNPostedPriceMgtHeader."No.");
                if not BETFNStockValueEntry.IsEmpty() then begin
                    BETFNStockValueEntry.CalcSums("Valuation Price");
                    OldValuationPrice := BETFNStockValueEntry."Valuation Price";
                end else
                    Clear(OldValuationPrice);

                NewValuationPrice := BETFNPostedPriceMgtDtlLn."New Gross Sales Price (LCY)" - OldValuationPrice;

                BETFNStockValueEntry.Reset();
                BETFNStockValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNStockValueEntry.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
                BETFNStockValueEntry.FindFirst();
                BETFNStockValueEntry.TestField("Posting Date", WorkDate());
                BETFNStockValueEntry.TestField("Item No.", ItemLedgerEntry."Item No.");
                BETFNStockValueEntry.TestField("Variant Code", ItemLedgerEntry."Variant Code");
                BETFNStockValueEntry.TestField("Location Code", ItemLedgerEntry."Location Code");
                BETFNStockValueEntry.TestField("Item Ledger Entry Type", ItemLedgerEntry."Entry Type");
                BETFNStockValueEntry.TestField("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNStockValueEntry.TestField(Positive, ItemLedgerEntry.Positive);
                BETFNStockValueEntry.TestField("Stock Value Entry Type", BETFNStockValueEntry."Stock Value Entry Type"::Reduction);
                BETFNStockValueEntry.TestField("Valued Quantity", ItemLedgerEntry."Remaining Quantity");
                BETFNStockValueEntry.TestField("Valuation Price", NewValuationPrice);
                BETFNStockValueEntry.TestField("Sales Stock Value", BETFNStockValueEntry."Valued Quantity" * BETFNStockValueEntry."Valuation Price");
                BETFNStockValueEntry.TestField("Reduction (Expected)", -BETFNStockValueEntry."Sales Stock Value");
                BETFNStockValueEntry.TestField("Reduction (Actual)", 0);
                BETFNStockValueEntry.TestField("Reduction Quantity", ItemLedgerEntry."Remaining Quantity");
                BETFNStockValueEntry.TestField(Expected, true);
                BETFNStockValueEntry.TestField("Equation Location Code", ItemLedgerEntry."BET FN Equation Location Code");
                BETFNStockValueEntry.TestField("Size Run", ItemLedgerEntry."BET FN Size Run");
                BETFNStockValueEntry.TestField(Size, ItemLedgerEntry."BET FN Size");
                BETFNStockValueEntry.TestField(Colour, ItemLedgerEntry."BET FN Colour");
                BETFNStockValueEntry.TestField("GTIN Code", ItemLedgerEntry."BET FN GTIN Code");
                BETFNStockValueEntry.TestField("Serial No.", ItemLedgerEntry."Serial No.");
                BETFNStockValueEntry.TestField("Lot No.", ItemLedgerEntry."Lot No.");
            until ItemLedgerEntry.Next() = 0;
        until BETFNPostedPriceMgtDtlLn.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerFinish,MsgHandler')]
    procedure CheckPriceCorrectionAndReductionExpected()
    var
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNPriceMgtLine: Record "BET FN Price Mgt Line";
        BETFNPostedPriceMgtHeader: Record "BET FN Posted Price Mgt Header";
        BETFNPostedPriceMgtDtlLn: Record "BET FN Posted Price Mgt Dtl Ln";
        BETFNPriceMgtEntry: Record "BET FN Price Mgt Entry";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNStockValueEntry: Record "BET FN Stock Value Entry";
        PriceListLine: Record "Price List Line";
        PriceListHeader: Record "Price List Header";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post price management and check Price Correction field and Reduction (Expected)

        Initialize();
        SetFNSetupReductionLevel(0); // item reduction
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");
        PriceListHeader.Get(LibraryPriceCalculation.SetDefaultPriceList(Enum::"Price Type"::Sale, Enum::"Price Source Group"::Customer));
        SetPriceMgtSalesPriceListType(Enum::"BET FN Item Creation Pr Lt Typ"::"Default Price List");

        // [GIVEN] Create new price management
        BETFNLibraryInventory.CreateItemWithDifferentVariants(Item, ItemVariant, 0);
        CreatePriceManagementHeader(BETFNPriceMgtHeader, 0D, '');
        BETFNPriceMgtHeader."Price Correction" := true;
        BETFNPriceMgtHeader.Modify();

        // Create variant prices
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.DeleteAll();
        AddItemVariantSalesPricesV16(PriceListHeader, Item, BETFNPriceMgtHeader, 100, 10);

        AddStockForItem(Item, 100, BETFNPriceMgtHeader."Customer Price Group");
        CreatePriceManagementLine(BETFNPriceMgtHeader, BETFNPriceMgtLine, Item."No.");
        BETFNPriceMgtLine.Validate("Reduction Method", BETFNPriceMgtLine."Reduction Method"::"Reduction %");
        BETFNPriceMgtLine.Validate(Value, 50); // 50%
        BETFNPriceMgtLine.Modify(true);

        // [WHEN] Post new price management
        FinishAndReleasePriceMgt(BETFNPriceMgtHeader);
        PostPriceMgt(BETFNPriceMgtHeader);

        // [THEN] Price Correction must be true at Posted Price Mgt
        BETFNPostedPriceMgtHeader.Reset();
        BETFNPostedPriceMgtHeader.SetRange("Source Document No.", BETFNPriceMgtHeader."No.");
        BETFNPostedPriceMgtHeader.FindFirst();
        BETFNPostedPriceMgtHeader.TestField("Price Correction", true);

        BETFNPostedPriceMgtDtlLn.Reset();
        BETFNPostedPriceMgtDtlLn.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
        BETFNPostedPriceMgtDtlLn.FindSet();
        repeat
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.SetRange("Item No.", BETFNPostedPriceMgtDtlLn."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", BETFNPostedPriceMgtDtlLn."Variant Code");
            ItemLedgerEntry.FindSet();
            repeat
                // [THEN] Price Correction must be true and Reduction (Expected) = 0 at Stock Value Entry
                BETFNStockValueEntry.Reset();
                BETFNStockValueEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNStockValueEntry.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
                BETFNStockValueEntry.FindFirst();
                BETFNStockValueEntry.TestField("Price Correction", true);
                BETFNStockValueEntry.TestField("Reduction (Expected)", 0);

                // [THEN] Price Correction must be true at Price Mgt Entry
                BETFNPriceMgtEntry.Reset();
                BETFNPriceMgtEntry.SetRange("Item Ledger Entry No.", ItemLedgerEntry."Entry No.");
                BETFNPriceMgtEntry.SetRange("Document No.", BETFNPostedPriceMgtHeader."No.");
                BETFNPriceMgtEntry.FindFirst();
                BETFNPriceMgtEntry.TestField("Price Correction", true);
            until ItemLedgerEntry.Next() = 0;
        until BETFNPostedPriceMgtDtlLn.Next() = 0;

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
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

    local procedure SetPriceMgtSalesPriceListType(NewType: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Price Mgt Sales Price List" := NewType;
        BETFNFashionSetup.Modify();
    end;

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
        Clear(LibraryInventory);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, '', Quantity);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    local procedure FinishAndReleasePriceMgt(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header")
    var
        BETFNPriceMgt: Codeunit "BET FN Price Mgt";
    begin
        // Release
        BETFNPriceMgt.FinishProcessing(BETFNPriceMgtHeader);
        BETFNPriceMgt.ReleasePriceManagement(BETFNPriceMgtHeader);
    end;

    local procedure PostPriceMgt(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header")
    var
        BETFNPostingPriceMgt: Codeunit "BET FN Posting Price Mgt";
    begin
        // Post
        BETFNPostingPriceMgt.Run(BETFNPriceMgtHeader);
    end;

    local procedure GetRoundedPrice(Price: Decimal; BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line"): Decimal
    var
        BETFNRoundedPricesLine: Record "BET FN Rounded Prices Line";
        Item: Record Item;
    begin
        // Get rounded price
        Item.Get(BETFNPriceMgtDetailLine."Item No.");

        BETFNRoundedPricesLine.Reset();
        BETFNRoundedPricesLine.SetCurrentKey("Rounded Price Code", "Price To");
        BETFNRoundedPricesLine.SetFilter("Price To", '>=%1', Price);
        if BETFNRoundedPricesLine.FindFirst() then
            exit(BETFNRoundedPricesLine."Price On Label")
        else
            exit(Price);
    end;

    /// <summary>
    /// Find first sales price
    /// </summary>
    local procedure FindFirstSalesPriceV16(var PriceListLine: Record "Price List Line"; Item: Record Item; ItemVariant: Record "Item Variant"; CustPriceGr: Code[10])
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", CustPriceGr);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        if ItemVariant.Code <> '' then
            PriceListLine.SetRange("Variant Code", ItemVariant.Code);
        PriceListLine.FindFirst();
    end;

    /// <summary>
    /// Add sales price for each variant. Increase price by 10%.
    /// </summary>
    /// <param name="Item"></param>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="BaseUnitPrice"></param>
    local procedure AddItemVariantSalesPricesV16(PriceListHeader: Record "Price List Header"; Item: Record Item; BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; BaseUnitPrice: Decimal; IncrementBy: Decimal)
    var
        ItemVariant: Record "Item Variant";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListLine: Record "Price List Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NextLineNo: Integer;
        NullGuid: Guid;
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", Item."No.");
        ItemVariant.FindSet();
        repeat
            CustomerPriceGroup.Get(BETFNPriceMgtHeader."Customer Price Group");

            NextLineNo := 0;
            BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine,
                                NextLineNo, // LineNo = 0
                                PriceListHeader.Code, // PriceListCode
                                PriceListLine."Price Type"::Sale, // PriceType
                                PriceListLine."Source Type"::"Customer Price Group", // SourceType
                                '', // ParentSourceNo
                                BETFNPriceMgtHeader."Customer Price Group", // SourceNo
                                PriceListLine."Amount Type"::Price, // AmountType
                                PriceListLine."Asset Type"::Item, // AssetType
                                Item."No.", // AssetNo
                                ItemVariant.Code, // VariantCode
                                0D, // StartingDate
                                0D, // EndingDate
                                BaseUnitPrice, // PriceValue
                                0, // DiscountValue
                                PriceListLine.Status::Active,
                                '', // CurrencyCode -> always LCY
                                '', // Unit of Measure Code
                                0,
                                CustomerPriceGroup."Price Includes VAT",
                                Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
                                '', // BET FN Source No
                                0, // BET FN Source Line No
                                NullGuid // BET FN Source ID
                                ); // Suggested Retail Price
            BaseUnitPrice := BaseUnitPrice + IncrementBy;
        until ItemVariant.Next() = 0;
    end;

    local procedure SetFNSetupReductionLevel(Level: Option)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Default Reduction Level" := Level;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Create Price Management Header
    /// </summary>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="RedDate"></param>
    /// <param name="CustPriceGroupCode"></param>
    internal procedure CreatePriceManagementHeader(var BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; RedDate: Date; CustPriceGroupCode: Code[10])
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNPriceMgtHeader.Init();
        BETFNPriceMgtHeader."No." := '';
        BETFNPriceMgtHeader.Insert(true);
        if RedDate <> 0D then
            BETFNPriceMgtHeader.Validate("Reduction Date", RedDate)
        else
            BETFNPriceMgtHeader.Validate("Reduction Date", WorkDate());
        if CustPriceGroupCode <> '' then
            BETFNPriceMgtHeader.Validate("Customer Price Group", CustPriceGroupCode)
        else
            BETFNPriceMgtHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        BETFNPriceMgtHeader.Modify();
    end;

    /// <summary>
    /// Create price management line
    /// </summary>
    /// <param name="BETFNPriceMgtHeader"></param>
    /// <param name="BETFNPriceMgtLine"></param>
    /// <param name="ItemNo"></param>
    procedure CreatePriceManagementLine(BETFNPriceMgtHeader: Record "BET FN Price Mgt Header"; var BETFNPriceMgtLine: Record "BET FN Price Mgt Line"; ItemNo: Code[20])
    var
        ExistPriceManagementLine: Record "BET FN Price Mgt Line";
        NextLineNo: Integer;
    begin
        ExistPriceManagementLine.Reset();
        ExistPriceManagementLine.SetRange("Document No.", BETFNPriceMgtHeader."No.");
        if ExistPriceManagementLine.FindLast() then
            NextLineNo := ExistPriceManagementLine."Line No." + 10000
        else
            NextLineNo := 10000;

        BETFNPriceMgtLine.Init();
        BETFNPriceMgtLine."Document No." := BETFNPriceMgtHeader."No.";
        BETFNPriceMgtLine."Line No." := NextLineNo;
        BETFNPriceMgtLine.Validate("Item No.", ItemNo);
        BETFNPriceMgtLine.Insert(true);
    end;

    #endregion helpers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series for Retail Price Reductions Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Retail Price Reductions", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Validate("Posted Retail Price Reductions", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Clear item journal. FN tests post with the 1st journal and post any captured lines with it
        BETFNHelpersSetup.DeleteItemJournalLines();

        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);
        BETFNLibraryWarehouse.SetupCentralWarehouseRetail(false, false, false, false, false);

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

