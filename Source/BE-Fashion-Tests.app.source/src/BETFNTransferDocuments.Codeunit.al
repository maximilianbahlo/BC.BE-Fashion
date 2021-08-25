// [FEATURE] [Transfer] [Innercompany]
codeunit 92011 "BET FN Transfer Documents"
{

    Subtype = Test;

    var
        Assert: Codeunit Assert;
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERM: Codeunit "Library - ERM";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        IsInitialized_G: Boolean;

    [Test]
    procedure CreateTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [WHEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, FALSE);

        // [THEN] Transfer Order created with FN Fields
        TransferHeader.Get(TransferHeader."No.");
        TransferHeader.TESTFIELD("BET FN Creation From User");
        TransferHeader.TESTFIELD("BET FN Creation Date");
        TransferHeader.TESTFIELD("BET FN Creation Time");
        BETFNFashionSetup.Get();
        IF BETFNFashionSetup."Gen. Bus. Posting Group Tr." <> '' THEN
            TransferHeader.TESTFIELD("BET FN General Bus Post Gr");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferLine);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]

    procedure ReleaseTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Create and Release Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, FALSE);

        // [WHEN] Release Transfer Order
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [THEN] Verify Transfer Order created and released
        TransferHeader.TESTFIELD(Status, TransferHeader.Status::Released);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    procedure ShipTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragsausgang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, TRUE);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] UA Ausgang buchen
        LibraryWarehouse.PostTransferOrder(TransferHeader, TRUE, FALSE);

        // [THEN] Prüfe auf Geb. Umlag. Ausgang
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentHeader.FindFirst();

        TransferShipmentHeader.TESTFIELD("BET FN General Bus Post Gr", TransferHeader."BET FN General Bus Post Gr");
        TransferShipmentHeader.TESTFIELD("BET FN Source Type", TransferHeader."BET FN Source Type");
        TransferShipmentHeader.TESTFIELD("BET FN Source Subtype", TransferHeader."BET FN Source Subtype");
        TransferShipmentHeader.TESTFIELD("BET FN Source No", TransferHeader."BET FN Source No");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.FindSet();
        REPEAT
            TransferShipmentLine.Reset();
            TransferShipmentLine.SetRange("Transfer Order No.", TransferLine."Document No.");
            TransferShipmentLine.SetRange("Line No.", TransferLine."Line No.");
            TransferShipmentLine.FindFirst();
            TransferShipmentLine.TESTFIELD("Item No.", TransferLine."Item No.");
            TransferShipmentLine.TESTFIELD(Quantity, TransferLine.Quantity);
            TransferShipmentLine.TESTFIELD("Variant Code", TransferLine."Variant Code");
            // COD "Transfer Line Functions" CopyFromTransLineToTransShipLine()
            TransferShipmentLine.TESTFIELD("BET FN New Shortcut Dim 1 Code", TransferLine."BET FN New Shortcut Dim 1 Code");
            TransferShipmentLine.TESTFIELD("BET FN New Shortcut Dim 2 Code", TransferLine."BET FN New Shortcut Dim 2 Code");
            TransferShipmentLine.TESTFIELD("BET FN Transit Shc Dim 1 Code", TransferLine."BET FN Transit Shc Dim 1 Code");
            TransferShipmentLine.TESTFIELD("BET FN Transit Shc Dim 2 Code", TransferLine."BET FN Transit Shc Dim 2 Code");
            TransferShipmentLine.TESTFIELD("BET FN New Dim Set ID", TransferLine."BET FN New Dim Set ID");
            TransferShipmentLine.TESTFIELD("BET FN Transit Dim Set ID", TransferLine."BET FN Transit Dim Set ID");
            TransferShipmentLine.TESTFIELD("BET FN Identification Nos Type", TransferLine."BET FN Identification Nos Type");
            TransferShipmentLine.TESTFIELD("BET FN Size Run", TransferLine."BET FN Size Run");
            TransferShipmentLine.TESTFIELD("BET FN Size", TransferLine."BET FN Size");
            TransferShipmentLine.TESTFIELD("BET FN Colour", TransferLine."BET FN Colour");
            TransferShipmentLine.TESTFIELD("BET FN EAN Code", TransferLine."BET FN EAN Code");
            TransferShipmentLine.TESTFIELD("BET FN VAT Bus Posting Gr Pr", TransferLine."BET FN VAT Bus Posting Gr Pr");
            TransferShipmentLine.TESTFIELD("BET FN VAT Prod Posting Group", TransferLine."BET FN VAT Prod Posting Group");
            TransferShipmentLine.TESTFIELD("BET FN General Bus Post Gr", TransferLine."BET FN General Bus Post Gr");
            TransferShipmentLine.TESTFIELD("BET FN Source Type", TransferLine."BET FN Source Type");
            TransferShipmentLine.TESTFIELD("BET FN Source Subtype", TransferLine."BET FN Source Subtype");
            TransferShipmentLine.TESTFIELD("BET FN Source No", TransferLine."BET FN Source No");
            TransferShipmentLine.TESTFIELD("BET FN Source Line No", TransferLine."BET FN Source Line No");
            TransferShipmentLine.TESTFIELD("BET FN Source Subline No", TransferLine."BET FN Source Subline No");
            TransferShipmentLine.TESTFIELD("BET FN Retail Consignment Type", TransferLine."BET FN Retail Consignment Type");

        // [THEN] Prüfung der Artikelposten ToDo
        UNTIL TransferLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure ReceiptTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragseingang buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] UA erstellen
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, TRUE);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] UA Eingang buchen
        LibraryWarehouse.PostTransferOrder(TransferHeader, TRUE, TRUE);

        // [THEN] Prüfe auf Geb. Umlag. Eingang
        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptHeader.FindFirst();

        TransferReceiptHeader.TESTFIELD("BET FN General Bus Post Gr", TransferHeader."BET FN General Bus Post Gr");
        TransferReceiptHeader.TESTFIELD("BET FN Source Type", TransferHeader."BET FN Source Type");
        TransferReceiptHeader.TESTFIELD("BET FN Source Subtype", TransferHeader."BET FN Source Subtype");
        TransferReceiptHeader.TESTFIELD("BET FN Source No", TransferHeader."BET FN Source No");

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindSet();
        Assert.RecordIsNotEmpty(TransferShipmentLine);
        REPEAT

        UNTIL TransferShipmentLine.Next() = 0;

        // [THEN] Prüfung der Artikelposten ToDo

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure TransferOrderPostAsSales()
    var
        CountryRegion: Record "Country/Region";
        FromLocation: Record Location;
        InTransitLocation: Record Location;
        ToLocation: Record Location;
        PurchInvHeader: Record "Purch. Inv. Header";
        ReturnReason: Record "Return Reason";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        TransferHeader: Record "Transfer Header";
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
    begin
        // beterna SKe 30.07.2019
        // [FEATURE] [Transfer] [Innercompany]
        // [SCENARIO] Umlagerungsauftrag anlegen und als Einkauf-/Verkauf buchen

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Erstelle zwei Lagerorte mit unterschiedlichem Länder-/Regionscode. Setze auf dem ersten "Umlagerung mit Rechnung/Gutschrift" sowie einen Kreditor/Debitor.
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);

        LibraryERM.CreateCountryRegion(CountryRegion);
        FromLocation."Country/Region Code" := CountryRegion.Code;
        FromLocation.Modify();

        CLEAR(CountryRegion);
        LibraryERM.CreateCountryRegion(CountryRegion);
        ToLocation."Country/Region Code" := CountryRegion.Code;
        ToLocation."BET FN Trans With Inv Cr Memo" := TRUE;
        ToLocation.Validate("BET FN Sell To Customer No", BETFNLibrarySales.CreateCustomerNo());
        ToLocation.Validate("BET FN Buying From Vendor No", BETFNLibraryPurchase.CreateVendorNo());
        ToLocation.Modify();

        // [GIVEN] UA mit Reklamationsgrund erstellen
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, '', FALSE);
        LibraryERM.CreateReturnReasonCode(ReturnReason);
        TransferHeader.Validate("BET FN Return Reason Code", ReturnReason.Code);
        TransferHeader.Modify();

        // [WHEN] UA buchen (ohne Transit)
        BETFNTransfOrdWithoutTrans.SetHideValidationDialog(true);
        BETFNTransfOrdWithoutTrans.run(TransferHeader);

        // [THEN] Geb. Verkaufsrechnung prüfen
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetRange("BET FN Source Type", DATABASE::"Transfer Header");
        SalesInvoiceHeader.SetRange("BET FN Source No", TransferHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);

        // [THEN] Geb. Einkaufsrechnung prüfen
        PurchInvHeader.Reset();
        PurchInvHeader.SetRange("BET FN Source Type", DATABASE::"Transfer Header");
        PurchInvHeader.SetRange("BET FN Source No", TransferHeader."No.");
        Assert.RecordIsNotEmpty(PurchInvHeader);

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    procedure CreateTransferOrderAndChangeGenBusPostingGroup()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
    begin
        // beterna CLI 04.07.19
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und Geshcäftsbuchungsgruppe ändern. Prüfen, ob Zeilen aktualisiert worden sind.

        // [GIVEN] FN Test Setup.
        Initialize_FN();

        // [GIVEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, FALSE);

        // [WHEN] Geschäftsbuchungsgruppe auf Transfer Header aktualisieren
        LibraryERM.CreateGenBusPostingGroup(GenBusinessPostingGroup);
        TransferHeader.Validate("BET FN General Bus Post Gr", GenBusinessPostingGroup.Code);

        // [THEN] Aktualisierte Geschäftsbuchungsgruppe auf Zeilen prüfen
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        REPEAT
            TransferLine.TESTFIELD("BET FN General Bus Post Gr", GenBusinessPostingGroup.Code);
        UNTIL TransferLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithBins()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ItemJournalLine: Record "Item Journal Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        Bin: Record Bin;
        Bin2: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in both locations.

        Initialize_FN();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        LibraryWarehouse.CreateLocationWMS(FromLocation, true, false, false, false, false);

        // [GIVEN] Create to-location with bins mandatory
        LibraryWarehouse.CreateLocationWMS(ToLocation, true, false, false, false, false);

        // [GIVEN] Create transfer order
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [GIVEN] Add inventory to from-location
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        repeat
            // create bins
            LibraryWarehouse.CreateBin(Bin, FromLocation.Code, LibraryUtility.GenerateGUID(), '', '');
            LibraryWarehouse.CreateBin(Bin2, ToLocation.Code, LibraryUtility.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine);
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, TransferLine."Item No.", FromLocation.Code, Bin.Code, TransferLine.Quantity);
            ItemJournalLine.Validate("Variant Code", TransferLine."Variant Code");
            ItemJournalLine.Validate("Bin Code", Bin.Code);
            ItemJournalLine.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-from Bin Code", Bin.Code);
            TransferLine.Validate("Transfer-To Bin Code", Bin2.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        PostTransferOrderWithoutTransfer(TransferHeader);

        // [THEN] Transfer shipment/receipt and ILE and WE must exist
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferShipmentHeader);

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            ItemLedgerEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferShipmentLine."Transfer-from Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferShipmentLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferShipmentLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            WarehouseEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(WarehouseEntry);
        until TransferShipmentLine.Next() = 0;

        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferReceiptHeader);

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            ItemLedgerEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferReceiptLine."Transfer-To Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferReceiptLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferReceiptLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            WarehouseEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(WarehouseEntry);
        until TransferReceiptLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithOutgoingBins()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ItemJournalLine: Record "Item Journal Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-from location.

        Initialize_FN();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        LibraryWarehouse.CreateLocationWMS(FromLocation, true, false, false, false, false);

        // [GIVEN] Create to-location
        LibraryWarehouse.CreateLocationWMS(ToLocation, false, false, false, false, false);

        // [GIVEN] Create transfer order
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [GIVEN] Add inventory to from location
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        repeat
            // create bin for from-location
            LibraryWarehouse.CreateBin(Bin, FromLocation.Code, LibraryUtility.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine);
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, TransferLine."Item No.", FromLocation.Code, Bin.Code, TransferLine.Quantity);
            ItemJournalLine.Validate("Variant Code", TransferLine."Variant Code");
            ItemJournalLine.Validate("Bin Code", Bin.Code);
            ItemJournalLine.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-from Bin Code", Bin.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        PostTransferOrderWithoutTransfer(TransferHeader);

        // [THEN] Transfer shipment/receipt with ILE must exist and ILE. WE must only exist for the shipment.
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferShipmentHeader);

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            ItemLedgerEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferShipmentLine."Transfer-from Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferShipmentLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferShipmentLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            WarehouseEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(WarehouseEntry);
        until TransferShipmentLine.Next() = 0;

        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferReceiptHeader);

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            ItemLedgerEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferReceiptLine."Transfer-To Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferReceiptLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferReceiptLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            WarehouseEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsEmpty(WarehouseEntry);
        until TransferReceiptLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithIncomingBins()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ItemJournalLine: Record "Item Journal Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-to location.

        Initialize_FN();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location
        LibraryWarehouse.CreateLocationWMS(FromLocation, false, false, false, false, false);

        // [GIVEN] Create to-location with bins mandatory
        LibraryWarehouse.CreateLocationWMS(ToLocation, true, false, false, false, false);

        // [GIVEN] Create transfer order
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [GIVEN] Add inventory to from location
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        repeat
            // create bin for to-location
            LibraryWarehouse.CreateBin(Bin, ToLocation.Code, LibraryUtility.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine);
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, TransferLine."Item No.", FromLocation.Code, '', TransferLine.Quantity);
            ItemJournalLine.Validate("Variant Code", TransferLine."Variant Code");
            ItemJournalLine.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-To Bin Code", Bin.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        PostTransferOrderWithoutTransfer(TransferHeader);

        // [THEN] Transfer shipment/receipt with ILE must exist and ILE. WE must only exist for the receipt.
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferShipmentHeader);

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            ItemLedgerEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferShipmentLine."Transfer-from Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferShipmentLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferShipmentLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            WarehouseEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsEmpty(WarehouseEntry);
        until TransferShipmentLine.Next() = 0;

        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferReceiptHeader);

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            ItemLedgerEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferReceiptLine."Transfer-To Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferReceiptLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferReceiptLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            WarehouseEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(WarehouseEntry);
        until TransferReceiptLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('PostedMessageHandler')]
    procedure PostTransferOrderWithoutTransferWithIncomingBinsAndPartlyQty()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ItemJournalLine: Record "Item Journal Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        Bin: Record Bin;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
        ILECountAfterPosting: Integer;
        WhseEntryCountAfterPosting: Integer;
    begin
        // beterna SKe 04.06.2020
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-to location. Ship only the first line.
        // [SCENARIO] Bug #15253

        Initialize_FN();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location
        LibraryWarehouse.CreateLocationWMS(FromLocation, false, false, false, false, false);

        // [GIVEN] Create to-location with bins mandatory
        LibraryWarehouse.CreateLocationWMS(ToLocation, true, false, false, false, false);

        // [GIVEN] Create transfer order
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [GIVEN] Add inventory to from location
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        repeat
            // create bin for to-location
            LibraryWarehouse.CreateBin(Bin, ToLocation.Code, LibraryUtility.GenerateGUID(), '', '');

            // add stock
            Clear(ItemJournalLine);
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, TransferLine."Item No.", FromLocation.Code, '', TransferLine.Quantity);
            ItemJournalLine.Validate("Variant Code", TransferLine."Variant Code");
            ItemJournalLine.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-To Bin Code", Bin.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // save no. of entries before posting
        ItemLedgerEntry.Reset();
        ILECountBeforePosting := ItemLedgerEntry.Count();
        WarehouseEntry.Reset();
        WhseEntryCountBeforePosting := WarehouseEntry.Count();

        // [GIVEN] Set Qty. to ship = 1 only in the first line
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        TransferLine.Validate("Qty. to Ship", 1);
        TransferLine.Modify();
        TransferLine.Next();
        repeat
            TransferLine.Validate("Qty. to Ship", 0);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        PostTransferOrderWithoutTransfer(TransferHeader);

        // [THEN] Transfer shipment/receipt with ILE must exist and ILE. WE must only exist for the receipt.
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferShipmentHeader);

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.SetFilter(Quantity, '>%1', 0);
        TransferShipmentLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            ItemLedgerEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferShipmentLine."Transfer-from Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferShipmentLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferShipmentLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            WarehouseEntry.SetRange(Quantity, TransferShipmentLine.Quantity * (-1));
            Assert.RecordIsEmpty(WarehouseEntry);
        until TransferShipmentLine.Next() = 0;

        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        Assert.RecordIsNotEmpty(TransferReceiptHeader);

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptLine.SetFilter(Quantity, '>%1', 0);
        TransferReceiptLine.FindSet();
        repeat
            // Check ILEs
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
            ItemLedgerEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            ItemLedgerEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(ItemLedgerEntry);

            // Check WE
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Bin Code", TransferReceiptLine."Transfer-To Bin Code");
            WarehouseEntry.SetRange("Source No.", TransferReceiptLine."Transfer Order No.");
            WarehouseEntry.SetRange("Source Line No.", TransferReceiptLine."Line No.");
            WarehouseEntry.SetRange("Item No.", TransferReceiptLine."Item No.");
            WarehouseEntry.SetRange("Variant Code", TransferReceiptLine."Variant Code");
            WarehouseEntry.SetRange("Location Code", TransferReceiptLine."Transfer-to Code");
            WarehouseEntry.SetRange(Quantity, TransferReceiptLine.Quantity);
            Assert.RecordIsNotEmpty(WarehouseEntry);
        until TransferReceiptLine.Next() = 0;

        // save no. of entries after posting
        ItemLedgerEntry.Reset();
        ILECountAfterPosting := ItemLedgerEntry.Count();
        WarehouseEntry.Reset();
        WhseEntryCountAfterPosting := WarehouseEntry.Count();

        // [THEN] Es dürfen nur Posten für die 1. Transfer Line gebucht sein
        ItemLedgerEntry.Reset();
        IF NOT Assert.Compare(ILECountBeforePosting + 2, ILECountAfterPosting) THEN // 1 transfer line -> 2 Posten (Ausgang/Eingang)
            ERROR('Anzahl Posten abweichend');

        WarehouseEntry.Reset();
        IF NOT Assert.Compare(WhseEntryCountBeforePosting + 1, WhseEntryCountAfterPosting) THEN // 1 transfer line -> 1 Posten (nur Eingang)
            ERROR('Anzahl Posten abweichend');
    end;

    #region helpers

    procedure PostTransferOrderWithoutTransfer(var TransferHeader: Record "Transfer Header")
    var
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
    begin
        BETFNTransfOrdWithoutTrans.Run(TransferHeader);
    end;

    #endregion helpers

    #region handler

    [MessageHandler]
    procedure PostedMessageHandler(Message: Text)
    begin
        ;
    end;

    #endregion handler

    local procedure Initialize_FN()
    var
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        IF IsInitialized_G THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        IsInitialized_G := TRUE;
        Commit();
    end;
}

