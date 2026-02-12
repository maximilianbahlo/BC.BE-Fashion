namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Location;
using BeTerna.Fashion.Test.LazySetup;
codeunit 92101 "BET FN Storemanager"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        IsInitialized, GotSTMSetup : Boolean;
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        Assert: Codeunit Assert;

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
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] Post Transfer Order Shipment
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [THEN] Warehouse Receipt is created
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("BET FN Source Type", Database::"Transfer Line");
        WarehouseReceiptHeader.SetRange("BET FN Source No", TransferHeader."No.");
        Assert.IsTrue(WarehouseReceiptHeader.FindFirst(), 'Warehouse Receipt was not created');
    end;

    local procedure GetStoreManagerSetup(var BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup")
    begin
        if GotSTMSetup then
            exit;

        BETFNMobStoremanagerSetup.Get();
        GotSTMSetup := true;
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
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
}