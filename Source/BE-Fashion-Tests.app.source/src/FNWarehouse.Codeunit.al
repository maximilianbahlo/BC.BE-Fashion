codeunit 92017 "FN Warehouse"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Inventory] [WHS]
    end;

    var
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryUtility_GC: Codeunit "Library - Utility";
        isInitialized: Boolean;

    [Test]
    procedure CheckFNBinIsEmptyUpdate()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Zugang und Abgang auf lagerplatzgeführten Lagerort buchen und prüfen, ob der Lagerplatz durch die FN Funktionalität korrekt als "leer" markiert wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Lagerort mit Lagerplatz anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse_GC.CreateBin(Bin_LT, Location_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

        // [GIVEN] Zugangsbuchung für einen Artikel
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        CreateAndPostItemJournalLine(2, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        Bin_LT.Get(Location_LT.Code, Bin_LT.Code);
        Bin_LT.TESTFIELD(Empty, FALSE);

        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FindLast();
        WarehouseEntry_LT.TESTFIELD(Open, TRUE);

        // [WHEN] Abgangsbuchung für einen Artikel
        CreateAndPostItemJournalLine(3, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        // [THEN] Der Lagerplatz muss als "leer" gekennzeichnet sein
        Bin_LT.Get(Location_LT.Code, Bin_LT.Code);
        Bin_LT.TESTFIELD(Empty, TRUE);

        // [THEN] Der Lagerplatzposten muss geschlossen sein
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FindLast();
        WarehouseEntry_LT.TESTFIELD(Open, FALSE);
    end;

    [Test]
    procedure CheckFashionAttributesOnWarehouseEntries()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 21.03.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on posted warehouse entry.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse_GC.CreateBin(Bin_LT, Location_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        CreateAndPostItemJournalLine(2, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        // [THEN] Fashion attributes must be filled on warehouse entry
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FindLast();
        WarehouseEntry_LT.TestField("Size Run", ItemVariant_LT."Size Run");
        WarehouseEntry_LT.TestField(Size, ItemVariant_LT.Size);
        WarehouseEntry_LT.TestField(Colour, ItemVariant_LT.Colour);
    end;

    [Test]
    procedure CheckIfEntryIsClosed()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseEntry2_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 12.08.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post positive and negative adjustment for a bin and check if the warehouse entries are closed.

        // [GIVEN] Create location with bin and post positive adjustment 
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse_GC.CreateBin(Bin_LT, Location_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        CreateAndPostItemJournalLine(2, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        Bin_LT.Get(Location_LT.Code, Bin_LT.Code);
        Bin_LT.TESTFIELD(Empty, FALSE);

        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Entry Type", WarehouseEntry_LT."Entry Type"::"Positive Adjmt.");
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FindLast();
        WarehouseEntry_LT.TESTFIELD(Open, TRUE);

        // [WHEN] Post negative adjustment 
        CreateAndPostItemJournalLine(3, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        // [THEN] The entry must be closed
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Entry Type", WarehouseEntry_LT."Entry Type"::"Positive Adjmt.");
        WarehouseEntry_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry_LT.FindLast();
        WarehouseEntry_LT.TESTFIELD(Open, false);

        // Find negative entry
        WarehouseEntry2_LT.Reset();
        WarehouseEntry2_LT.SetRange("Entry Type", WarehouseEntry_LT."Entry Type"::"Negative Adjmt.");
        WarehouseEntry2_LT.SetRange("Location Code", Location_LT.Code);
        WarehouseEntry2_LT.SetRange("Bin Code", Bin_LT.Code);
        WarehouseEntry2_LT.SetRange("Item No.", Item_LT."No.");
        WarehouseEntry2_LT.SetRange("Variant Code", ItemVariant_LT.Code);
        WarehouseEntry2_LT.FindLast();

        WarehouseEntry_LT.testfield("Closed by Entry No.", WarehouseEntry2_LT."Entry No.");

    end;

    [Test]
    procedure CheckFashionAttributesOnBinContent()
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Bin_LT: Record Bin;
        BinContent_LT: Record "Bin Content";
    begin
        // beterna SKe 30.10.2020
        // [FEATURE] [Inventory] [WHS]
        // [SCENARIO] Post pos. adj. on bin and check size run, size and colour on the created bin content.

        Initialize();

        // [GIVEN] Create location with bin
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory
        LibraryWarehouse_GC.CreateBin(Bin_LT, Location_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

        // [WHEN] Post pos. adjustment
        LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        CreateAndPostItemJournalLine(2, Item_LT."No.", ItemVariant_LT.Code, Location_LT.Code, Bin_LT.Code, 1);

        // [THEN] Fashion attributes must be filled on warehouse entry
        BinContent_LT.Get(Location_LT.Code, Bin_LT.Code, Item_LT."No.", ItemVariant_LT.Code, Item_LT."Base Unit of Measure");
        BinContent_LT.TestField("Size Run", ItemVariant_LT."Size Run");
        BinContent_LT.TestField(Size, ItemVariant_LT.Size);
        BinContent_LT.TestField(Colour, ItemVariant_LT.Colour);
        BinContent_LT.TestField("Item Category Code", Item_LT."Item Category Code");
        BinContent_LT.TestField("Item Description", Item_LT.Description);
        BinContent_LT.TestField("Item No. 2", Item_LT."No. 2");
    end;

    local procedure CreateAndPostItemJournalLine(EntryType: Option; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Bin: Code[20]; Quantity: Decimal)
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        // beterna SKe 30.07.2019
        LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine, ItemNo, LocationCode, Bin, Quantity);
        ItemJournalLine.Validate("Entry Type", EntryType);
        ItemJournalLine.Validate("Variant Code", VariantCode);
        ItemJournalLine.Validate("Bin Code", Bin);
        ItemJournalLine.Modify();
        CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines();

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

