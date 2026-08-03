namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Document;
using Microsoft.Pricing.Calculation;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Journal;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Inventory.Posting;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
// [FEATURE] [Inventory] [WHS]
codeunit 92017 "Warehouse ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InventoryScenario: Codeunit "InventoryScenario";
        WarehouseHelper: Codeunit "WarehouseHelper";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        WhseShipmentScenario: Codeunit "WhseShipmentScenario";
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        LibraryPurchase: Codeunit "Library - Purchase";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        DefaultShipmentLocationCode: Code[10];
        DefaultReceiveLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure CheckFashionAttributesOnWarehouseEntries()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on posted warehouse entry.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        // [THEN] Fashion attributes must be filled on warehouse entry
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.FindLast();
        WarehouseEntry.TestField("BET FN Size Run", ItemVariant."BET FN Size Run");
        WarehouseEntry.TestField("BET FN Size", ItemVariant."BET FN Size");
        WarehouseEntry.TestField("BET FN Colour", ItemVariant."BET FN Colour");
    end;


    [Test]
    procedure CheckFashionAttributesOnBinContent()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        BinContent: Record "Bin Content";
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on the created bin content.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        // [THEN] Fashion attributes must be filled on warehouse entry
        BinContent.Get(Location.Code, Bin.Code, Item."No.", ItemVariant.Code, Item."Base Unit of Measure");
        BinContent.TestField("BET FN Size Run", ItemVariant."BET FN Size Run");
        BinContent.TestField("BET FN Size", ItemVariant."BET FN Size");
        BinContent.TestField("BET FN Colour", ItemVariant."BET FN Colour");
        BinContent.TestField("BET FN Item Category Code", Item."Item Category Code");
        BinContent.TestField("BET FN Item Description", Item.Description);
        BinContent.TestField("BET FN Item No 2", Item."No. 2");
    end;

    [Test]
    procedure UseItemJnlPostLineFN()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Use codeunit 5079440 "Item Jnl.-Post Line FN" to post a item jnl line with whse posting.

        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Create location with bin
        // LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        // LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        LibraryWarehouse.CreateFullWMSLocation(Location, 1);
        Bin.Reset();
        Bin.SetRange("Zone Code", 'PICK');
        Bin.SetRange("Location Code", Location.Code);
        Bin.FindFirst();

        // Setup Whse Journal
        WarehouseHelper.InitMDEWhseJournal(Location.Code);

        // [WHEN] Post pos. adjustment
        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateAndPostItemJournalLine2(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        // [THEN] ILE must exist
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Location Code", Location.Code);
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::"Positive Adjmt.");
        ItemLedgerEntry.FindLast();

        // [THEN] Whse Entry must exist
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.SetRange(Quantity, 1);
        WarehouseEntry.SetRange("BET FN Item Ledger Entry No", ItemLedgerEntry."Entry No."); // wird mit durchgebucht
        Assert.RecordIsNotEmpty(WarehouseEntry);

        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Location."Adjustment Bin Code");
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.SetRange(Quantity, -1);
        Assert.RecordIsNotEmpty(WarehouseEntry);

        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + 1, ItemLedgerEntry.Count(), 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + 2, WarehouseEntry.Count(), 'Abweichung in Posten'); // 1 adjustment bin, 1 pos. adjustment

        // teardown
        BETFNHelpersSetup.DisableFNWhseEntryPosting()
    end;

    [Test]
    procedure ForbidCronusWhseShipmentPostingCodeunit()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Forbid cronus whse shipment posting codeunit (5673). #24

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [WHEN] Create sales order with warehouse shipment.
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment.
        // [THEN] Throw error because codeunit is not allowed.
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        asserterror WhseShipmentScenario.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, false);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure ForbidCronusWhseReceiptPostingCodeunit()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Forbid cronus whse receipt posting codeunit (5670). #24

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create purchase order with warehouse receipt.
        Location.Get(GetDefaultReceiveLocationCode()); // Require Receive
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        // [WHEN] Post warehouse receipt.
        // [THEN] Throw error because codeunit is not allowed.
        asserterror PurchaseScenario.ReceiveWarehouseDocumentCronus(PurchaseHeader."No.", 0, false);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure UpdateAddressOnWhseShipment()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Update adress on Warehouse Shipment after shipping address has been changed on Sales Order. FN Bug #14974.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        // [GIVEN] Create sales order with warehouse shipment.
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Change address on Sales Order.
        SalesHeader.Validate("Ship-to Address", 'Bornaer Str. 19');
        SalesHeader.Validate("Ship-to City", 'Leipzig');
        SalesHeader.Validate("Ship-to Post Code", '04229');
        SalesHeader.Validate("Ship-to Country/Region Code", 'DE');
        SalesHeader.Modify();

        // [THEN] Address has been updated on Warehouse Shipment.
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetCurrentKey("BET FN Source Type", "BET FN Source Subtype", "BET FN Source No");
#pragma warning disable AA0210
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
#pragma warning restore AA0210
        WarehouseShipmentHeader.SetRange("BET FN Source Type", Database::"Sales Line");
        WarehouseShipmentHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type".AsInteger());
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindFirst();
        Assert.AreEqual(SalesHeader."Ship-to Address", WarehouseShipmentHeader."BET FN Ship To Address", '');
        Assert.AreEqual(SalesHeader."Ship-to City", WarehouseShipmentHeader."BET FN Ship To City", '');
        Assert.AreEqual(SalesHeader."Ship-to Post Code", WarehouseShipmentHeader."BET FN Ship To Posting Code", '');
        Assert.AreEqual(SalesHeader."Ship-to Country/Region Code", WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code", '');

        // teardown
        BETFNHelpersSetup.EnableUnitPriceCheckInSalesDocument();
    end;

    #region helpers

    local procedure GetDefaultShipmentLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultShipmentLocationCode <> '' then
            exit(DefaultShipmentLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        DefaultShipmentLocationCode := Location.Code;
        exit(DefaultShipmentLocationCode);
    end;

    local procedure GetDefaultReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultReceiveLocationCode <> '' then
            exit(DefaultReceiveLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        DefaultReceiveLocationCode := Location.Code;
        exit(DefaultReceiveLocationCode);
    end;

    local procedure CreateAndPostItemJournalLine(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[20]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Bin Code", Bin);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    local procedure CreateAndPostItemJournalLine2(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[20]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        // Post Item Jnl Line with FN Posting codeunit.
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Bin Code", Bin);
        ItemJournalLine.Modify();
        Codeunit.Run(Codeunit::"BET FN Item Journal Post Ln FN", ItemJournalLine);
    end;

    #endregion helpers

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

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
}



