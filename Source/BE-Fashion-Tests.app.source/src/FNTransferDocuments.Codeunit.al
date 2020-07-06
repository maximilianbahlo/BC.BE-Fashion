codeunit 92011 "FN Transfer Documents"
{
    // beterna CLI 04.07.19 Objekt erstellt

    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Transfer] [Innercompany]
    end;

    var
        LibraryTransferFN_GC: Codeunit "Library - Transfer FN";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryVariableStorage_GC: Codeunit "Library - Variable Storage";
        LibrarySetupStorage_GC: Codeunit "Library - Setup Storage";
        LibraryERMCountryData_GC: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea_GC: Codeunit "Library - Application Area";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibraryERM_GC: Codeunit "Library - ERM";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryUtility_GC: Codeunit "Library - Utility";
        Assert_GC: Codeunit Assert;
        IsInitialized_G: Boolean;

    [Test]
    procedure CreateTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [WHEN] Create Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [THEN] Transfer Order created with FN Fields
        TransferHeader_LT.Get(TransferHeader_LT."No.");
        TransferHeader_LT.TESTFIELD("Creation From User");
        TransferHeader_LT.TESTFIELD("Creation Date");
        TransferHeader_LT.TESTFIELD("Creation Time");
        FashionSetup_LT.Get();
        IF FashionSetup_LT."Gen. Bus. Posting Group Tr." <> '' THEN
            TransferHeader_LT.TESTFIELD("Gen. Bus. Posting Group");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferLine_LT);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]

    procedure ReleaseTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Create and Release Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [WHEN] Release Transfer Order
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [THEN] Verify Transfer Order created and released
        TransferHeader_LT.TESTFIELD(Status, TransferHeader_LT.Status::Released);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    procedure ShipTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragsausgang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, TRUE);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [WHEN] UA Ausgang buchen
        LibraryWarehouse_GC.PostTransferOrder(TransferHeader_LT, TRUE, FALSE);

        // [THEN] Prüfe auf Geb. Umlag. Ausgang
        TransferShipmentHeader_LT.Reset();
        TransferShipmentHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentHeader_LT.FindFirst();

        TransferShipmentHeader_LT.TESTFIELD("Gen. Bus. Posting Group", TransferHeader_LT."Gen. Bus. Posting Group");
        TransferShipmentHeader_LT.TESTFIELD("Source Type", TransferHeader_LT."Source Type");
        TransferShipmentHeader_LT.TESTFIELD("Source Subtype", TransferHeader_LT."Source Subtype");
        TransferShipmentHeader_LT.TESTFIELD("Source No.", TransferHeader_LT."Source No.");

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.SetRange("Derived From Line No.", 0);
        TransferLine_LT.FindSet();
        REPEAT
            TransferShipmentLine_LT.Reset();
            TransferShipmentLine_LT.SetRange("Transfer Order No.", TransferLine_LT."Document No.");
            TransferShipmentLine_LT.SetRange("Line No.", TransferLine_LT."Line No.");
            TransferShipmentLine_LT.FindFirst();
            TransferShipmentLine_LT.TESTFIELD("Item No.", TransferLine_LT."Item No.");
            TransferShipmentLine_LT.TESTFIELD(Quantity, TransferLine_LT.Quantity);
            TransferShipmentLine_LT.TESTFIELD("Variant Code", TransferLine_LT."Variant Code");
            // COD "Transfer Line Functions" CopyFromTransLineToTransShipLine()
            TransferShipmentLine_LT.TESTFIELD("New Shortcut Dimension 1 Code", TransferLine_LT."New Shortcut Dimension 1 Code");
            TransferShipmentLine_LT.TESTFIELD("New Shortcut Dimension 2 Code", TransferLine_LT."New Shortcut Dimension 2 Code");
            TransferShipmentLine_LT.TESTFIELD("Transit Shortcut Dim. 1 Code", TransferLine_LT."Transit Shortcut Dim. 1 Code");
            TransferShipmentLine_LT.TESTFIELD("Transit Shortcut Dim. 2 Code", TransferLine_LT."Transit Shortcut Dim. 2 Code");
            TransferShipmentLine_LT.TESTFIELD("New Dimension Set ID", TransferLine_LT."New Dimension Set ID");
            TransferShipmentLine_LT.TESTFIELD("Transit Dimension Set ID", TransferLine_LT."Transit Dimension Set ID");
            TransferShipmentLine_LT.TESTFIELD("Ident Numbers Type", TransferLine_LT."Ident Numbers Type");
            TransferShipmentLine_LT.TESTFIELD("Size Run", TransferLine_LT."Size Run");
            TransferShipmentLine_LT.TESTFIELD(Size, TransferLine_LT.Size);
            TransferShipmentLine_LT.TESTFIELD(Colour, TransferLine_LT.Colour);
            TransferShipmentLine_LT.TESTFIELD("EAN-Code", TransferLine_LT."EAN-Code");
            TransferShipmentLine_LT.TESTFIELD("VAT Bus. Posting Gr. (Price)", TransferLine_LT."VAT Bus. Posting Gr. (Price)");
            TransferShipmentLine_LT.TESTFIELD("VAT Prod. Posting Group", TransferLine_LT."VAT Prod. Posting Group");
            TransferShipmentLine_LT.TESTFIELD("Gen. Bus. Posting Group", TransferLine_LT."Gen. Bus. Posting Group");
            TransferShipmentLine_LT.TESTFIELD("Source Type", TransferLine_LT."Source Type");
            TransferShipmentLine_LT.TESTFIELD("Source Subtype", TransferLine_LT."Source Subtype");
            TransferShipmentLine_LT.TESTFIELD("Source No.", TransferLine_LT."Source No.");
            TransferShipmentLine_LT.TESTFIELD("Source Line No.", TransferLine_LT."Source Line No.");
            TransferShipmentLine_LT.TESTFIELD("Source Subline No.", TransferLine_LT."Source Subline No.");
            TransferShipmentLine_LT.TESTFIELD("Retail Consigment Type", TransferLine_LT."Retail Consigment Type");

        // [THEN] Prüfung der Artikelposten ToDo
        UNTIL TransferLine_LT.Next() = 0;

        // Tear Down: Cleanup of Setup Done
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure ReceiptTransferOrder()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragseingang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, TRUE);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);

        // [WHEN] UA Eingang buchen
        LibraryWarehouse_GC.PostTransferOrder(TransferHeader_LT, TRUE, TRUE);

        // [THEN] Prüfe auf Geb. Umlag. Eingang
        TransferReceiptHeader_LT.Reset();
        TransferReceiptHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferReceiptHeader_LT.FindFirst();

        TransferReceiptHeader_LT.TESTFIELD("Gen. Bus. Posting Group", TransferHeader_LT."Gen. Bus. Posting Group");
        TransferReceiptHeader_LT.TESTFIELD("Source Type", TransferHeader_LT."Source Type");
        TransferReceiptHeader_LT.TESTFIELD("Source Subtype", TransferHeader_LT."Source Subtype");
        TransferReceiptHeader_LT.TESTFIELD("Source No.", TransferHeader_LT."Source No.");

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentLine_LT.FindSet();
        Assert_GC.RecordIsNotEmpty(TransferShipmentLine_LT);
        REPEAT

        UNTIL TransferLine_LT.Next() = 0;

        // [THEN] Prüfung der Artikelposten ToDo

        // Tear Down: Cleanup of Setup Done
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure TransferOrderPostAsSales()
    var
        CountryRegion_LT: Record "Country/Region";
        FromLocation_LT: Record Location;
        InTransitLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        ReturnReason_LT: Record "Return Reason";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        TransferHeader_LT: Record "Transfer Header";
        TransferOrderWithoutTransfer_LC: Codeunit "TransferOrder-Without Transfer";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer] [Innercompany]
        // [SCENARIO] Umlagerungsauftrag anlegen und als Einkauf-/Verkauf buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Erstelle zwei Lagerorte mit unterschiedlichem Länder-/Regionscode. Setze auf dem ersten "Umlagerung mit Rechnung/Gutschrift" sowie einen Kreditor/Debitor.
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);

        LibraryERM_GC.CreateCountryRegion(CountryRegion_LT);
        FromLocation_LT."Country/Region Code" := CountryRegion_LT.Code;
        FromLocation_LT.Modify();

        CLEAR(CountryRegion_LT);
        LibraryERM_GC.CreateCountryRegion(CountryRegion_LT);
        ToLocation_LT."Country/Region Code" := CountryRegion_LT.Code;
        ToLocation_LT."Transfer with Invoice/Cr. Memo" := TRUE;
        ToLocation_LT.Validate("Sell-to Customer No.", LibrarySales_GC.CreateCustomerNo());
        ToLocation_LT.Validate("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo());
        ToLocation_LT.Modify();

        // [GIVEN] UA mit Reklamationsgrund erstellen
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, '', FALSE);
        LibraryERM_GC.CreateReturnReasonCode(ReturnReason_LT);
        TransferHeader_LT.Validate("Return Reason Code", ReturnReason_LT.Code);
        TransferHeader_LT.Modify();

        // [WHEN] UA buchen (ohne Transit)
        TransferOrderWithoutTransfer_LC.SetHideValidationDialog(true);
        TransferOrderWithoutTransfer_LC.run(TransferHeader_LT);

        // [THEN] Geb. Verkaufsrechnung prüfen
        SalesInvoiceHeader_LT.Reset();
        SalesInvoiceHeader_LT.SetRange("Source Type", DATABASE::"Transfer Header");
        SalesInvoiceHeader_LT.SetRange("Source No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(SalesInvoiceHeader_LT);

        // [THEN] Geb. Einkaufsrechnung prüfen
        PurchInvHeader_LT.Reset();
        PurchInvHeader_LT.SetRange("Source Type", DATABASE::"Transfer Header");
        PurchInvHeader_LT.SetRange("Source No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(PurchInvHeader_LT);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    procedure CreateTransferOrderAndChangeGenBusPostingGroup()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        GenBusinessPostingGroup_LT: Record "Gen. Business Posting Group";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und Geshcäftsbuchungsgruppe ändern. Prüfen, ob Zeilen aktualisiert worden sind.

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Create Transfer Order
        LibraryWarehouse_GC.CreateTransferLocations(FromLocation_LT, ToLocation_LT, InTransitLocation_LT);
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, FALSE);

        // [WHEN] Geschäftsbuchungsgruppe auf Transfer Header aktualisieren
        LibraryERM_GC.CreateGenBusPostingGroup(GenBusinessPostingGroup_LT);
        TransferHeader_LT.Validate("Gen. Bus. Posting Group", GenBusinessPostingGroup_LT.Code);

        // [THEN] Aktualisierte Geschäftsbuchungsgruppe auf Zeilen prüfen
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FindSet();
        REPEAT
            TransferLine_LT.TESTFIELD("Gen. Bus. Posting Group", GenBusinessPostingGroup_LT.Code);
        UNTIL TransferLine_LT.Next() = 0;

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithBins()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        ItemJournalLine_LT: Record "Item Journal Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Bin_LT: Record Bin;
        Bin2_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in both locations.

        Initialize_FN();
        LibrarySales_GC.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        LibraryWarehouse_GC.CreateLocationWMS(FromLocation_LT, true, false, false, false, false);

        // [GIVEN] Create to-location with bins mandatory
        LibraryWarehouse_GC.CreateLocationWMS(ToLocation_LT, true, false, false, false, false);

        // [GIVEN] Create transfer order
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, false);

        // [GIVEN] Add inventory to from-location
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FindSet();
        repeat
            // create bins
            LibraryWarehouse_GC.CreateBin(Bin_LT, FromLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');
            LibraryWarehouse_GC.CreateBin(Bin2_LT, ToLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine_LT);
            LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, TransferLine_LT."Item No.", FromLocation_LT.Code, Bin_LT.Code, TransferLine_LT.Quantity);
            ItemJournalLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
            ItemJournalLine_LT.Validate("Bin Code", Bin_LT.Code);
            ItemJournalLine_LT.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);

            // add bin to line
            TransferLine_LT.Validate("Transfer-from Bin Code", Bin_LT.Code);
            TransferLine_LT.Validate("Transfer-To Bin Code", Bin2_LT.Code);
            TransferLine_LT.Modify();
        until TransferLine_LT.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader_LT.SetHideValidationDialog(true);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);
        PostTransferOrderWithoutTransfer(TransferHeader_LT);

        // [THEN] Transfer shipment/receipt and ILE and WE must exist
        TransferShipmentHeader_LT.Reset();
        TransferShipmentHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferShipmentHeader_LT);

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferShipmentLine_LT."Transfer-from Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferShipmentLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferShipmentLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
        until TransferShipmentLine_LT.Next() = 0;

        TransferReceiptHeader_LT.Reset();
        TransferReceiptHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferReceiptHeader_LT);

        TransferReceiptLine_LT.Reset();
        TransferReceiptLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferReceiptLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferReceiptLine_LT."Transfer-To Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferReceiptLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferReceiptLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
        until TransferReceiptLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithOutgoingBins()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        ItemJournalLine_LT: Record "Item Journal Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-from location.

        Initialize_FN();
        LibrarySales_GC.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        LibraryWarehouse_GC.CreateLocationWMS(FromLocation_LT, true, false, false, false, false);

        // [GIVEN] Create to-location
        LibraryWarehouse_GC.CreateLocationWMS(ToLocation_LT, false, false, false, false, false);

        // [GIVEN] Create transfer order
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, false);

        // [GIVEN] Add inventory to from location
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FindSet();
        repeat
            // create bin for from-location
            LibraryWarehouse_GC.CreateBin(Bin_LT, FromLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine_LT);
            LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, TransferLine_LT."Item No.", FromLocation_LT.Code, Bin_LT.Code, TransferLine_LT.Quantity);
            ItemJournalLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
            ItemJournalLine_LT.Validate("Bin Code", Bin_LT.Code);
            ItemJournalLine_LT.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);

            // add bin to line
            TransferLine_LT.Validate("Transfer-from Bin Code", Bin_LT.Code);
            TransferLine_LT.Modify();
        until TransferLine_LT.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader_LT.SetHideValidationDialog(true);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);
        PostTransferOrderWithoutTransfer(TransferHeader_LT);

        // [THEN] Transfer shipment/receipt with ILE must exist and ILE. WE must only exist for the shipment.
        TransferShipmentHeader_LT.Reset();
        TransferShipmentHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferShipmentHeader_LT);

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferShipmentLine_LT."Transfer-from Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferShipmentLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferShipmentLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
        until TransferShipmentLine_LT.Next() = 0;

        TransferReceiptHeader_LT.Reset();
        TransferReceiptHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferReceiptHeader_LT);

        TransferReceiptLine_LT.Reset();
        TransferReceiptLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferReceiptLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferReceiptLine_LT."Transfer-To Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferReceiptLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferReceiptLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsEmpty(WarehouseEntry_LT);
        until TransferReceiptLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithIncomingBins()
    var
        TransferHeader_LT: Record "Transfer Header";
        TransferLine_LT: Record "Transfer Line";
        InTransitLocation_LT: Record Location;
        FromLocation_LT: Record Location;
        ToLocation_LT: Record Location;
        ItemJournalLine_LT: Record "Item Journal Line";
        TransferReceiptHeader_LT: Record "Transfer Receipt Header";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        TransferShipmentHeader_LT: Record "Transfer Shipment Header";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        Bin_LT: Record Bin;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-to location.

        Initialize_FN();
        LibrarySales_GC.SetStockoutWarning(false);

        // [GIVEN] Create from-location
        LibraryWarehouse_GC.CreateLocationWMS(FromLocation_LT, false, false, false, false, false);

        // [GIVEN] Create to-location with bins mandatory
        LibraryWarehouse_GC.CreateLocationWMS(ToLocation_LT, true, false, false, false, false);

        // [GIVEN] Create transfer order
        LibraryTransferFN_GC.CreateTransferOrder_FN(TransferHeader_LT, FromLocation_LT.Code, ToLocation_LT.Code, InTransitLocation_LT.Code, false);

        // [GIVEN] Add inventory to from location
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_LT."No.");
        TransferLine_LT.FindSet();
        repeat
            // create bin for to-location
            LibraryWarehouse_GC.CreateBin(Bin_LT, ToLocation_LT.Code, LibraryUtility_GC.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine_LT);
            LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, TransferLine_LT."Item No.", FromLocation_LT.Code, '', TransferLine_LT.Quantity);
            ItemJournalLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
            ItemJournalLine_LT.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);

            // add bin to line
            TransferLine_LT.Validate("Transfer-To Bin Code", Bin_LT.Code);
            TransferLine_LT.Modify();
        until TransferLine_LT.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader_LT.SetHideValidationDialog(true);
        LibraryWarehouse_GC.ReleaseTransferOrder(TransferHeader_LT);
        PostTransferOrderWithoutTransfer(TransferHeader_LT);

        // [THEN] Transfer shipment/receipt with ILE must exist and ILE. WE must only exist for the receipt.
        TransferShipmentHeader_LT.Reset();
        TransferShipmentHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferShipmentHeader_LT);

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferShipmentLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferShipmentLine_LT."Transfer-from Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferShipmentLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferShipmentLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferShipmentLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferShipmentLine_LT."Transfer-from Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferShipmentLine_LT.Quantity * (-1));
            Assert_GC.RecordIsEmpty(WarehouseEntry_LT);
        until TransferShipmentLine_LT.Next() = 0;

        TransferReceiptHeader_LT.Reset();
        TransferReceiptHeader_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(TransferReceiptHeader_LT);

        TransferReceiptLine_LT.Reset();
        TransferReceiptLine_LT.SetRange("Transfer Order No.", TransferHeader_LT."No.");
        TransferReceiptLine_LT.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            ItemLedgerEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(ItemLedgerEntry_LT);

            // Check WE
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Bin Code", TransferReceiptLine_LT."Transfer-To Bin Code");
            WarehouseEntry_LT.SetRange("Source No.", TransferReceiptLine_LT."Transfer Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", TransferReceiptLine_LT."Line No.");
            WarehouseEntry_LT.SetRange("Item No.", TransferReceiptLine_LT."Item No.");
            WarehouseEntry_LT.SetRange("Variant Code", TransferReceiptLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange("Location Code", TransferReceiptLine_LT."Transfer-to Code");
            WarehouseEntry_LT.SetRange(Quantity, TransferReceiptLine_LT.Quantity);
            Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
        until TransferReceiptLine_LT.Next() = 0;
    end;

    procedure PostTransferOrderWithoutTransfer(var TransferHeader_PT: Record "Transfer Header")
    var
        TransferOrderWithoutTransfer_LC: Codeunit "TransferOrder-Without Transfer";
    begin
        TransferOrderWithoutTransfer_LC.Run(TransferHeader_PT);
    end;

    [MessageHandler]
    procedure PostedMessageHandler(Message: Text)
    begin
        ;
    end;

    local procedure Initialize_FN()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        LibraryVariableStorage_GC.Clear();
        LibrarySetupStorage_GC.Restore();

        IF IsInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines();

        LibraryApplicationArea_GC.EnableFoundationSetup();
        LibraryERMCountryData_GC.CreateVATData();
        LibraryERMCountryData_GC.UpdateGeneralLedgerSetup();
        LibraryERMCountryData_GC.UpdateSalesReceivablesSetup();
        LibraryERMCountryData_GC.UpdateGeneralPostingSetup();
        LibrarySetupStorage_GC.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage_GC.Save(DATABASE::"General Ledger Setup");
        IsInitialized_G := TRUE;
        Commit();
    end;
}

