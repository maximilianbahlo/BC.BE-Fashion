namespace BeTerna.Fashion.Test.Inventory;

using Microsoft.Inventory.Transfer;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Foundation.Address;
using Microsoft.Purchases.History;
using Microsoft.Sales.History;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Ledger;
using Microsoft.Inventory.Posting;
using Microsoft.Sales.Pricing;
using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Calculation;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
// [FEATURE] [Transfer] [Innercompany]
codeunit 92011 "Transfer Documents ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        PurchaseScenario: Codeunit "PurchaseScenario";
        SalesScenario: Codeunit "SalesScenario";
        TransferScenario: Codeunit "TransferScenario";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERM: Codeunit "Library - ERM";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        InventoryScenario: Codeunit "InventoryScenario";
        DefaultSimpleFromLocationCode: Code[10];
        DefaultSimpleToLocationCode: Code[10];
        DefaultBinMandatoryFromLocationCode: Code[10];
        DefaultBinMandatoryToLocationCode: Code[10];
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
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [WHEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [THEN] Transfer Order created with FN Fields
        TransferHeader.Get(TransferHeader."No.");
        TransferHeader.TestField("BET FN Creation From User");
        TransferHeader.TestField("BET FN Creation Date");
        TransferHeader.TestField("BET FN Creation Time");
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Gen. Bus. Posting Group Tr." <> '' then
            TransferHeader.TestField("BET FN General Bus Post Gr");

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
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create and Release Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [WHEN] Release Transfer Order
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [THEN] Verify Transfer Order created and released
        TransferHeader.TestField(Status, TransferHeader.Status::Released);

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
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragsausgang buchen

        // [GIVEN] FN Test Setup.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] UA erstellen
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] UA Ausgang buchen
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [THEN] Prüfe auf Geb. Umlag. Ausgang
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentHeader.FindFirst();

        TransferShipmentHeader.TestField("BET FN General Bus Post Gr", TransferHeader."BET FN General Bus Post Gr");
        TransferShipmentHeader.TestField("BET FN Source Type", TransferHeader."BET FN Source Type");
        TransferShipmentHeader.TestField("BET FN Source Subtype", TransferHeader."BET FN Source Subtype");
        TransferShipmentHeader.TestField("BET FN Source No", TransferHeader."BET FN Source No");

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.FindSet();
        repeat
            TransferShipmentLine.Reset();
            TransferShipmentLine.SetRange("Transfer Order No.", TransferLine."Document No.");
            TransferShipmentLine.SetRange("Line No.", TransferLine."Line No.");
            TransferShipmentLine.FindFirst();
            TransferShipmentLine.TestField("Item No.", TransferLine."Item No.");
            TransferShipmentLine.TestField(Quantity, TransferLine.Quantity);
            TransferShipmentLine.TestField("Variant Code", TransferLine."Variant Code");
            // COD "Transfer Line Functions" CopyFromTransLineToTransShipLine()
            TransferShipmentLine.TestField("BET FN New Shortcut Dim 1 Code", TransferLine."BET FN New Shortcut Dim 1 Code");
            TransferShipmentLine.TestField("BET FN New Shortcut Dim 2 Code", TransferLine."BET FN New Shortcut Dim 2 Code");
            TransferShipmentLine.TestField("BET FN Transit Shc Dim 1 Code", TransferLine."BET FN Transit Shc Dim 1 Code");
            TransferShipmentLine.TestField("BET FN Transit Shc Dim 2 Code", TransferLine."BET FN Transit Shc Dim 2 Code");
            TransferShipmentLine.TestField("BET FN New Dim Set ID", TransferLine."BET FN New Dim Set ID");
            TransferShipmentLine.TestField("BET FN Transit Dim Set ID", TransferLine."BET FN Transit Dim Set ID");
            TransferShipmentLine.TestField("BET FN Ident Nos Type Enum", TransferLine."BET FN Ident Nos Type Enum");
            TransferShipmentLine.TestField("BET FN Size Run", TransferLine."BET FN Size Run");
            TransferShipmentLine.TestField("BET FN Size", TransferLine."BET FN Size");
            TransferShipmentLine.TestField("BET FN Colour", TransferLine."BET FN Colour");
            TransferShipmentLine.TestField("BET FN GTIN Code", TransferLine."BET FN GTIN Code");
            TransferShipmentLine.TestField("BET FN VAT Bus Posting Gr Pr", TransferLine."BET FN VAT Bus Posting Gr Pr");
            TransferShipmentLine.TestField("BET FN VAT Prod Posting Group", TransferLine."BET FN VAT Prod Posting Group");
            TransferShipmentLine.TestField("BET FN General Bus Post Gr", TransferLine."BET FN General Bus Post Gr");
            TransferShipmentLine.TestField("BET FN Source Type", TransferLine."BET FN Source Type");
            TransferShipmentLine.TestField("BET FN Source Subtype", TransferLine."BET FN Source Subtype");
            TransferShipmentLine.TestField("BET FN Source No", TransferLine."BET FN Source No");
            TransferShipmentLine.TestField("BET FN Source Line No", TransferLine."BET FN Source Line No");
            TransferShipmentLine.TestField("BET FN Source Subline No", TransferLine."BET FN Source Subline No");
            TransferShipmentLine.TestField("BET FN Retail Consignment Type", TransferLine."BET FN Retail Consignment Type");

        // [THEN] Prüfung der Artikelposten ToDo
        until TransferLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(true);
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
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftragseingang buchen

        // [GIVEN] FN Test Setup.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] UA erstellen
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [WHEN] UA Eingang buchen
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, true);

        // [THEN] Prüfe auf Geb. Umlag. Eingang
        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferReceiptHeader.FindFirst();

        TransferReceiptHeader.TestField("BET FN General Bus Post Gr", TransferHeader."BET FN General Bus Post Gr");
        TransferReceiptHeader.TestField("BET FN Source Type", TransferHeader."BET FN Source Type");
        TransferReceiptHeader.TestField("BET FN Source Subtype", TransferHeader."BET FN Source Subtype");
        TransferReceiptHeader.TestField("BET FN Source No", TransferHeader."BET FN Source No");

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindSet();
        Assert.RecordIsNotEmpty(TransferShipmentLine);
        repeat

        until TransferShipmentLine.Next() = 0;

        // [THEN] Prüfung der Artikelposten ToDo

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(true);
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
        // [FEATURE] [Transfer] [Innercompany]
        // [SCENARIO] Umlagerungsauftrag anlegen und als Einkauf-/Verkauf buchen

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Erstelle zwei Lagerorte mit unterschiedlichem Länder-/Regionscode. Setze auf dem ersten "Umlagerung mit Rechnung/Gutschrift" sowie einen Kreditor/Debitor.
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);

        LibraryERM.CreateCountryRegion(CountryRegion);
        FromLocation."Country/Region Code" := CountryRegion.Code;
        FromLocation.Modify();

        Clear(CountryRegion);
        LibraryERM.CreateCountryRegion(CountryRegion);
        ToLocation."Country/Region Code" := CountryRegion.Code;
        ToLocation."BET FN Trans With Inv Cr Memo" := true;
        ToLocation.Validate("BET FN Sell To Customer No", SalesScenario.CreateCustomerNo());
        ToLocation.Validate("BET FN Buying From Vendor No", PurchaseScenario.CreateVendorNo());
        ToLocation.Modify();

        // [GIVEN] UA mit Reklamationsgrund erstellen
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, '', false);
        LibraryERM.CreateReturnReasonCode(ReturnReason);
        TransferHeader.Validate("BET FN Return Reason Code", ReturnReason.Code);
        TransferHeader.Modify();

        // [WHEN] UA buchen (ohne Transit)
        BETFNTransfOrdWithoutTrans.SetHideValidationDialog(true);
        BETFNTransfOrdWithoutTrans.run(TransferHeader);

        // [THEN] Geb. Verkaufsrechnung prüfen
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"Transfer Header");
        SalesInvoiceHeader.SetRange("BET FN Source No", TransferHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);

        // [THEN] Geb. Einkaufsrechnung prüfen
        PurchInvHeader.Reset();
        PurchInvHeader.SetRange("BET FN Source Type", Database::"Transfer Header");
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
        // [FEATURE] [Transfer]
        // [SCENARIO] Umlagerungsauftrag anlegen und Geshcäftsbuchungsgruppe ändern. Prüfen, ob Zeilen aktualisiert worden sind.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

        // [WHEN] Geschäftsbuchungsgruppe auf Transfer Header aktualisieren
        LibraryERM.CreateGenBusPostingGroup(GenBusinessPostingGroup);
        TransferHeader.Validate("BET FN General Bus Post Gr", GenBusinessPostingGroup.Code);

        // [THEN] Aktualisierte Geschäftsbuchungsgruppe auf Zeilen prüfen
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindSet();
        repeat
            TransferLine.TestField("BET FN General Bus Post Gr", GenBusinessPostingGroup.Code);
        until TransferLine.Next() = 0;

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
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in both locations.

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        FromLocation.Get(GetDefaultBinMandatoryFromLocationCode());

        // [GIVEN] Create to-location with bins mandatory
        ToLocation.Get(GetDefaultBinMandatoryToLocationCode());

        // [GIVEN] Create transfer order
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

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
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-from Bin Code", Bin.Code);
            TransferLine.Validate("Transfer-To Bin Code", Bin2.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        TransferScenario.PostTransferOrderWithoutTransfer(TransferHeader);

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
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-from location.

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location with bins mandatory
        FromLocation.Get(GetDefaultBinMandatoryFromLocationCode());

        // [GIVEN] Create to-location
        ToLocation.Get(GetDefaultSimpleToLocationCode());

        // [GIVEN] Create transfer order
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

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
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-from Bin Code", Bin.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        TransferScenario.PostTransferOrderWithoutTransfer(TransferHeader);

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
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-to location.

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location
        FromLocation.Get(GetDefaultSimpleFromLocationCode());

        // [GIVEN] Create to-location with bins mandatory
        ToLocation.Get(GetDefaultBinMandatoryToLocationCode());

        // [GIVEN] Create transfer order
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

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
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

            // add bin to line
            TransferLine.Validate("Transfer-To Bin Code", Bin.Code);
            TransferLine.Modify();
        until TransferLine.Next() = 0;

        // [WHEN] post transfer order without transfer
        TransferHeader.SetHideValidationDialog(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        TransferScenario.PostTransferOrderWithoutTransfer(TransferHeader);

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
    procedure PostTransferOrderWithoutTransferWithIncomingBinsAndPartlyQty()
    var
        Bin: Record Bin;
        ItemJournalLine: Record "Item Journal Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        FromLocation: Record Location;
        InTransitLocation: Record Location;
        ToLocation: Record Location;
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        WarehouseEntry: Record "Warehouse Entry";
        ILECountAfterPosting: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountAfterPosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Transfer]
        // [SCENARIO] Post transfer order without transit location. Use bins in transfer-to location. Ship only the first line.
        // [SCENARIO] Bug #15253

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create from-location
        FromLocation.Get(GetDefaultSimpleFromLocationCode());

        // [GIVEN] Create to-location with bins mandatory
        ToLocation.Get(GetDefaultBinMandatoryToLocationCode());

        // [GIVEN] Create transfer order
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);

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
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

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
        TransferScenario.PostTransferOrderWithoutTransfer(TransferHeader);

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
        if not Assert.Compare(ILECountBeforePosting + 2, ILECountAfterPosting) then // 1 transfer line -> 2 Posten (Ausgang/Eingang)
            Error('Anzahl Posten abweichend');

        WarehouseEntry.Reset();
        if not Assert.Compare(WhseEntryCountBeforePosting + 1, WhseEntryCountAfterPosting) then // 1 transfer line -> 1 Posten (nur Eingang)
            Error('Anzahl Posten abweichend');
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInSalesOrder2()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        FromLocation: Record Location;
        InTransitLocation: Record Location;
        ToLocation: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        TransferLine2: Record "Transfer Line";
        TransferShipmentLine: Record "Transfer Shipment Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Create a sales order. Update the unit of measure code. Check if "BET FN Gross Sales Price LCY" has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create locations and add customer price groups
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        // CustomerPriceGroup.Validate("Price Includes VAT", true);
        // CustomerPriceGroup.Modify();
        FromLocation."BET FN Location Price Group" := CustomerPriceGroup.Code;
        FromLocation.Modify();
        ToLocation."BET FN Location Price Group" := CustomerPriceGroup.Code;
        ToLocation.Modify();
        InTransitLocation."BET FN Location Price Group" := CustomerPriceGroup.Code;
        InTransitLocation.Modify();

        // [GIVEN] Add stock to transfer-from location
