namespace BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Inventory.Setup;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Inventory.Lot;

codeunit 92113 "Default Lot ITest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    Access = Internal;

    var
        InventorySetup: Record "Inventory Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        InventoryScenario: Codeunit "InventoryScenario";
        LibraryDefaultLot: Codeunit "DefaultLotFixture";
        LibraryUtility: Codeunit "Library - Utility";
        IsInitialized: Boolean;

    [Test]
    procedure CreateDefaultLots()
    var
        TempDefaultLotHeader: Record "Default Lot Header" temporary;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        DefaultLotSelectItem: Codeunit "Default Lot Select Item";
        IDefaultLotProcessing: Interface "I Default Lot Select";
        Assert: Codeunit Assert;
        NoDefaultLotErr: Label 'No default lot found.', Locked = true;
        DefaultLotsToCreate: Integer;
        i: Integer;
    begin
        //[FEATURE] [Inventory] [Lot]
        //[SCENARIO] Crteate Default Lots

        DefaultLotsToCreate := 10;
        Initialize();

        //[GIVEN] Delete Default Lot Setup
        LibraryDefaultLot.DeleteDefaultLots();
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        LibraryUtility.UpdateSetupNoSeriesCode(Database::"Inventory Setup", InventorySetup.FieldNo("BET FN Default Lot Nos."));

        //[GIVEN] Create a new Default Lot Setup
        for i := 1 to DefaultLotsToCreate do
            LibraryDefaultLot.CreateDefaultLotsForItem(Item);

        //[WHEN] 
        Vendor.Get(Item."Vendor No.");
        IDefaultLotProcessing := DefaultLotSelectItem;
        IDefaultLotProcessing.GetDefaultLots(Item, TempDefaultLotHeader);

        //[THEN] 
        TempDefaultLotHeader.Reset();
        Assert.IsFalse(TempDefaultLotHeader.IsEmpty(), NoDefaultLotErr);
    end;

    local procedure Initialize()
    begin
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        IsInitialized := true;
    end;

}


