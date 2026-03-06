namespace BeTerna.Fashion.Test.Inventory;

using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Journal;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Posting;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
/// <summary>
/// Contains Tests for in season item tracking.
/// </summary>
codeunit 92034 "Item Season Tracking ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InventoryScenario: Codeunit "InventoryScenario";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        DefaultSimpleLocationCode: Code[10];
        DefaultBinMandatoryLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure ActiveItemTrackingField()
    var
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Location: Record Location;
    begin
        // [FEATURE] [in season item tracking]
        // [SCENARIO] Check InsertInSeasonFromItemLedgerEntry(ItemLedgerEntry). 
        // Create item jnl line with purchase order and check if entries are inserted in In Season Item Tracking.

        Initialize();

        // [GIVEN] Create Location and Purchase Order
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        //[WHEN] Post Purchase Document
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        //[THEN] Entries have to be inserted in table In Season Item Tracking from Purchase Line
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseLine);
        PurchaseLine.FindSet();
        repeat
            BETFNInSeasonItemTrkg.Reset();
            BETFNInSeasonItemTrkg.SetRange("Item No.", PurchaseLine."No.");
            Assert.RecordIsNotEmpty(BETFNInSeasonItemTrkg);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure DeactiveItemTrackingField()
    var
        Item: Record Item;
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Location: Record Location;
    begin
        // [FEATURE] [in season item tracking]
        // [SCENARIO] Check InsertInSeasonFromItemLedgerEntry(ItemLedgerEntry). 
        // Create item jnl line with purchase order, modify Item field "BET FN In Seas Item Trkg Activ" to false, 
        // and check if entries are deleted from In Season Item Tracking table.

        Initialize();

        //[GIVEN] Create Purchase Order
        Location.Get(GetDefaultSimpleLocationCode());
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseLine);
        PurchaseLine.FindSet();

        //[GIVEN] Modify field "BET FN In Seas Item Trkg Activ" to false
        repeat
            Item.LockTable();
            Item.Get(PurchaseLine."No.");
            Item.Validate("BET FN In Seas Item Trkg Activ", false);
            Item.Modify();
        until PurchaseLine.Next() = 0;

        //[WHEN] Post Purchase Document
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        //[THEN] Entries have to be deleted in table In Season Item Tracking from Purchase Line
        PurchaseLine.FindSet();
        repeat
            BETFNInSeasonItemTrkg.Reset();
            BETFNInSeasonItemTrkg.SetRange("Item No.", Item."No.");
            Assert.RecordIsEmpty(BETFNInSeasonItemTrkg);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ValidateTrueInSeasonItemTrkgActiv()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
        BETFNInSeasonCtrlgMgt: Codeunit "BET FN In Season Ctrlg Mgt";
    begin
        // [FEATURE] [in season item tracking]
        // [SCENARIO] Check validate trigger from Item field "BET FN In Seas Item Trkg Activ". 
        //Create and post item jnl line with positive adjustment, modify Item field "BET FN In Seas Item Trkg Activ" to true, 
        //and check if entries are inserted retroactively to In Season Item Tracking table.

        Initialize();

        //[GIVEN] Create Location, Bin and Item
        Location.Get(GetDefaultBinMandatoryLocationCode());
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        //[GIVEN] Item field "BET FN In Seas Item Trkg Activ", so we make sure it is set to false at begining of testing
        Item.LockTable();
        Item.Validate("BET FN In Seas Item Trkg Activ", false);
        Item.Modify();
        BETFNInSeasonItemTrkg.Reset();
        BETFNInSeasonItemTrkg.SetRange("Item No.", Item."No.");
        Assert.RecordIsEmpty(BETFNInSeasonItemTrkg);

        //[GIVEN] Create and post Item Journal Line with positive adjustment
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        //[WHEN] Modify Item field "BET FN In Seas Item Trkg Activ" to true
        Item.LockTable();
        Item.Validate("BET FN In Seas Item Trkg Activ", true);
        Item.Modify();
        BETFNInSeasonCtrlgMgt.InsertInSeasonFromItemLedgerEntries(Item);

        //[THEN] Etries are inserted retroactively to In Season Item Tracking table
        BETFNInSeasonItemTrkg.Reset();
        BETFNInSeasonItemTrkg.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNInSeasonItemTrkg);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure ValidateFalseInSeasonItemTrkgActiv()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        BETFNInSeasonItemTrkg: Record "BET FN In Season Item Trkg";
    begin
        // [FEATURE] [in season item tracking]
        // [SCENARIO] Check validate trigger from Item field "BET FN In Seas Item Trkg Activ". 
        //Create and post item jnl line with positive adjustment, modify Item field "BET FN In Seas Item Trkg Activ" to false, 
        //and check if entries are deleted retroactively from In Season Item Tracking table.

        Initialize();

        //[GIVEN] Create Location, Bin and Item
        Location.Get(GetDefaultBinMandatoryLocationCode());
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        //[GIVEN] Create and post Item Journal Line with positive adjustment
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        //[WHEN] Modify Item field "BET FN In Seas Item Trkg Activ" to false
        Item.LockTable();
        Item.Validate("BET FN In Seas Item Trkg Activ", false);
        Item.Modify();

        //[THEN] Etries are deleted retroactively to In Season Item Tracking table
        BETFNInSeasonItemTrkg.Reset();
        BETFNInSeasonItemTrkg.SetRange("Item No.", Item."No.");
        Assert.RecordIsEmpty(BETFNInSeasonItemTrkg);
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

    local procedure GetDefaultBinMandatoryLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultBinMandatoryLocationCode <> '' then
            exit(DefaultBinMandatoryLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        DefaultBinMandatoryLocationCode := Location.Code;
        exit(DefaultBinMandatoryLocationCode);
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

    #endregion

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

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
    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;
    #endregion handlers


}