#pragma warning disable AL0603
        TransferScenario.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", 10, 10, FromLocation.Code, ItemVariant.Code);
#pragma warning restore AL0603

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
        BETFNHelpersPriceCalc.CreatePriceListHeader(
            PriceListHeader,
            '', // Description
            PriceListHeader."Source Group"::Customer, // SourceGroup
            PriceListHeader."Source Type"::"Customer Price Group", // SourceType
            CustomerPriceGroup.Code, // SourceNo
            PriceListHeader."Price Type"::Sale, // PriceType
            CustomerPriceGroup."BET FN Currency Code", // CurrencyCode
            WorkDate(), // StartingDate
            WorkDate(), // EndingDate
            PriceListHeader.Status::Draft, // PriceStatus
            PriceListHeader."Amount Type"::Price, //PriceAmountType
            false,
            Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
            '', // BET FN Source No
            0, // BET FN Source Line No
            NullGuid, // BET FN Source ID
            false
        );
        // PriceListHeader."Price Includes VAT" := true;
        // PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        49.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        Item."Base Unit of Measure", // Unit of Measure Code
        49.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        // create price list line for base unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
        BETFNHelpersPriceCalc.CreatePriceListLine(PriceListLine, // PriceListLine
        NextLineNo, // LineNo
        PriceListHeader.Code, // PriceListCode
        PriceListHeader."Price Type", // PriceType
        PriceListHeader."Source Type", // SourceType
        PriceListHeader."Parent Source No.", // ParentSourceNo
        PriceListHeader."Source No.", // SourceNo
        PriceListHeader."Amount Type", // AmountType
        PriceListLine."Asset Type"::Item, // AssetType
        Item."No.", // AssetNo
        ItemVariant.Code, // VariantCode
        PriceListHeader."Starting Date", // StartingDate
        PriceListHeader."Ending Date", // EndingDate 
        129.95, // LineValue (Unit Price)
        0,  // DiscountValue (Line Discount)
        PriceListHeader.Status,
        '', // Currency Code
        ItemUnitOfMeasureQty3.Code, // Unit of Measure Code
        129.95, // Suggested Retail Price
        CustomerPriceGroup."Price Includes VAT",
        Enum::"BET FN Price List Source Type"::" ", // BET FN Source Type
        '', // BET FN Source No
        0, // BET FN Source Line No
        NullGuid // BET FN Source ID
        );

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify();

        // [GIVEN] Create transfer order for given item and location. One transfer line for each unit of measure (base and qty = 3)
        LibraryWarehouse.CreateTransferHeader(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code);

        // [GIVEN] Create transfer line with base unit of measure.
        TransferScenario.CreateTransferLines_FN(TransferLine, TransferHeader, Item."No.", '1', 1);
        TransferLine.TestField("Unit of Measure Code", Item."Base Unit of Measure");
        TransferLine.TestField("BET FN New Gross Sales Pr LCY", 49.95); // Transfer-to Location
        TransferLine.TestField("BET FN Transit Gs Sales Pr LCY", 49.95); // In-Transit Location

        // [GIVEN] Create transfer line with additional unit of measure qty = 3.
        TransferScenario.CreateTransferLines_FN(TransferLine2, TransferHeader, Item."No.", '1', 1);
        TransferLine2.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        TransferLine2.Modify();
        TransferLine2.TestField("BET FN New Gross Sales Pr LCY", 129.95); // Transfer-to Location
        TransferLine2.TestField("BET FN Transit Gs Sales Pr LCY", 129.95); // In-Transit Location

        // [WHEN] Ship & receive
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, true);

        // [THEN] Check if "BET FN Gross Sales Price LCY" has been updated
        // first transfer line
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferLine."Document No.");
#pragma warning disable AA0210
        TransferShipmentLine.SetRange("Trans. Order Line No.", TransferLine."Line No.");
