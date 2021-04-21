/// <summary>
/// General unit tests for be-commerce.
/// [FEATURE] [be-commerce]
/// </summary>
codeunit 92029 "BET FN Webshop"
{

    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        BETFNHTTPSetup: Record "BET FN HTTP Setup";
        BETFNWSChannel: Record "BET FN WS Channel";
        Assert: Codeunit Assert;
        BETFNLibraryWebshop: Codeunit "BET FN Library - Webshop";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryMarketing: Codeunit "Library - Marketing";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySales: Codeunit "Library - Sales";
        isInitialized: Boolean;

    #region webshop item

    [Test]
    procedure CreateWebshopItem()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNWSItemSelection: Record "BET FN WS Item Selection";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create a webshop item.

        Initialize();

        // [WHEN] create an webshop item.
        BETFNLibraryWebshop.CreateWebshopItem(Item, ItemVariant);

        // [THEN] Assigned webshop line for item must exist.
        BETFNWSItemSelection.Reset();
        BETFNWSItemSelection.Setrange("Webshop Channel Code", BETFNWSChannel.Code);
        BETFNWSItemSelection.Setrange("Source Type", Database::Item);
        BETFNWSItemSelection.Setrange("Source Code 1", Item."No.");
        BETFNWSItemSelection.Setrange("Source Code 2", '');
        BETFNWSItemSelection.Setrange("Source Code 3", '');
        BETFNWSItemSelection.FindFirst();

        BETFNWSItemSelection.TestField(Indentation, 0);
        // BETFNWSItemSelection.TestField(Description, Item.Description);
        BETFNWSItemSelection.TestField("Webshop Item", true);
        BETFNWSItemSelection.TestField("Item No. 2", Item."No. 2");

        // [THEN] Assigned webshop line for assigned colours must exist.

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", Item."No.");
        BETFNColoursAssigned.FindSet();
        repeat
            BETFNWSItemSelection.Reset();
            BETFNWSItemSelection.Setrange("Webshop Channel Code", BETFNWSChannel.Code);
            BETFNWSItemSelection.Setrange("Source Type", Database::"BET FN Colours Assigned");
            BETFNWSItemSelection.Setrange("Source Code 1", BETFNColoursAssigned."Item No.");
            BETFNWSItemSelection.Setrange("Source Code 2", BETFNColoursAssigned."Colour Code");
            BETFNWSItemSelection.Setrange("Source Code 3", '');
            BETFNWSItemSelection.FindFirst();

            BETFNWSItemSelection.TestField(Indentation, 1);
            // BETFNWSItemSelection.TestField(Description, Item.Description);            
            BETFNWSItemSelection.Testfield("Webshop Item", true);
            BETFNWSItemSelection.Testfield("Item No. 2", Item."No. 2");

        until BETFNColoursAssigned.Next() = 0;

        // [THEN] Assigned webshop line for item variant must exist.

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", BETFNColoursAssigned."Item No.");
        ItemVariant.FindSet();
        repeat
            BETFNWSItemSelection.Reset();
            BETFNWSItemSelection.Setrange("Webshop Channel Code", BETFNWSChannel.Code);
            BETFNWSItemSelection.Setrange("Source Type", Database::"Item Variant");
            BETFNWSItemSelection.Setrange("Source Code 1", ItemVariant."Item No.");
            BETFNWSItemSelection.Setrange("Source Code 2", ItemVariant.Code);
            BETFNWSItemSelection.Setrange("Source Code 3", '');
            BETFNWSItemSelection.FindFirst();

            BETFNWSItemSelection.TestField(Indentation, 2);
            BETFNWSItemSelection.Testfield("Item No.", Item."No.");
            // BETFNWSItemSelection.TestField(Description, Item.Description);

            BETFNWSItemSelection.TestField("Size Run", ItemVariant."BET FN Size Run");
            BETFNWSItemSelection.TestField(Size, ItemVariant."BET FN Size");
            BETFNWSItemSelection.TestField("Variant Code", ItemVariant.Code);

            BETFNColoursAssigned.Get(ItemVariant."Item No.", ItemVariant."BET FN Colour");
            BETFNWSItemSelection.TestField(Colour, BETFNColoursAssigned."Colour Code");
            BETFNWSItemSelection.TestField("Colour Description", BETFNColoursAssigned."Colour Description");
            BETFNWSItemSelection.Testfield("Webshop Item", true);
            BETFNWSItemSelection.Testfield("Item No. 2", Item."No. 2");

        until ItemVariant.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure ResetWebshopItem()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNWSItemSelection: Record "BET FN WS Item Selection";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create a webshop item and disable the webshop item flag.

        Initialize();

        // [WHEN] create an webshop item.
        BETFNLibraryWebshop.CreateWebshopItem(Item, ItemVariant);
        Item.Validate("BET FN WS Item", false);
        Item.Modify();

        // [THEN] assigned webshop line must be reset.
        BETFNWSItemSelection.Reset();
        BETFNWSItemSelection.SetRange("Item No.", Item."No.");
        BETFNWSItemSelection.FindSet();
        repeat
            BETFNWSItemSelection.TestField("Manually Reset Released", true);
            BETFNWSItemSelection.TestField("Manually Reset Released by", UserId());
            BETFNWSItemSelection.TestField("Manually Reset Released at", WorkDate());
            BETFNWSItemSelection.TestField("Webshop Item", Item."BET FN WS Item");
        until BETFNWSItemSelection.Next() = 0;
    end;

    #endregion webshop item

    #region webshop change queue entry

    [Test]
    procedure ProcessWebshopChangeQueueEntry()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNHTTPRequestEntry: Record "BET FN HTTP Request Entry";
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
        BETFNWSChangeMgt: Codeunit "BET FN WS Change Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create a wcq entry and process it.

        Initialize();

        // [GIVEN] create a wcq entry.
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNBrand.Description := 'modified';
        BETFNBrand.Modify(true);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::"BET FN Brand", BETFNBrand.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Brand Command");
        BETFNWSChangeQueue.FindFirst();

        // [WHEN] process entry
        BETFNWSChangeMgt.Process(BETFNWSChangeQueue, false);

        // [THEN] entry must be processes
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::"BET FN Brand", BETFNBrand.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Brand Command");
        Assert.RecordIsNotEmpty(BETFNWSChangeQueue);
        BETFNWSChangeQueue.FindFirst();
        BETFNWSChangeQueue.TestField(Processed, true);
        BETFNWSChangeQueue.TestField(Skip, false);
        BETFNWSChangeQueue.TestField("No. of HTTP Requests", 1);

        // [THEN] http request entriy must exist
        BETFNHTTPRequestEntry.Reset();
        BETFNHTTPRequestEntry.SetRange("WS Change Queue Entry No.", BETFNWSChangeQueue."Entry No.");
        Assert.RecordCount(BETFNHTTPRequestEntry, 1);
    end;

    [Test]
    procedure ProcessWebshopChangeQueueEntryAgain()
    var
        BETFNBrand: Record "BET FN Brand";
        BETFNHTTPRequestEntry: Record "BET FN HTTP Request Entry";
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
        BETFNWSChangeMgt: Codeunit "BET FN WS Change Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create a wcq entry and process it 2x.

        Initialize();

        // [GIVEN] create a wcq entry.
        BETFNLibraryInventory.CreateBrand(BETFNBrand);
        BETFNBrand.Description := 'modified';
        BETFNBrand.Modify(true);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::"BET FN Brand", BETFNBrand.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Brand Command");
        BETFNWSChangeQueue.FindFirst();

        // [WHEN] process entry
        BETFNWSChangeMgt.Process(BETFNWSChangeQueue, false);
        BETFNWSChangeQueue.Get(BETFNWSChangeQueue."Entry No.");
        BETFNWSChangeMgt.Process(BETFNWSChangeQueue, false);

        // [THEN] entry must be processes
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::"BET FN Brand", BETFNBrand.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Brand Command");
        Assert.RecordIsNotEmpty(BETFNWSChangeQueue);
        BETFNWSChangeQueue.FindFirst();
        BETFNWSChangeQueue.TestField(Processed, true);
        BETFNWSChangeQueue.TestField(Skip, false);
        BETFNWSChangeQueue.TestField("No. of HTTP Requests", 2);

        // [THEN] 2 http request entries must exist
        BETFNHTTPRequestEntry.Reset();
        BETFNHTTPRequestEntry.SetRange("WS Change Queue Entry No.", BETFNWSChangeQueue."Entry No.");
        Assert.RecordCount(BETFNHTTPRequestEntry, 2);
    end;

    [Test]
    procedure SkipWebshopChangeQueueEntries()
    var
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
        BETFNWSChangeMgt: Codeunit "BET FN WS Change Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create 3 duplicate webshop entries and check if 2 get skipped.

        Initialize();

        // [GIVEN] create 3 duplicates.
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");

        // [WHEN] call duplicate skipper
        BETFNWSChangeMgt.SetSkipForDuplicates(BETFNWSChangeQueue, false);

        // [THEN] 2 entries must be skipped, 1 open
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, true);
        Assert.RecordCount(BETFNWSChangeQueue, 2);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, false);
        Assert.RecordCount(BETFNWSChangeQueue, 1);
    end;

    [Test]
    procedure SkipWebshopChangeQueueEntries3()
    var
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
        BETFNWSChangeMgt: Codeunit "BET FN WS Change Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create 3 duplicate webshop entries with 2 params and check if 2 get skipped.

        Initialize();

        // [GIVEN] create 3 duplicates.
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '1', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '1', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '1', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");

        // [WHEN] call duplicate skipper
        BETFNWSChangeMgt.SetSkipForDuplicates(BETFNWSChangeQueue, false);

        // [THEN] 2 entries must be skipped, 1 open
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '1', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, true);
        Assert.RecordCount(BETFNWSChangeQueue, 2);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345', '1', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, false);
        Assert.RecordCount(BETFNWSChangeQueue, 1);
    end;

    [Test]
    procedure SkipWebshopChangeQueueEntries2()
    var
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
        BETFNWSChangeMgt: Codeunit "BET FN WS Change Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create 3 different webshop entries an check if none gets skipped.

        Initialize();

        // [GIVEN] create 3 duplicates.
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_1', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_2', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        clear(BETFNWSChangeQueue);
        BETFNLibraryWebshop.CreateChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_3', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");

        // [WHEN] call duplicate skipper
        BETFNWSChangeMgt.SetSkipForDuplicates(BETFNWSChangeQueue, false);

        // [THEN] 3 entries must be open
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_1', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, false);
        Assert.RecordCount(BETFNWSChangeQueue, 1);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_2', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, false);
        Assert.RecordCount(BETFNWSChangeQueue, 1);

        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, Database::Item, '12345_3', '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
        BETFNWSChangeQueue.SetRange(Skip, false);
        Assert.RecordCount(BETFNWSChangeQueue, 1);
    end;

    [Test]
    procedure WebshopChangeQueueItem()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNWSReleaseMgt: Codeunit "BET FN WS Release Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create an webshop item and modify it.

        Initialize();

        // [WHEN] create an webshop item.
        BETFNLibraryWebshop.CreateFullWebshopItem(Item, ItemVariant, BETFNWSChannel.Code);

        // release webshop item
        BETFNWSReleaseMgt.CheckSingleItem(Item, false);

        Item.Get(Item."No.");
        Item.Validate(Description, 'modified');
        Item.Modify(true);

        // [THEN] webshop change queue entry must exist.        
        WebshopChangeQueueEntryExists(Database::Item, Item."No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Item Command");
    end;

    [Test]
    procedure WebshopChangeQueueStock()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        BETFNWSReleaseMgt: Codeunit "BET FN WS Release Mgt";
        DateTimeBuffer: DateTime;
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Update the inventory for a webshop item.

        Initialize();

        // [GIVEN] create an webshop item.
        BETFNLibraryWebshop.CreateFullWebshopItem(Item, ItemVariant, BETFNWSChannel.Code);
        BETFNWSReleaseMgt.CheckSingleItem(Item, false);

        // [WHEN] post positive adjustment
        Location.Get(BETFNWSChannel."Sales Location Code Webshop");
        DateTimeBuffer := CurrentDateTime();
        AddStockForItemVariant(ItemVariant, Location, 1);

        // [THEN] webshop change queue entry must exist.
        WebshopChangeQueueEntryExists(Database::"Item Ledger Entry", ItemVariant."Item No.", ItemVariant.Code, '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Stock Command");

        // [THEN] webshop item selection must be updated
        BETFNLibraryWebshop.CheckWebshopSelectionInventoryUpdate(Database::Item, BETFNWSChannel.Code, ItemVariant."Item No.", RoundDateTime(DateTimeBuffer, 60000 * 5));
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue,MessageHandler')]
    procedure WebshopChangeQueueStockWhseInternalMovement()
    var
        BETFNZoneAssigned: Record "BET FN Zone Assigned";
        BETFNZoneGroup: Record "BET FN Zone Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseJournalLine: Record "Warehouse journal Line";
        FromBin: Record Bin;
        ToBin: Record Bin;
        WarehouseEntry: Record "Warehouse Entry";
        BETFNWSReleaseMgt: Codeunit "BET FN WS Release Mgt";
        LocationCodeBuffer: Code[10];
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Move a webshop item from an internal zone to a zone that is not relevant for availability calculation.

        Initialize();

        // [GIVEN] create an webshop item.
        BETFNLibraryWebshop.CreateFullWebshopItem(Item, ItemVariant, BETFNWSChannel.Code);
        BETFNWSReleaseMgt.CheckSingleItem(Item, false);

        // [GIVEN] create full WMS location
        LibraryWarehouse.CreateFullWMSLocation(Location, 1);
        LocationCodeBuffer := BETFNWSChannel."Sales Location Code Webshop";
        BETFNWSChannel."Sales Location Code Webshop" := Location.Code;
        BETFNWSChannel.Modify();

        // [GIVEN] create a zone group. Add 'QC' as zone that is relevant for availability calculation.
        BETFNLibraryInventory.CreateZoneGroup(BETFNZoneGroup);
        BETFNLibraryInventory.CreateAssignedZone(BETFNZoneAssigned, BETFNZoneGroup.Code, Location.Code, 'QC');
        Location."BET FN Available Invt Zn Gr" := BETFNZoneGroup.Code;
        Location.Modify();

        // [GIVEN] purchase webshop item and post warehouse receipt
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, LibraryPurchase.CreateVendorNo());
        PurchaseHeader.validate("Location Code", BETFNWSChannel."Sales Location Code Webshop");
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Modify();
        CreatePurchaseLineWithLocation(PurchaseLine, PurchaseHeader, Item."No.", ItemVariant.Code, 1, Location.Code);
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        //LibraryWarehouse.PostWhseReceipt(WarehouseReceiptHeader);
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        // this transfers the item to zone 'PICK' (Einlagerung)
        BETFNLibraryPurchase.RegisterWhseActivity(
            WarehouseActivityLine."Activity Type"::"Put-away", DATABASE::"Purchase Line",
            WarehouseActivityLine."Source Document"::"Purchase Order", PurchaseHeader."No.", 0, '', '');

        // [WHEN] transfer item from zone 'PICK' to 'QC'
        WarehouseEntry.Reset();
        WarehouseEntry.FindLast();
        FromBin.get(WarehouseEntry."Location Code", WarehouseEntry."Bin Code");
        ToBin.Get(Location.Code, Location."To-Assembly Bin Code");
        BETFNLibraryPurchase.CreateMovementWarehouseJournalLine(WarehouseJournalLine, FromBin, ToBin, Item."No.", 1, '');
        WarehouseJournalLine.Validate("Variant Code", ItemVariant.Code);
        WarehouseJournalLine.Modify(true);
        LibraryWarehouse.RegisterWhseJournalLine(
            WarehouseJournalLine."Journal Template Name", WarehouseJournalLine."Journal Batch Name",
            WarehouseJournalLine."Location Code", false);

        // [THEN] webshop change queue entry must exist.
        WebshopChangeQueueEntryExists(Database::"Warehouse Journal Line", ItemVariant."Item No.", ItemVariant.Code, '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Stock Command");

        // [THEN] webshop item selection must be updated
        BETFNLibraryWebshop.CheckWebshopSelectionInventoryUpdate(Database::Item, BETFNWSChannel.Code, ItemVariant."Item No.", RoundDateTime(CurrentDateTime(), 60000 * 5));

        // Teardown
        BETFNWSChannel."Sales Location Code Webshop" := LocationCodeBuffer;
        BETFNWSChannel.Modify();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue,MessageHandler')]
    procedure WebshopChangeQueueStockWhseInternalMovement2()
    var
        BETFNZoneAssigned: Record "BET FN Zone Assigned";
        BETFNZoneGroup: Record "BET FN Zone Group";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseJournalLine: Record "Warehouse journal Line";
        FromBin: Record Bin;
        ToBin: Record Bin;
        Zone: Record Zone;
        WarehouseEntry: Record "Warehouse Entry";
        BETFNWSReleaseMgt: Codeunit "BET FN WS Release Mgt";
        LocationCodeBuffer: Code[10];
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Move a webshop item between zones that are relevant for availability calculation.

        Initialize();

        // [GIVEN] create an webshop item.
        BETFNLibraryWebshop.CreateFullWebshopItem(Item, ItemVariant, BETFNWSChannel.Code);
        BETFNWSReleaseMgt.CheckSingleItem(Item, false);

        // [GIVEN] create full WMS location
        LibraryWarehouse.CreateFullWMSLocation(Location, 1);
        LocationCodeBuffer := BETFNWSChannel."Sales Location Code Webshop";
        BETFNWSChannel."Sales Location Code Webshop" := Location.Code;
        BETFNWSChannel.Modify();

        // [GIVEN] create a zone group. Add all zones as zones that are relevant for availability calculation.
        BETFNLibraryInventory.CreateZoneGroup(BETFNZoneGroup);
        Zone.Reset();
        Zone.SetRange("Location Code", Location.Code);
        Zone.FindSet();
        repeat
            BETFNLibraryInventory.CreateAssignedZone(BETFNZoneAssigned, BETFNZoneGroup.Code, Location.Code, Zone.Code);
        until Zone.Next() = 0;

        Location."BET FN Available Invt Zn Gr" := BETFNZoneGroup.Code;
        Location.Modify();

        // [GIVEN] purchase webshop item and post warehouse receipt
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, LibraryPurchase.CreateVendorNo());
        PurchaseHeader.validate("Location Code", BETFNWSChannel."Sales Location Code Webshop");
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Modify();
        CreatePurchaseLineWithLocation(PurchaseLine, PurchaseHeader, Item."No.", ItemVariant.Code, 1, Location.Code);
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        //LibraryWarehouse.PostWhseReceipt(WarehouseReceiptHeader);
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        // this transfers the item to zone 'PICK' (Einlagerung)
        BETFNLibraryPurchase.RegisterWhseActivity(
            WarehouseActivityLine."Activity Type"::"Put-away", DATABASE::"Purchase Line",
            WarehouseActivityLine."Source Document"::"Purchase Order", PurchaseHeader."No.", 0, '', '');

        // [WHEN] transfer item from zone 'PICK' to 'QC'
        WarehouseEntry.Reset();
        WarehouseEntry.FindLast();
        FromBin.get(WarehouseEntry."Location Code", WarehouseEntry."Bin Code");
        ToBin.Get(Location.Code, Location."To-Assembly Bin Code");
        BETFNLibraryPurchase.CreateMovementWarehouseJournalLine(WarehouseJournalLine, FromBin, ToBin, Item."No.", 1, '');
        WarehouseJournalLine.Validate("Variant Code", ItemVariant.Code);
        WarehouseJournalLine.Modify(true);
        LibraryWarehouse.RegisterWhseJournalLine(
            WarehouseJournalLine."Journal Template Name", WarehouseJournalLine."Journal Batch Name",
            WarehouseJournalLine."Location Code", false);

        // [THEN] webshop change queue entry must not exist.
        WebshopChangeQueueEntryNotExists(Database::"Warehouse Journal Line", ItemVariant."Item No.", ItemVariant.Code, '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Stock Command");

        // [THEN] webshop item selection must be NOT updated.
        BETFNLibraryWebshop.CheckWebshopSelectionInventoryUpdate(Database::Item, BETFNWSChannel.Code, ItemVariant."Item No.", 0DT);

        // Teardown
        BETFNWSChannel."Sales Location Code Webshop" := LocationCodeBuffer;
        BETFNWSChannel.Modify();
    end;

    [Test]
    procedure WebshopChangeQueueSalesPrice()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesPrice: Record "Sales Price";
        BETFNWSDailySalesPrMgt: Codeunit "BET FN WS Daily Sales Pr Mgt";
        BETFNWSReleaseMgt: Codeunit "BET FN WS Release Mgt";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Update the sales price for a webshop item.

        Initialize();

        // [GIVEN] create an webshop item.
        BETFNLibraryWebshop.CreateFullWebshopItem(Item, ItemVariant, BETFNWSChannel.Code);
        BETFNWSReleaseMgt.CheckSingleItem(Item, false);

        // [GIVEN] modify sales price.
        SalesPrice.Reset();
        SalesPrice.SetRange("Item No.", Item."No.");
        SalesPrice.FindSet();
        repeat
            SalesPrice."Unit Price" := 1;
            SalesPrice.Modify();
        until SalesPrice.Next() = 0;

        // [WHEN] Call webshop sales price calculation.
        BETFNWSDailySalesPrMgt.CalculateSingleItem(Item);

        // [THEN] webshop change queue entry must exist.
        WebshopChangeQueueEntryExists(Database::"BET FN WS Daily Sales Price", Item."No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Price Command");
    end;

    // [Test]
    // procedure WebshopChangeQueueWebshopCategory()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueDynamicAttribute()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueFreeTextAttribute()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    [Test]
    procedure WebshopChangeQueueLocation()
    var
        Location: Record Location;
        Location2: Record Location;
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Modify a location.

        Initialize();

        // [GIVEN] create a location.

        // [WHEN] modify location description. 
        Location.get(BETFNWSChannel."Sales Location Code Webshop");
        Location2 := Location;
        Location.Address := 'modified';
        Location.Modify(true);

        // reset
        Location.Address := Location2.Address;
        Location.Modify();

        // [THEN] webshop change queue entry must exist.        
        WebshopChangeQueueEntryExists(Database::"Location", Location.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Location Command");
    end;

    [Test]
    procedure WebshopChangeQueueBrand()
    var
        BETFNBrand: Record "BET FN Brand";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Modify a brand.

        Initialize();

        // [GIVEN] create a brand.
        BETFNLibraryInventory.CreateBrand(BETFNBrand);

        // [WHEN] modify brand description. 
        BETFNBrand.Description := 'modified';
        BETFNBrand.Modify(true);

        // [THEN] webshop change queue entry must exist.        
        WebshopChangeQueueEntryExists(Database::"BET FN Brand", BETFNBrand.Code, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Brand Command");
    end;

    [Test]
    procedure WebshopChangeQueueContact()
    var
        Contact: Record Contact;
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Modify a contact.

        Initialize();

        // [GIVEN] create a contact.
        LibraryMarketing.CreatePersonContact(Contact);
        Contact.Type := Contact.Type::"BET FN BE-Commerce";
        Contact.Modify();

        // [WHEN] modify contact address.
        Contact.Address := 'modified';
        Contact.Modify(true);

        // [THEN] webshop change queue entry must exist.        
        WebshopChangeQueueEntryExists(Database::Contact, Contact."No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Contact Command");
    end;

    // [Test]
    // procedure WebshopChangeQueueWebDocProcessed()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueSalesLineCancel()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueSalesLineResetCancel()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    [Test]
    procedure WebshopChangeQueueShip()
    var
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Create and ship a sales order.

        Initialize();

        // [GIVEN] create a sales order.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        SalesHeader."BET FN WS Channel Code" := BETFNWSChannel.Code;
        SalesHeader."BET FN Order Type Variable" := BETFNWSChannel."Order Type Webshop";
        SalesHeader.Modify();

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        // [WHEN] ship warehouse shipment
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, FALSE);

        // [THEN] webshop change queue entry must exist.   
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
        PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        PostedWhseShipmentLine.FindFirst();
        WebshopChangeQueueEntryExists(Database::"Posted Whse. Shipment Line", PostedWhseShipmentLine."No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Sale Shipped Command");
    end;

    [Test]
    procedure WebshopChangeQueueInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Ship and invoice a sales order.

        Initialize();

        // [GIVEN] create and ship sales order.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        SalesHeader."BET FN WS Channel Code" := BETFNWSChannel.Code;
        SalesHeader."BET FN Order Type Variable" := BETFNWSChannel."Order Type Webshop";
        SalesHeader.Modify();

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [WHEN] post sales invoice
        SalesHeader2.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader2.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        SalesHeader2.FindLast();
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader2, TRUE, TRUE);

        // [THEN] webshop change queue entry must exist.
        WebshopChangeQueueEntryExists(Database::"Sales Invoice Line", PostedSaleInvoiceNo, '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Sale Invoiced Command");
    end;

    [Test]
    procedure WebshopChangeQueueReturn()
    var
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Ship a sales return order.

        Initialize();

        // [GIVEN] create a sales order
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, BETFNWSChannel."Sales Location Code Webshop", FALSE, '');
        SalesHeader."BET FN WS Channel Code" := BETFNWSChannel.Code;
        SalesHeader."BET FN Order Type Variable" := BETFNWSChannel."Order Type Webshop";
        SalesHeader.Modify();

        // [GIVEN] create a sales return order for the sales order.
        BETFNLibraryWebshop.CreateSalesReturnOrderForSalesOrder(SalesHeader2, SalesHeader, BETFNWSChannel."Sales Location Code Webshop");

        // [WHEN] post sales return order.
        LibrarySales.PostSalesDocument(SalesHeader2, TRUE, false); // Ship

        // [THEN] webshop change queue entry must exist.
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesHeader2."No.");
        ReturnReceiptLine.FindLast();
        WebshopChangeQueueEntryExists(Database::"Return Receipt Line", ReturnReceiptLine."Document No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update Sale Return Command");
    end;

    [Test]
    procedure WebshopChangeQueueCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        // [FEATURE] [be-commerce]
        // [SCENARIO] Ship and invoice sales return order.

        Initialize();

        // [GIVEN] create a sales order
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, BETFNWSChannel."Sales Location Code Webshop", FALSE, '');
        SalesHeader."BET FN WS Channel Code" := BETFNWSChannel.Code;
        SalesHeader."BET FN Order Type Variable" := BETFNWSChannel."Order Type Webshop";
        SalesHeader.Modify();

        // [GIVEN] create a sales return order for the sales order.
        BETFNLibraryWebshop.CreateSalesReturnOrderForSalesOrder(SalesHeader2, SalesHeader, BETFNWSChannel."Sales Location Code Webshop");

        // [WHEN] post sales return order (ship and invoice).
        LibrarySales.PostSalesDocument(SalesHeader2, true, true); // ship and invoice

        // [THEN] webshop change queue entry must exist.
        SalesCrMemoLine.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        SalesCrMemoLine.FindLast();
        WebshopChangeQueueEntryExists(Database::"Sales Cr.Memo Line", SalesCrMemoLine."Document No.", '', '', BETFNWSChannel.Code, BETFNHTTPSetup."Update CreditMemo Post Command");
    end;

    // [Test]
    // procedure WebshopChangeQueueVoucher()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueDiscountReason()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    // [Test]
    // procedure WebshopChangeQueueStockFromDocument()
    // var
    //     Item: Record Item;
    //     ItemVariant: Record "Item Variant";
    // begin
    //     // [FEATURE] [be-commerce]
    //     // [SCENARIO]

    //     Initialize();
    // end;

    /// <summary>
    /// Check if a webshop change queue entry exists.
    /// </summary>
    /// <param name="TableID">Specifies the source table id.</param>
    /// <param name="Code1">Specifies the source code.</param>
    /// <param name="Code2">Specifies the source code 2.</param>
    /// <param name="Code3">Specifies the source code 3.</param>
    /// <param name="WebshopChannelCode">Specifies the source webshop channel code.</param>
    /// <param name="Request">Specifies the source http request id.</param>
    local procedure WebshopChangeQueueEntryExists(TableID: Integer; Code1: Code[20]; Code2: Code[20]; Code3: Code[20]; WebshopChannelCode: Code[20]; Request: Text[50])
    var
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
    begin
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, TableID, Code1, Code2, Code3, WebshopChannelCode, Request);
        Assert.RecordIsNotEmpty(BETFNWSChangeQueue);
    end;

    /// <summary>
    /// Check if a webshop change queue entry does not exist.
    /// </summary>
    /// <param name="TableID">Specifies the source table id.</param>
    /// <param name="Code1">Specifies the source code.</param>
    /// <param name="Code2">Specifies the source code 2.</param>
    /// <param name="Code3">Specifies the source code 3.</param>
    /// <param name="WebshopChannelCode">Specifies the source webshop channel code.</param>
    /// <param name="Request">Specifies the source http request id.</param>
    local procedure WebshopChangeQueueEntryNotExists(TableID: Integer; Code1: Code[20]; Code2: Code[20]; Code3: Code[20]; WebshopChannelCode: Code[20]; Request: Text[50])
    var
        BETFNWSChangeQueue: Record "BET FN WS Change Queue";
    begin
        FindWebshopChangeQueueEntry(BETFNWSChangeQueue, TableID, Code1, Code2, Code3, WebshopChannelCode, Request);
        Assert.RecordIsEmpty(BETFNWSChangeQueue);
    end;

    local procedure FindWebshopChangeQueueEntry(var BETFNWSChangeQueue: Record "BET FN WS Change Queue"; TableID: Integer; Code1: Code[20]; Code2: Code[20]; Code3: Code[20]; WebshopChannelCode: Code[20]; Request: Text[50])
    begin
        BETFNWSChangeQueue.Reset();
        BETFNWSChangeQueue.SetRange("Table ID", TableID);
        BETFNWSChangeQueue.SetRange("Code", Code1);
        BETFNWSChangeQueue.SetRange("Code 2", Code2);
        BETFNWSChangeQueue.SetRange("Code 3", Code3);
        BETFNWSChangeQueue.SetRange("Webshop Channel Code", WebshopChannelCode);
        BETFNWSChangeQueue.SetRange(Request, Request);
    end;

    /// <summary>
    /// Add stock for item variant.
    /// </summary>
    /// <param name="ItemVariant"></param>
    /// <param name="Location"></param>
    /// <param name="Quantity"></param>
    local procedure AddStockForItemVariant(ItemVariant: Record "Item Variant"; Location: Record Location; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        clear(LibraryInventory);
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemVariant."Item No.", Location.Code, '', Quantity);
        ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Modify();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    #endregion webshop change queue entry

    #region handler

    [ConfirmHandler]
    procedure ConfirmHandlerTrue(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
    end;

    #endregion handler

    #region helper

    local procedure CreatePurchaseLineWithLocation(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal; LocationCode: Code[10]);
    BEGIN
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, ItemNo, Qty);
        PurchaseLine.VALIDATE("Location Code", LocationCode);
        PurchaseLine.VALIDATE("Variant Code", VariantCode);
        PurchaseLine.MODIFY(TRUE);
    END;

    #endregion helper

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNInitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNInitializeBeFashion.EnableDefaultFNChecks();
        BETFNInitializeBeFashion.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNInitializeBeFashion.DisableUniqueBinCode();

        BETFNInitializeBeFashion.EnableCompleteWhseShipment();

        // Keine VK-Preis-Prüfung für Zugänge
        BETFNInitializeBeFashion.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNInitializeBeFashion.DeleteItemJournalLines();

        // delete existing webshop channels
        BETFNWSChannel.Reset();
        BETFNWSChannel.DeleteAll(true);

        // Create global webshop setup for all test cases
        BETFNLibraryWebshop.CreateFullWebshopSetup(BETFNWSChannel);
        BETFNHTTPSetup.Get(BETFNWSChannel.Code);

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
