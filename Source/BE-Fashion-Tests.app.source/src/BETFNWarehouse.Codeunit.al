// [FEATURE] [Inventory] [WHS]
codeunit 92017 "BET FN Warehouse"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        LibraryInventoryFN: Codeunit "BET FN Library - Inventory";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryUtility: Codeunit "Library - Utility";
        isInitialized: Boolean;

    trigger OnRun()
    begin
    end;

    [Test]
    procedure CheckFNBinIsEmptyUpdate()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Zugang und Abgang auf lagerplatzgeführten Lagerort buchen und prüfen, ob der Lagerplatz durch die FN Funktionalität korrekt als "leer" markiert wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Lagerort mit Lagerplatz anlegen
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [GIVEN] Zugangsbuchung für einen Artikel
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        Bin.Get(Location.Code, Bin.Code);
        Bin.TESTFIELD(Empty, FALSE);

        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.FindLast();
        WarehouseEntry.TESTFIELD("BET FN Open", TRUE);

        // [WHEN] Abgangsbuchung für einen Artikel
        CreateAndPostItemJournalLine(3, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        // [THEN] Der Lagerplatz muss als "leer" gekennzeichnet sein
        Bin.Get(Location.Code, Bin.Code);
        Bin.TESTFIELD(Empty, TRUE);

        // [THEN] Der Lagerplatzposten muss geschlossen sein
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.FindLast();
        WarehouseEntry.TESTFIELD("BET FN Open", FALSE);
    end;

    [Test]
    procedure CheckFashionAttributesOnWarehouseEntries()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // beterna SKe 21.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on posted warehouse entry.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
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
    procedure CheckIfEntryIsClosed()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseEntry2: Record "Warehouse Entry";
    begin
        // beterna SKe 12.08.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post positive and negative adjustment for a bin and check if the warehouse entries are closed.

        // [GIVEN] Create location with bin and post positive adjustment 
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
        CreateAndPostItemJournalLine(2, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        Bin.Get(Location.Code, Bin.Code);
        Bin.TESTFIELD(Empty, FALSE);

        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Positive Adjmt.");
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.FindLast();
        WarehouseEntry.TESTFIELD("BET FN Open", TRUE);

        // [WHEN] Post negative adjustment 
        CreateAndPostItemJournalLine(3, Item."No.", ItemVariant.Code, Location.Code, Bin.Code, 1);

        // [THEN] The entry must be closed
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Positive Adjmt.");
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.FindLast();
        WarehouseEntry.TESTFIELD("BET FN Open", false);

        // Find negative entry
        WarehouseEntry2.Reset();
        WarehouseEntry2.SetRange("Entry Type", WarehouseEntry."Entry Type"::"Negative Adjmt.");
        WarehouseEntry2.SetRange("Location Code", Location.Code);
        WarehouseEntry2.SetRange("Bin Code", Bin.Code);
        WarehouseEntry2.SetRange("Item No.", Item."No.");
        WarehouseEntry2.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry2.FindLast();

        WarehouseEntry.testfield("BET FN Closed By Entry No", WarehouseEntry2."Entry No.");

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
        // beterna SKe 30.10.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on the created bin content.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse.CreateBin(Bin, Location.Code, LibraryUtility.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        LibraryInventoryFN.CreateItemWithVariant(Item, ItemVariant);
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

    #region helpers

    local procedure CreateAndPostItemJournalLine(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[20]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Bin Code", Bin);
        ItemJournalLine.Modify();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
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

