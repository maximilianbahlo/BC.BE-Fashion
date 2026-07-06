namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Warehouse.Setup;
codeunit 92101 "Storemanager ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryInventory: Codeunit "Library - Inventory";
        TransferScenario: Codeunit "TransferScenario";
        InventoryScenario: Codeunit "InventoryScenario";
        Assert: Codeunit Assert;
        IsInitialized, GotSTMSetup : Boolean;
        ExpectedStoreCode: Code[10];
        ExpectedInventory: Decimal;

    [Test]
    procedure CreateAutoWarehouseReceiptAfterTransferOrderShipment()
    var
        TransferHeader: Record "Transfer Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        FromLocation, ToLocation, InTransitLocation : Record Location;
    begin
        // [FEATURE] [storemanager] [warehouse] [transfer]
        // [SCENARIO] if the storemanager setup specifies that a warehouse receipt should be created automatically after a transfer order is shipped, then a warehouse receipt have to be created.
        Initialize();

        //[GIVEN] Setup the Storemanager
        this.GetStoreManagerSetup(BETFNMobStoremanagerSetup);
        BETFNMobStoremanagerSetup.Validate("Auto Warehouse Receipt", true);
        BETFNMobStoremanagerSetup.Modify(true);

        // [GIVEN] Create Locations
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        ToLocation.Validate("Require Receive", true);
        ToLocation.Modify(true);

        // [GIVEN] Create Transfer Order
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] Post Transfer Order Shipment
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [THEN] Warehouse Receipt is created
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("BET FN Source Type", Database::"Transfer Line");
        WarehouseReceiptHeader.SetRange("BET FN Source No", TransferHeader."No.");
        Assert.IsFalse(WarehouseReceiptHeader.IsEmpty(), 'Warehouse Receipt was not created');
    end;

    [Test]
    [HandlerFunctions('MobileItemInfoPageHandler')]
    procedure MobileItemInfoScanUsesWarehouseEmployeeDefaultLocation()
    var
        ItemJournalLine: Record "Item Journal Line";
        Item: Record Item;
        ItemReference: Record "Item Reference";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNMobileItemInfScn: TestPage "BET FN Mobile Item Inf Scn";
    begin
        // [FEATURE] [storemanager] [mobile-item-info]
        // [SCENARIO] Scanning an item in Mobile Item Info uses the current user's default warehouse employee location.
        Initialize();

        // [GIVEN] A fashion item with a GTIN barcode.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Item No.", ItemVariant."Item No.");
        ItemReference.SetRange("Variant Code", ItemVariant.Code);
        ItemReference.FindFirst();

        // [GIVEN] Exactly one default warehouse employee location for the current user.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, true);
        ExpectedStoreCode := WarehouseEmployee."Location Code";

        // [GIVEN] Inventory exists in that location.
        ExpectedInventory := 5;
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", ExpectedStoreCode, '', ExpectedInventory);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify(true);
        Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

        // [WHEN] The barcode is entered on the Mobile Item Info scan page.
        BETFNMobileItemInfScn.OpenEdit();
        BETFNMobileItemInfScn.Barcode.SetValue(ItemReference."Reference No.");

        // [THEN] The opened Mobile Item Info page shows the default store location and inventory.
        BETFNMobileItemInfScn.Close();
    end;

    local procedure GetStoreManagerSetup(var MobStoremanagerSetup: Record "BET FN Mob Storemanager Setup")
    begin
        if GotSTMSetup then
            exit;

        MobStoremanagerSetup.Get();
        GotSTMSetup := true;
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Activate FN default checks
        BETFNFashionInitialize.EnableDefaultFNChecks();

        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        IsInitialized := true;
        Commit();
    end;

    [PageHandler]
    procedure MobileItemInfoPageHandler(var BETFNMobileItemInfo: TestPage "BET FN Mobile Item Info")
    begin
        BETFNMobileItemInfo."Location Code".AssertEquals(ExpectedStoreCode);
        BETFNMobileItemInfo."Inventory on Store".AssertEquals(ExpectedInventory);
        BETFNMobileItemInfo.Close();
    end;
}