#pragma warning restore AA0210
        TransferShipmentLine.SetFilter(Quantity, '>%1', 0);
        TransferShipmentLine.FindFirst();

        // Check ILE
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", TransferShipmentLine."Document No.");
        ItemLedgerEntry.SetRange("Document Line No.", TransferShipmentLine."Line No.");
        ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."In-Transit Code");
        ItemLedgerEntry.FindFirst();
        Assert.AreEqual(49.95, ItemLedgerEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // second transfer line
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferLine."Document No.");
        TransferShipmentLine.SetRange("Trans. Order Line No.", TransferLine2."Line No.");
        TransferShipmentLine.SetFilter(Quantity, '>%1', 0);
        TransferShipmentLine.FindFirst();
        // Check ILE
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", TransferShipmentLine."Document No.");
        ItemLedgerEntry.SetRange("Document Line No.", TransferShipmentLine."Line No.");
        ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."In-Transit Code");
        ItemLedgerEntry.FindFirst();
        Assert.AreEqual(129.95, ItemLedgerEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure UndoPostedTransferShipment()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        TransferShipmentLine: Record "Transfer Shipment Line";
        QuantityErr: Label 'The Transfer Shipment Line Quantity should be 0.';
    begin
        // [FEATURE] [Undo Transfer]
        // [SCENARIO] Posts a transfer shipment and undo it. Check if the transfer shipment is undone correctly.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Posted Transfer Shipment
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [WHEN] Undo Transfer Shipment
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.FindFirst();
        CODEUNIT.Run(CODEUNIT::"Undo Transfer Shipment", TransferShipmentLine);

        // [THEN] No error should be thrown and the transfer shipment should be undone correctly.
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Transfer Order No.", TransferHeader."No.");
        TransferShipmentLine.CalcSums(Quantity);
        Assert.AreEqual(0, TransferShipmentLine.Quantity, QuantityErr);

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(true);
    end;

    #region handlers

    [MessageHandler]
    procedure PostedMessageHandler(_Message: Text)
    begin
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure GetDefaultSimpleFromLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleFromLocationCode <> '' then
            exit(DefaultSimpleFromLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleFromLocationCode := Location.Code;
        exit(DefaultSimpleFromLocationCode);
    end;

    local procedure GetDefaultSimpleToLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleToLocationCode <> '' then
            exit(DefaultSimpleToLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleToLocationCode := Location.Code;
        exit(DefaultSimpleToLocationCode);
    end;

    local procedure GetDefaultBinMandatoryFromLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultBinMandatoryFromLocationCode <> '' then
            exit(DefaultBinMandatoryFromLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        DefaultBinMandatoryFromLocationCode := Location.Code;
        exit(DefaultBinMandatoryFromLocationCode);
    end;

    local procedure GetDefaultBinMandatoryToLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultBinMandatoryToLocationCode <> '' then
            exit(DefaultBinMandatoryToLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        DefaultBinMandatoryToLocationCode := Location.Code;
        exit(DefaultBinMandatoryToLocationCode);
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if IsInitialized_G then
            exit;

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
        IsInitialized_G := true;
        Commit();
    end;
}



