// [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Archive] [transfer-customer] [edi] [FN WHS] [commission] [Substitute] [adv-text]
codeunit 92003 "BET FN Sales Documents"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        isInitialized: Boolean;
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';

    trigger OnRun()
    begin
    end;

    [Test]
    procedure SalesOrderCreation()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [WHEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [THEN] Verify Sales Order created.
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();
        SalesLine.TestField("BET FN Size Run");
        SalesLine.TestField("BET FN Size");
        SalesLine.TestField("BET FN Colour");
        SalesLine.TestField("BET FN Division");
        SalesLine.TestField("BET FN Main Waregroup");
        SalesLine.TestField("Item Category Code");
    end;

    [Test]
    procedure SalesOrderDeletion()
    var
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 02.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items and delete the sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Activate "Archive Orders in Sales & Receivables Setup.
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Delete Sales Order.
        SalesHeader.Delete(true);

        // [THEN] Verify that archived sales order is "Deleted manually".
        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesHeaderArchive.SetRange("Version No.", 1);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TestField("BET FN Deleted manually", true);
    end;

    [Test]
    procedure SalesOrderCreationAndRelease()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create and release sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Release sales order.
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] Sales order status must be released
        SalesHeader.TestField(Status, SalesHeader.Status::Released);
    end;

    [Test]
    procedure SalesOrderAsShip_FN()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
        SalesLineCount: Integer;
        PostedSaleShipmentNo: Code[20];
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        // [WHEN] Ship sales order (post).
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] No. of Sales shipment lines must be equal with No. of sales lines.
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.Count(), StrSubstNo(FieldErr, SalesLine.TableCaption(),
            SalesShipmentLine.TableCaption()));
    end;

    [Test]
    procedure SalesOrderAsInvoice_FN()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship & invoice sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Verify posted GL Entries, VAT Entries, Value Entries and Customer Ledger Entries.
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);
        SalesInvoiceHeader.CalcFields(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo, SalesInvoiceHeader.Amount);
    end;

    [Test]
    procedure SalesOrderForWarehouseLocation_FN()
    var
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Post a sales order with warehouse location (using warehouse shipment) and check posted sales shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Release sales order, create & post warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Verify posted quantity in shipment document. Compare posted whse shipment line and sales line.
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesShipmentLine.FindFirst();
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            Assert.AreEqual(SalesLine."Quantity Shipped", PostedWhseShipmentLine.Quantity, StrSubstNo(FieldErr, SalesLine.TableCaption(),
                SalesShipmentLine.TableCaption()));
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure SalesOrderForWarehouseLocationAndPostSalesInvoice()
    var
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        NoSeries: Codeunit "No. Series";
        PostedSaleInvoiceNo: Code[20];
        PostedSaleShipmentNo: Code[20];
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Test if post a sales order with warehouse location and generate posted sales shipment entry.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create sales order and post warehouse shipment with sales invoice creation.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Verify "Quantity Posted" in shipment document.
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesShipmentLine.FindFirst();
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLine.FindSet();
        repeat
            // [THEN] Compare posted whse shipment line and sales line.
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            Assert.AreEqual(SalesLine."Quantity Shipped", PostedWhseShipmentLine.Quantity, StrSubstNo(FieldErr, SalesLine.TableCaption(),
                SalesShipmentLine.TableCaption()));
            // [THEN] Check sales invoice line exists.
            SalesLine2.Reset();
            SalesLine2.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentLine."No."); // ToDo wird nicht gefüllt in FN
            SalesLine2.SetRange("BET FN Posted Whse Shpt Ln No", PostedWhseShipmentLine."Line No.");
            SalesLine2.FindFirst();
            // [THEN] Compare "qty. in invoice" and shipped qty.
            Assert.AreEqual(SalesLine2.Quantity, PostedWhseShipmentLine.Quantity, StrSubstNo(FieldErr, SalesLine2.TableCaption(),
                PostedWhseShipmentLine.TableCaption()));
        until SalesLine.Next() = 0;

        // [WHEN] Post sales invoice
        SalesHeader.Get(SalesLine2."Document Type", SalesLine2."Document No.");
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Verify: GL Entry, VAT Entry, Value Entry and Customer Ledger Entry.
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);
        SalesInvoiceHeader.CalcFields(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo, SalesInvoiceHeader.Amount);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesReturnOrderCreation()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create FN sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [THEN] Verify that sales return order was created.
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(SalesLine);
    end;

    [Test]
    procedure SalesReturnOrderCreationAndRelease()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create and release FN sales return order.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Sales Return Order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [WHEN] Release Sales Return Order.
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] Sales Return Order Status must be released.
        SalesHeader.TestField(Status, SalesHeader.Status::Released);
    end;

    [Test]
    procedure SalesReturnOrderRecieveandInvoice()
    var
        SalesHeader: Record "Sales Header";
        Location: Record Location;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Post FN sales return order (ship & invoice).

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create Sales Return Order and post & invoice.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader, true, true); // Ship, Invoice

        // [THEN] Verify posting of Sales Return Order, G/L Entry, Customer Ledger Entry, Value Entry and VAT Entry.
        // #todo
        // Sales Return Shipment
        // Sales Return Cr.Memo
    end;

    [Test]
    procedure SalesOrderAsShipWithFNWhsePosting_FN()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        SalesLineCount: Integer;
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Verkaufsauftrag liefern
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Anzahl Verkaufsauftragszeilen muss gleich der Verkaufslieferzeilen sein
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.Count(), StrSubstNo(FieldErr, SalesLine.TableCaption(),
            SalesShipmentLine.TableCaption()));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            // [THEN] Artikelposten für Verkaufslieferung muss existieren
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
            ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
            ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry.FindFirst();

            // [THEN] Lagerplatzposten für Verkaufslieferung muss existieren
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", SalesShipmentLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Order");
            WarehouseEntry.SetRange("Source No.", SalesShipmentLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", SalesShipmentLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", SalesShipmentLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", SalesShipmentLine."No.");
            WarehouseEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            WarehouseEntry.FindFirst();
        until SalesShipmentLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount, ItemLedgerEntry.Count(), 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.Count(), 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseEntry: Record "Warehouse Entry";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        SalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag per Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Post Sales Order with Warehouse Shipment.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Post Warehouse Document as Ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Verify Sales Shipment Line Count with Sales Line Count.
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.Count(), StrSubstNo(FieldErr, SalesLine.TableCaption(),
            SalesShipmentLine.TableCaption()));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            // [THEN] Check Item Ledger Entries
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
            ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
            ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry.FindFirst();

            // [THEN] Check Warehouse Entries
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", SalesShipmentLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Order");
            WarehouseEntry.SetRange("Source No.", SalesShipmentLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", SalesShipmentLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", SalesShipmentLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", SalesShipmentLine."No.");
            WarehouseEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            WarehouseEntry.FindFirst();
        until SalesShipmentLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount, ItemLedgerEntry.Count(), 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.Count(), 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderWarehouseShipmentCronusWithFNWhsePosting()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseEntry: Record "Warehouse Entry";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        SalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        exit;
        // beterna SKe 20.03.2024
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Ship Sales Order using a Warehouse Shipment. Use bin entry posting made subsequently.
        // Post warehouse journal lines after item journal lines have been posted, instead of in between (cronus).
        // Clone of SalesOrderWarehouseShipmentWithFNWhsePosting_FN() but with cronus posting codeunit

        // [GIVEN] Setup FN demonstration data
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Create location with bins
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Create sales order
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Post Sales Order with Warehouse Shipment.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Post Warehouse Document as Ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Verify Sales Shipment Line Count with Sales Line Count.
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.Count(), StrSubstNo(FieldErr, SalesLine.TableCaption(),
            SalesShipmentLine.TableCaption()));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            // [THEN] Check Item Ledger Entries
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
            ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
            ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry.FindFirst();

            // [THEN] Check Warehouse Entries
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Reference No.", SalesShipmentLine."Document No.");
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Order");
            WarehouseEntry.SetRange("Source No.", SalesShipmentLine."Order No.");
            WarehouseEntry.SetRange("Source Line No.", SalesShipmentLine."Order Line No.");
            WarehouseEntry.SetRange("Bin Code", SalesShipmentLine."Bin Code");
            WarehouseEntry.SetRange("Item No.", SalesShipmentLine."No.");
            WarehouseEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
            WarehouseEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
            WarehouseEntry.FindFirst();
        until SalesShipmentLine.Next() = 0;

        // [THEN] Global Buffers of the Single Instance Buffer codeunits must be empty. The system cannot post more entries then document lines.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount, ItemLedgerEntry.Count(), 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.Count(), 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure MultipleSalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        BinContent: Record "Bin Content";
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesHeader3: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNWarehouseJnlLnBuf: Codeunit "BET FN Warehouse Jnl Ln Buf";
        ILECountBeforePosting: Integer;
        SalesLineCount: Integer;
        SalesLineCount2: Integer;
        SalesLineCount3: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        exit;
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] 3 Verkaufsaufträge in einem Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] 3 Verkaufsaufträge anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // 1st Sales Order
        SalesHeader3.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        // 2nd Sales Order
        SalesHeader3.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type"::Order);
        SalesLineCount2 := SalesLine.Count();

        // 3rd Sales Order
        Clear(BETFNLibrarySales);
        SalesHeader3.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader3, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader3);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader3."No.");
        SalesLine.SetRange("Document Type", SalesHeader3."Document Type"::Order);
        SalesLineCount3 := SalesLine.Count();

        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders
        BETFNLibrarySales.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No." + '|' + SalesHeader3."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // Post Warehouse Shipment.
        PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] Global Buffer is empty after posting
        BETFNWarehouseJnlLnBuf.GetWhseJnlLinesFromBuffer_FN(WarehouseJournalLine);
        Assert.Compare(WarehouseJournalLine.Count(), 0);

        // [THEN] Find 3 Sales Shipments
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetFilter("Order No.", SalesHeader."No." + '|' + SalesHeader2."No." + '|' + SalesHeader3."No.");
        SalesShipmentHeader.FindSet();
        Assert.Compare(SalesShipmentHeader.Count(), 3);
        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
            SalesShipmentLine.FindSet();
            repeat
                // [THEN] Check Item Ledger Entries
                ItemLedgerEntry.Reset();
                ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
                ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
                ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
                ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
                ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
                ItemLedgerEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
                ItemLedgerEntry.FindFirst();

                // [THEN] Check Warehouse Entries
                WarehouseEntry.Reset();
                WarehouseEntry.SetRange("Reference No.", SalesShipmentLine."Document No.");
                WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Order");
                WarehouseEntry.SetRange("Source No.", SalesShipmentLine."Order No.");
                WarehouseEntry.SetRange("Source Line No.", SalesShipmentLine."Order Line No.");
                WarehouseEntry.SetRange("Bin Code", SalesShipmentLine."Bin Code");
                WarehouseEntry.SetRange("Item No.", SalesShipmentLine."No.");
                WarehouseEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
                WarehouseEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
                WarehouseEntry.FindFirst();
            until SalesShipmentLine.Next() = 0;
        until SalesShipmentHeader.Next() = 0;

        // [THEN] die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount + SalesLineCount2 + SalesLineCount3, ItemLedgerEntry.Count(), 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount + SalesLineCount2 + SalesLineCount3, WarehouseEntry.Count(), 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderWhseShipmentReleaseChecks()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipNo: Code[20];
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen und freigeben. Div. Felder auf Zeilen müssen gefüllt sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);
        BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment();

        // [WHEN] Create sales order and create/release warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        WhseShipNo := ReleaseWarehouseDocument(SalesHeader."No.");

        // [THEN] warehouse shipment header is released
        WarehouseShipmentHeader.Get(WhseShipNo);
        WarehouseShipmentHeader.TestField(Status, WarehouseShipmentHeader.Status::Released);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WhseShipNo);
        WarehouseShipmentLine.FindSet();
        repeat
            // [THEN] warehouse shipment lines are released
            WarehouseShipmentLine.TestField("BET FN Header Status", WarehouseShipmentHeader.Status);
        until WarehouseShipmentHeader.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
    end;

    [Test]
    procedure SalesOrderWhseShipmentForBlockedCustomer()
    var
        Customer: Record Customer;
        BETFNCustomerBlockReason: Record "BET FN Customer Block Reason";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        ExpErrorMsgENLbl: Label 'Customer';
        ExpErrorMsgDELbl: Label 'Debitor';
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen für Debitor der für Lieferung gesperrt ist. Das darf nicht möglich sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Verkaufsauftrag Debitor mit Sperrgrund für erstellen.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        BETFNLibrarySales.CreateCustomerBlockReason(BETFNCustomerBlockReason, false, false, true, 0);
        Customer."BET FN Customer Block Rsn Code" := BETFNCustomerBlockReason.Code;
        Customer.Modify();

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // [WHEN] WA freigeben/buchen
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        asserterror BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Fehlermeldung verhindert Freigabe
        if System.GlobalLanguage() = 1031 then begin // support de-de error message
            if CopyStr(GetLastErrorText(), 1, 5) <> CopyStr(ExpErrorMsgDELbl, 1, 5) then
                Error('Unexpected error: %1', GetLastErrorText());
        end else
            if CopyStr(GetLastErrorText(), 1, 5) <> CopyStr(ExpErrorMsgENLbl, 1, 5) then
                Error('Unexpected error: %1', GetLastErrorText());

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure CreateOUTORDRSPOnWarehouseRelease()
    var
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNEDIPartnerOrderType: Record "BET FN EDI Partner Order Type";
        Customer: Record Customer;
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales] [edi]
        // [SCENARIO] Prüfen, ob OUT ORDRSP für WA erstellt wird bei WA-Freigabe

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Verkaufsauftrag & Warenausgang für Debitor mit EDI Partner und aktiver OUT ORDRSP Erstellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();
        BETFNEDIPartner."Create OUT ORDRSP" := true;
        BETFNEDIPartner.Modify();

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, Customer."No.");

        // [GIVEN] Create EDI Partner Assigned Order Type
        BETFNLibraryEDI.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, 1, SalesHeader."BET FN Order Type Variable", 2, 0, 0); // Create on Whse Rls

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // [WHEN] WA Freigabe
        ReleaseWarehouseDocument(SalesHeader."No.");

        // [THEN] Es wurde ein EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", Database::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure CheckSalesPrice()
    var
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PriceListLine: Record "Price List Line";
        CustomerNo: Code[20];
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Fashion Preisfindung prüfen

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Item. Sales Price has Suggested Retail Price.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);

        // [GIVEN] Create Customer with same Customer Price Group as Sales Price
        CustomerNo := BETFNLibrarySales.CreateCustomerNo();

        PriceListLine.Reset();
        PriceListLine.SetRange("Source No.", 'RETAIL');
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", Item."No.");
        PriceListLine.SetRange("Price Includes VAT", true);
        PriceListLine.FindFirst();

        Customer.Get(CustomerNo);
        Customer.Validate("Customer Price Group", PriceListLine."Source No.");
        Customer.Modify();

        // [GIVEN] Create Sales Order Header.
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, CustomerNo);

        // [WHEN] Create Sales Line for Item Variant.
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);

        // [THEN] Verify Suggested Retail Price. on Sales Line.
        SalesLine.TestField("Unit Price");
        SalesLine.TestField("BET FN Suggested Retail Price");

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    procedure CreateBinAndBinContent(var Bin: Record Bin; LocationCode: Code[10]; ItemNo: Code[20]; UnitOfMeasure: Code[10]; IsDefault: Boolean)
    var
        BinContent: Record "Bin Content";
    begin
        // beterna SKe 06.06.2019
        // Bin und Bin
        LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID(), '', '');
        LibraryWarehouse.CreateBinContent(BinContent, Bin."Location Code", '', Bin.Code, ItemNo, '', UnitOfMeasure);
        BinContent.Validate(Default, IsDefault);
        BinContent.Modify(true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommission()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        NoOfDocComLines: Decimal;
        NoOfSalesLines: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] commission lines created and calculated.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TestField("Agent No.", SalesLine."BET FN Agent No");
            BETFNDocumentCommissionLn.TestField("Commission Code", BETFNAgent."Commission Code");
            BETFNDocumentCommissionLn.TestField("Commission %", BETFNAgent."Commission %");
            BETFNDocumentCommissionLn.TestField("Original Commission Code", BETFNDocumentCommissionLn."Commission Code");
            BETFNDocumentCommissionLn.TestField("Original Commission %", BETFNDocumentCommissionLn."Commission %");
            BETFNDocumentCommissionLn.TestField("Main Agent", true);

            // check calculation (on release)
            BETFNDocumentCommissionLn.TestField(Amount, SalesLine.Amount);
            BETFNDocumentCommissionLn.TestField("Amount Including VAT", SalesLine."Amount Including VAT");
            BETFNDocumentCommissionLn.TestField("Discount %", SalesLine."Line Discount %");

        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        NoOfSalesLines := SalesLine.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndReopenSO()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Reopen sales order to delete commission lines.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [GIVEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Reopen sales order
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [THEN] Comm. lines values must be resetted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindSet();
            repeat
                BETFNDocumentCommissionLn.TestField(Amount, 0);
                BETFNDocumentCommissionLn.TestField("Amount Including VAT", 0);
                BETFNDocumentCommissionLn.TestField("Discount Amount", 0);
                BETFNDocumentCommissionLn.TestField("Currency Code", '');
                BETFNDocumentCommissionLn.TestField("Posting Date", 0D);
                BETFNDocumentCommissionLn.TestField("Calculated Commission %", 0);
                BETFNDocumentCommissionLn.TestField("Commission Amount", 0);
                BETFNDocumentCommissionLn.TestField("Base Amount", 0);
                BETFNDocumentCommissionLn.TestField(Status, BETFNDocumentCommissionLn.Status::Open);
            until BETFNDocumentCommissionLn.Next() = 0;
        until SalesLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndRecreateSalesLines()
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        NoOfSalesLines: Decimal;
        NoOfDocComLines: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Renumber sales line line nos (simulate AutoSplitKey).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine2 := SalesLine;
            SalesLine2."Line No." := SalesLine."Line No." / 2;
            SalesLine2.Insert(true);
            SalesLine.Delete();
        until SalesLine.Next() = 0;

        NoOfSalesLines := SalesLine.Count;

        // validate agent no. to trigger commission line creation
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no.
        SalesHeader.SetHideValidationDialog(true);
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer.Validate("BET FN Agent No", BETFNAgent.Code);
        Customer.Modify();
        SalesHeader.Validate("Sell-to Customer No.", Customer."No.");
        SalesHeader.Modify();

        // [THEN] Commission lines must be created for new sales line line nos.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
    procedure SalesOrderChangeAgent()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNAgent2: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        NoOfSalesLines: Decimal;
        NoOfDocComLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with commission lines. Change agent and check if prov lines for new agent have been created.

        Initialize();

        // [GIVEN] Create sales order with agent.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [WHEN] Change agent
        BETFNLibrarySales.CreateAgent(BETFNAgent2);
        SalesHeader.Validate("BET FN Agent No", BETFNAgent2.Code);
        SalesHeader.Modify();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        NoOfSalesLines := SalesLine.Count();
        repeat
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TestField("Agent No.", SalesLine."BET FN Agent No");
            BETFNDocumentCommissionLn.TestField("Commission Code", BETFNAgent2."Commission Code");
            BETFNDocumentCommissionLn.TestField("Commission %", BETFNAgent2."Commission %");
            BETFNDocumentCommissionLn.TestField("Original Commission Code", BETFNDocumentCommissionLn."Commission Code");
            BETFNDocumentCommissionLn.TestField("Original Commission %", BETFNDocumentCommissionLn."Commission %");
            BETFNDocumentCommissionLn.TestField("Main Agent", true);
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndLineUpdates()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAgent: Record "BET FN Agent";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Change sales line data to see if com. lines get updated.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Change agent on first sales line.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindFirst();
        Clear(BETFNAgent);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        SalesLine.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesLine.Modify();

        // [THEN] commission line must be updated with new agent.
        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
        BETFNDocumentCommissionLn.FindFirst();
        BETFNDocumentCommissionLn.TestField("Agent No.", SalesLine."BET FN Agent No");
        BETFNDocumentCommissionLn.TestField("Commission Code", BETFNAgent."Commission Code");
        BETFNDocumentCommissionLn.TestField("Commission %", BETFNAgent."Commission %");
        BETFNDocumentCommissionLn.TestField("Original Commission Code", BETFNDocumentCommissionLn."Commission Code");
        BETFNDocumentCommissionLn.TestField("Original Commission %", BETFNDocumentCommissionLn."Commission %");
        BETFNDocumentCommissionLn.TestField("Main Agent", true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndUpdateCommissionCode()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommission: Record "BET FN Commission";
        BETFNDocumentCommissionLn: Record "BET FN Document Commission Ln";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        NoOfDocComLines: Decimal;
        NoOfSalesLines: Decimal;
    begin
        // [FEATURE] [Sales] [commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Update commission code and check if prov lines have been updated.

        Initialize();

        // [GIVEN] Create sales order with commission lines.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [WHEN] change commission code.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            Clear(BETFNCommission);
            BETFNLibrarySales.CreateCommission(BETFNCommission);
            SalesLine.Validate("BET FN Commission Code", BETFNCommission.Code);
            SalesLine.Modify(true);
        until SalesLine.Next() = 0;

        // [THEN] commission line must be updated with new commission code.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TestField("Agent No.", SalesLine."BET FN Agent No");
            BETFNDocumentCommissionLn.TestField("Commission Code", SalesLine."BET FN Commission Code");
            BETFNDocumentCommissionLn.TestField("Commission %", 0);
            BETFNDocumentCommissionLn.TestField("Manual Commission", true);
        until SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        NoOfSalesLines := SalesLine.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure CreateSubstituteOrder()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        BETFNSubstituteOrderMgt: Codeunit "BET FN Substitute Order Mgt";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [WHEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, true);

        // [THEN] Verify substitute order created.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", true);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            // find substitute order line.
            SalesLine2.Reset();
            SalesLine2.SetRange("Document Type", SalesHeader2."Document Type");
            SalesLine2.SetRange("BET FN From Return Order No", SalesLine."Document No.");
            SalesLine2.SetRange("BET FN From Return Order Ln No", SalesLine."Line No.");
            SalesLine2.FindFirst();
            SalesLine2.TestField(Type, SalesLine.Type);
            SalesLine2.TestField("No.", SalesLine."No.");
            SalesLine2.TestField("Variant Code", SalesLine."Variant Code");

            SalesLine.TestField("BET FN Substitute Order No", SalesLine2."Document No.");
            SalesLine.TestField("BET FN Substitute Order Ln No", SalesLine2."Line No.");
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CreateSubstituteOrderAndDeleteIt()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNSubstituteOrderMgt: Codeunit "BET FN Substitute Order Mgt";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete it

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, true);

        // [WHEN] Delete substitute order.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", true);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();
        SalesHeader2.Delete(true);

        // [THEN] Linked fields on source sales line must be cleared.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Substitute Order No", '');
            SalesLine.TestField("BET FN Substitute Order Ln No", 0);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CreateSubstituteOrderAndDeleteReturnOrder()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNSubstituteOrderMgt: Codeunit "BET FN Substitute Order Mgt";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete source sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, true);

        // [WHEN] Delete source sales order.
        SalesHeader.Delete(true);

        // [THEN] Linked fields on substitute order sales line must be cleared.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", true);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN From Return Order No", '');
            SalesLine.TestField("BET FN From Return Order Ln No", 0);
        until SalesLine.Next() = 0;
    end;


    [Test]
    procedure CheckGrossSalesPrice()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check gross sales price calculation.

        Initialize();

        // [GIVEN] Create location with customer price group 'RETAIL'.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location.Validate("BET FN Location Price Group", 'RETAIL');
        Location.Modify();

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Find first created sales line
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindFirst();

        // [THEN] "BET FN Gross Sales Price LCY" must be calculated.
        SalesLine.TestField("BET FN Gross Sales Price LCY");
    end;

    [Test]
    procedure CalcFNAmountFields()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Trigger amount calculation
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.UpdateAmounts();
        until SalesLine.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();

        SalesLine.TestField("BET FN Amount LCY", SalesLine.Amount);
        SalesLine.TestField("BET FN Invoice Disc Amt LCY", SalesLine."Inv. Discount Amount");
    end;

    [Test]
    procedure ResetFNAmountFields()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Trigger amount calculation
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.UpdateAmounts();
        until SalesLine.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();
        SalesLine.Validate(Quantity, 0);
        SalesLine.Modify(true);

        SalesLine.TestField("BET FN Amount LCY", 0);
        SalesLine.TestField("BET FN Invoice Disc Amt LCY", 0);
    end;

    [Test]
    procedure CheckCanceledAmountLCYOnSalesLine()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        AmountLCYBuffer: Decimal;
    begin
        // beterna SKe 11.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and cancel all lines. Check if "canceled amount" equals former line amount.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Cancel sales order.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            AmountLCYBuffer := SalesLine."BET FN Amount LCY";
            SalesLine.Validate("BET FN Canceled", true);
            // [THEN] canceled amount equals former line amount.
            SalesLine.TestField("BET FN Canceled Amount LCY", AmountLCYBuffer);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckRealizedGrossSalesPriceCalculation()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and check "Realized Gross Sales Price (L." Calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Find first sales line.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(SalesLine);

        // [THEN] "Realized Gross Sales Price (L." must be calculated.
        // #todo
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvText()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Check if texts are copied to sales order.

        Initialize();

        // [GIVEN] Create sales order for items with adv text.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [WHEN] Loop through sales lines.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            // [THEN] Adv text must be copied to sales line.
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(SalesLine."Line No."));
            Assert.RecordIsNotEmpty(BETFNAdvancedTextMgtHdr);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvTextAndDeleteSalesLine()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Delete sales line and check if adv text gets deleted.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Adv texts must be copied to sales lines.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(SalesLine."Line No."));
            BETFNAdvancedTextMgtHdr.FindFirst();
        until SalesLine.Next() = 0;

        // [WHEN] Delete sales line.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.DeleteAll(true);

        // [THEN] Adv text must be deleted.
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(SalesLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvTextAndUpdateSalesLine()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        Item: Record Item;
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        ItemVariant: Record "Item Variant";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Update sales line with new item.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create new item.
        BETFNLibraryInventory.CreateItemFN(Item, ItemVariant);

        // [WHEN] Find first sales line and change item no.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();
        SalesLine.Validate("No.", Item."No.");

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text.
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", Format(SalesLine."Line No."));
        Assert.RecordIsEmpty(BETFNAdvancedTextMgtHdr);
    end;

    [Test]
    procedure CheckWeightsFromItemVariantOnSalesLine()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ItemVariant: Record "Item Variant";
    begin
        // beterna SKe 18.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order for items with weights and check calculated weights on sales line.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Add weights to item variant in last sales line.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindLast();
        ItemVariant.Get(SalesLine."No.", SalesLine."Variant Code");
        ItemVariant."BET FN Net Weight" := 1;
        ItemVariant."BET FN Tara Weight" := 1;
        ItemVariant."BET FN Gross Weight" := 1;
        ItemVariant.Modify();

        // [WHEN] Validate variant code.
        SalesLine.Validate("Variant Code");
        SalesLine.Modify(true);

        // [THEN] Weights mus be calculated on sales line.
        SalesLine.TestField("Gross Weight", ItemVariant."BET FN Gross Weight" * SalesLine."Qty. per Unit of Measure");
        SalesLine.TestField("Net Weight", ItemVariant."BET FN Net Weight" * SalesLine."Qty. per Unit of Measure");
    end;

    [Test]
    procedure CheckNetOutstandingAmounts()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order and check outstanding amount calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Outstanding amount equals amount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            Assert.AreNearlyEqual(SalesLine."BET FN Net Outstanding Amount",
              (SalesLine.Amount * SalesLine."Outstanding Quantity" / SalesLine.Quantity), 0.1, SalesLine.FieldCaption("BET FN Net Outstanding Amount"));

            Assert.AreNearlyEqual(SalesLine."BET FN Net Outstanding Amt LCY",
              (SalesLine.Amount * SalesLine."Outstanding Quantity" / SalesLine.Quantity), 0.1, SalesLine.FieldCaption("BET FN Net Outstanding Amt LCY"));
        until SalesLine.Next() = 0;

        // [WHEN] Set quantity to zero.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate(Quantity, 0);
            SalesLine.Modify(true);
        until SalesLine.Next() = 0;

        // [THEN] Outstanding amounts must be zero.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Net Outstanding Amount", 0);
            SalesLine.TestField("BET FN Net Outstanding Amt LCY", 0);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure GetUnitPriceForReturnOrderFromLastPostedInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesRetOrdHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        AddToUnitPrice: Decimal;
    begin
        exit;
        // beterna SKe 19.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales return order and get unit prices from last posted sales invoice instead of regular price finding

        // [GIVEN] Create sales order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Add +10.00 to unit price for all order lines.
        AddToUnitPrice := 10;
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Unit Price", SalesLine."Unit Price" + AddToUnitPrice);
            SalesLine.Modify();
        until SalesLine.Next() = 0;

        // [GIVEN] Post sales order as ship and invoice.
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [GIVEN] Sales invoice unit price is +10 higher than regular sales price of item
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesInvoiceLine.Reset();
            SalesInvoiceLine.SetRange("Order No.", SalesLine."Document No.");
            SalesInvoiceLine.SetRange("Order Line No.", SalesLine."Line No.");
            SalesInvoiceLine.FindFirst();
            SalesInvoiceLine.TestField("Unit Price", SalesLine."Unit Price");
        until SalesLine.Next() = 0;

        // [WHEN] Create fashion sales return order for sales order.
        BETFNLibrarySales.CreateSalesReturnOrderForSalesOrder_FN(SalesRetOrdHeader, SalesHeader);

        // [THEN] Sales return order line must use unit price from posted sales invoice instead of regular price.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesRetOrdHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesRetOrdHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("BET FN Price From Sales Inv No");
            SalesLine.TestField("BET FN Pr Frm Sales Inv Ln No");
            SalesInvoiceLine.Reset();
            SalesInvoiceLine.SetRange("Document No.", SalesLine."BET FN Price From Sales Inv No");
            SalesInvoiceLine.SetRange("Line No.", SalesLine."BET FN Pr Frm Sales Inv Ln No");
            SalesInvoiceLine.FindFirst();
            SalesLine.TestField("Unit Price", SalesInvoiceLine."Unit Price"); // should be regular price + 10.00
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckWholeDiscountForSalesReturnOrderV15()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Discount: Decimal;
    begin
        // beterna SKe 19.09.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount is kept.

        // [GIVEN] Create sales return order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Add 10% whole discount.
        Discount := 10.0;
        SalesHeader.Validate("BET FN Whole Discount Pctg", Discount);
        SalesHeader.Modify(true);

        // [GIVEN] Sales lines have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("Line Discount %", Discount);
        until SalesLine.Next() = 0;

        // [WHEN] Call UpdateUnitPrice() to trigger "Line Discount %"-modification.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.UpdateUnitPrice(0);
            SalesLine.Modify(true);
        until SalesLine.Next() = 0;

        // [THEN] Sales lines still have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("Line Discount %", Discount);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckDoCompleteWhseShipments()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        exit;
        // beterna SKe 11.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Set "Qty. to Ship" to "1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.FindLast();

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", 1);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // [WHEN] Post warehouse shipment
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Warehouse shipment must be deleted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            WarehouseShipmentLine.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
            WarehouseShipmentLine.SetRange("Source No.", SalesLine."Document No.");
            WarehouseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsEmpty(WarehouseShipmentLine);
        until SalesLine.Next() = 0;

    end;

    [Test]
    procedure CheckDoNotCompleteWhseShipments()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        // beterna SKe 11.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is not deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Shipment"
        BETFNHelpersSetup.DisableCompleteWhseShipment();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Set "Qty. to Ship" to "Quantity - 1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.FindLast();

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", WarehouseShipmentLine.Quantity - 1);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // [WHEN] Post warehouse shipment
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Warehouse shipment must not be deleted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            WarehouseShipmentLine.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
            WarehouseShipmentLine.SetRange("Source No.", SalesLine."Document No.");
            WarehouseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsNotEmpty(WarehouseShipmentLine);
        until SalesLine.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        BETFNHelpersSetup.EnableCompleteWhseShipment();
    end;

    [Test]
    procedure CheckFNFieldsOnPostedWhseShptLine()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        exit;
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment line.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // add a line discount
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Line Discount %", 10);
            SalesLine.Modify();
        until SalesLine.Next() = 0;

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment lines must be filled
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            PostedWhseShipmentLine.TestField("BET FN Unit Price");
            PostedWhseShipmentLine.TestField("BET FN Line Discount Pctg");
            PostedWhseShipmentLine.TestField("BET FN Amount");
            PostedWhseShipmentLine.TestField("BET FN Amount LCY");
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckFNFieldsOnPostedWhseShpHeader()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
    begin
        exit;
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment header.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        // save warehouse shipment header before posting to compare values
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindLast();

        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment header must be filled
        PostedWhseShipmentHeader.Reset();
        PostedWhseShipmentHeader.SetRange("BET FN Source Document", PostedWhseShipmentHeader."BET FN Source Document"::"Sales Order");
        PostedWhseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        PostedWhseShipmentHeader.FindLast();

        PostedWhseShipmentHeader.TestField("BET FN Allocation Document No", WarehouseShipmentHeader."BET FN Allocation Document No");
        PostedWhseShipmentHeader.TestField("BET FN Source Type", WarehouseShipmentHeader."BET FN Source Type");
        PostedWhseShipmentHeader.TestField("BET FN Source Subtype", WarehouseShipmentHeader."BET FN Source Subtype");
        PostedWhseShipmentHeader.TestField("BET FN Source No", WarehouseShipmentHeader."BET FN Source No");
        PostedWhseShipmentHeader.TestField("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document");
        PostedWhseShipmentHeader.TestField("BET FN Destination Type", WarehouseShipmentHeader."BET FN Destination Type");
        PostedWhseShipmentHeader.TestField("BET FN Destination No", WarehouseShipmentHeader."BET FN Destination No");
        PostedWhseShipmentHeader.TestField("BET FN Payment Terms Code", WarehouseShipmentHeader."BET FN Payment Terms Code");
        PostedWhseShipmentHeader.TestField("BET FN Payment Method Code", WarehouseShipmentHeader."BET FN Payment Method Code");
        PostedWhseShipmentHeader.TestField("BET FN Currency Code", WarehouseShipmentHeader."BET FN Currency Code");
        PostedWhseShipmentHeader.TestField("BET FN Picking List Printed", WarehouseShipmentHeader."BET FN Picking List Printed");
        PostedWhseShipmentHeader.TestField("BET FN First Print D Pickg Lt", WarehouseShipmentHeader."BET FN First Print D Pickg Lt");
        PostedWhseShipmentHeader.TestField("BET FN No Printed", WarehouseShipmentHeader."BET FN No Printed");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Code", WarehouseShipmentHeader."BET FN Ship To Code");

        PostedWhseShipmentHeader.TestField("BET FN Ship To Name", WarehouseShipmentHeader."BET FN Ship To Name");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Name 2", WarehouseShipmentHeader."BET FN Ship To Name 2");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Address", WarehouseShipmentHeader."BET FN Ship To Address");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Address 2", WarehouseShipmentHeader."BET FN Ship To Address 2");
        PostedWhseShipmentHeader.TestField("BET FN Ship To City", WarehouseShipmentHeader."BET FN Ship To City");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Contact", WarehouseShipmentHeader."BET FN Ship To Contact");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Posting Code", WarehouseShipmentHeader."BET FN Ship To Posting Code");
        PostedWhseShipmentHeader.TestField("BET FN Ship To County", WarehouseShipmentHeader."BET FN Ship To County");
        PostedWhseShipmentHeader.TestField("BET FN Ship To Cntry Rgn Code", WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code");

        PostedWhseShipmentHeader.TestField("BET FN Prepayment Necessary", WarehouseShipmentHeader."BET FN Prepayment Necessary");
        PostedWhseShipmentHeader.TestField("BET FN Prepayment Invoice Pstd", WarehouseShipmentHeader."BET FN Prepayment Invoice Pstd");
        PostedWhseShipmentHeader.TestField("BET FN Prepayment Cr Memo Pstd", WarehouseShipmentHeader."BET FN Prepayment Cr Memo Pstd");
        PostedWhseShipmentHeader.TestField("BET FN Advance Prepayments", WarehouseShipmentHeader."BET FN Advance Prepayments");
        PostedWhseShipmentHeader.TestField("BET FN Advance Prepayments Frm", WarehouseShipmentHeader."BET FN Advance Prepayments Frm");
        PostedWhseShipmentHeader.TestField("BET FN Advance Prepayments At", WarehouseShipmentHeader."BET FN Advance Prepayments At");

        PostedWhseShipmentHeader.TestField("BET FN Last Tracking ID", WarehouseShipmentHeader."BET FN Last Tracking ID");

        // PostedWhseShipmentHeader.TestField("Picking Type", WarehouseShipmentHeader."Picking Type");
    end;

    [Test]
    procedure CheckFNFieldsOnWhseEntriesPostedFromWarehouseShipment()
    var
        Item: Record Item;
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        exit;
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        BETFNHelpersSetup.DisableFNWhseEntryPosting();

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Check warehouse entries
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Whse. Document Type", WarehouseEntry."Whse. Document Type"::Shipment);
            WarehouseEntry.SetRange("Whse. Document No.", PostedWhseShipmentLine."No.");
            WarehouseEntry.SetRange("Whse. Document Line No.", PostedWhseShipmentLine."Line No.");
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PostedWhseShipmentLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PostedWhseShipmentLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PostedWhseShipmentLine."BET FN Colour");
            WarehouseEntry.TestField("BET FN Item Category Code", PostedWhseShipmentLine."BET FN Item Category Code");
            Item.Get(PostedWhseShipmentLine."Item No.");
#pragma warning disable AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No", Item."Vendor Item No.");
#pragma warning restore AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No 50", Item."Vendor Item No.");
            WarehouseEntry.TestField("BET FN Item No 2", Item."No. 2");
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckFNFieldsOnWhseEntriesPostedFromWarehouseShipmentWithFNWhsePosting()
    var
        Item: Record Item;
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        exit;
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment with FN Whse. Entry Posting and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Check Warehouse Entries
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Whse. Document Type", WarehouseEntry."Whse. Document Type"::Shipment);
            WarehouseEntry.SetRange("Whse. Document No.", PostedWhseShipmentLine."No.");
            WarehouseEntry.SetRange("Whse. Document Line No.", PostedWhseShipmentLine."Line No.");
            WarehouseEntry.FindFirst();
            WarehouseEntry.TestField("BET FN Size Run", PostedWhseShipmentLine."BET FN Size Run");
            WarehouseEntry.TestField("BET FN Size", PostedWhseShipmentLine."BET FN Size");
            WarehouseEntry.TestField("BET FN Colour", PostedWhseShipmentLine."BET FN Colour");
            WarehouseEntry.TestField("BET FN Item Category Code", PostedWhseShipmentLine."BET FN Item Category Code");
            Item.Get(PostedWhseShipmentLine."Item No.");
#pragma warning disable AL0432
            WarehouseEntry.TestField("BET FN Vendor Item No 50", CopyStr(Item."Vendor Item No.", 1, 35));
#pragma warning restore AL0432
            WarehouseEntry.TestField("BET FN Item No 2", Item."No. 2");
        until SalesLine.Next() = 0;

    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerTrue,SalesListPageHandler')]
    procedure DropShipmentWithShipToCodeAndPurchOrderPost()
    var
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
    begin
        exit;
        // beterna SKe 11.11.2020
        // [FEATURE] [Sales] [Purchase] [Drop Shipment]
        // [SCENARIO] Create sales order with direct shipment. Post the purchase order and check the fn fields on sales shipment header and line.

        Initialize();

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create drop shipment sales Order.
        BETFNLibrarySales.CreateSalesOrderWithShipToAddress(SalesHeader, Location.Code, '');

        SalesHeader."Invoice Discount Calculation" := SalesHeader."Invoice Discount Calculation"::Amount;
        SalesHeader."Invoice Discount Value" := 1.0;
        SalesHeader.Validate("Currency Code", BETFNLibrarySales.CreateCurrency());
        SalesHeader.Modify();

        BETFNLibrarySales.CreateDropShipmentSalesLines(SalesHeader);

        // [GIVEN] Create drop shipment purchase order.
        BETFNLibrarySales.CreateDropShipmentPurchaseOrder(PurchaseHeader, SalesHeader, '');

        // [WHEN] Receive purchase order (post).
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [THEN] Check fn fields on sales shipment header
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindLast();

        SalesShipmentHeader.TestField("BET FN Invoice Discount Calcu", SalesHeader."Invoice Discount Calculation");
        SalesShipmentHeader.TestField("BET FN Invoice Discount Value", SalesHeader."Invoice Discount Value");
        SalesShipmentHeader.TestField("BET FN Shipped Not Invoiced", true);

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        repeat
            SalesShipmentLine.TestField("Item Charge Base Amount");
            SalesShipmentLine.TestField("BET FN Currency Code Normal");
            SalesShipmentLine.TestField("BET FN Amount LCY");
        until SalesShipmentLine.Next() = 0;
    end;

    [Test]
    procedure ShipmentDateWithoutCalendar()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        // beterna SKe 16.11.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and do not use calendar. Check if shipment date has been transfered from header to lines.

        // [GIVEN] Set "Use Calendar for Sale" = false in fashion setup.
        Initialize();
        BETFNHelpersSetup.DisableUseCalendarForSale();

        // [WHEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SalesHeader.Validate("Shipment Date", WorkDate());
        SalesHeader.Modify();

        // [THEN] Check if sales lines have the same shipment date as the sales header
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.TestField("Shipment Date", SalesHeader."Shipment Date");
        until SalesLine.Next() = 0;

        // Teardown
        BETFNHelpersSetup.EnableUseCalendarForSale();
    end;

    [Test]
    procedure CheckWhseShipmentNosInSalesInvoice()
    var
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        PostedWhseShipmentLine2: Record "Posted Whse. Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        ShippingAgent: Record "Shipping Agent";
        NoSeries: Codeunit "No. Series";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        CustomerCode: Code[20];
        PostedSaleShipmentNo: Code[20];
        PostedSaleShipmentNo2: Code[20];
        ShipmentNoTxt: Label 'Whse. Shipment No. %1 (%2):', Comment = '%1 %2';
        Description: Text;
    begin
        exit;
        // beterna SKe 11.02.2021
        // [FEATURE] [Sales] [Warehouse Shipment] [Get Source Documents]
        // [SCENARIO] Post 2 warehouse shipments. Add shipments to invoice and check if description line contains whse shipment
        // [SCENARIO] FN ticket 1532 bug #11197

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create 1st sales order, create & post warehouse shipment.
        CustomerCode := BETFNLibrarySales.CreateCustomerNo();
        LibraryInventory.CreateShippingAgent(ShippingAgent);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, CustomerCode);
        SalesHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        SalesHeader.Modify();
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        // Post first warehouse shipment
        // BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment(); // init with zero
        BETFNLibrarySales.ClearQtyToShipInWarehouseDocument(SalesHeader."No."); // init with zero
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 10000); //ship only first line
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 10000, false);

        // get first posted warehouse shipment no.
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        PostedWhseShipmentLine.SetRange("Source Line No.", 10000);
        PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        PostedWhseShipmentLine.FindLast();

        // [GIVEN] Create 2nd sales order, create & post warehouse shipment.
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        PostedSaleShipmentNo2 := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0); //ship all other lines
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // get 2nd posted warehouse shipment no.
        PostedWhseShipmentLine2.Reset();
        PostedWhseShipmentLine2.SetRange("Source Type", Database::"Sales Line");
        PostedWhseShipmentLine2.SetRange("Source No.", SalesHeader."No.");
        PostedWhseShipmentLine2.FindLast();

        // [WHEN] Create sales invoice and add all shipment lines.
        LibrarySales.CreateSalesHeader(SalesHeader2, SalesHeader2."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        SalesGetShipment.SetSalesHeader(SalesHeader2);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetFilter("Document No.", '%1|%2', PostedSaleShipmentNo, PostedSaleShipmentNo2);
        if not SalesShipmentLine.IsEmpty() then
            SalesGetShipment.CreateInvLines(SalesShipmentLine);


        // [THEN] Description line for 1st whse shipment exists.
        Description := StrSubstNo(ShipmentNoTxt, PostedWhseShipmentLine."No.", PostedWhseShipmentLine."Posting Date"); // COD Sales Shipment Line Functions InsertDescriptionLineWithShipmentNo()
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange(Type, SalesLine.Type::" ");
        SalesLine.SetRange(Description, Description);
        Assert.RecordIsNotEmpty(SalesLine);

        // [THEN] Description line for 2nd whse shipment exists.
        Description := StrSubstNo(ShipmentNoTxt, PostedWhseShipmentLine2."No.", PostedWhseShipmentLine2."Posting Date"); // COD Sales Shipment Line Functions InsertDescriptionLineWithShipmentNo()
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange(Type, SalesLine.Type::" ");
        SalesLine.SetRange(Description, Description);
        Assert.RecordIsNotEmpty(SalesLine);

        // teardown
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
    end;

    [Test]
    procedure CheckRealGrossSPOnILEForPostedSalesOrder()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        exit;
        // beterna SKe 23.03.2021
        // [FEATURE] [Sales]
        // [SCENARIO] Check "Realized Gross Sales Price (L." on ILE posted by a sales order. FN Ticket #1544 #13337.

        Initialize();

        // [GIVEN] Create sales order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Ship sales order (post and invoice).
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindSet();
        repeat

            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
            SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
            SalesShipmentLine.FindFirst();

            // [THEN] Verify "Realized Gross Sales Price (L." on ILE.
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
            ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
            ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::"Sales Shipment");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.FindFirst();
            Assert.AreEqual(SalesLine."BET FN Real Gs Sales Pr LCY", ItemLedgerEntry."BET FN Real Gs Sales Pr LCY", 'Realized Gross Sales Price differs');
        until SalesLine.Next() = 0;

        // [THEN] Verify "Suggested Retail Price" on Sales Line
    end;

    [Test]
    procedure CheckRealGrossSPOnILEForPostedSalesInvoice()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        PostedSalesInvoiceCode: Code[20];
    begin
        exit;
        // beterna SKe 23.03.2021
        // [FEATURE] [Sales]
        // [SCENARIO] Check "Realized Gross Sales Price (L." on ILE posted by a sales invoice. FN Ticket #1544 #13337.

        Initialize();

        // [GIVEN] Create sales invoice
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        BETFNLibrarySales.CreateSalesInvoice(SalesHeader, Location.Code, '');

        // [WHEN] Post sales credit memo
        PostedSalesInvoiceCode := LibrarySales.PostSalesDocument(SalesHeader, true, true); // Ship, Invoice

        // [THEN] Verify "Realized Gross Sales Price (L." on ILE.
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", PostedSalesInvoiceCode);
        SalesInvoiceLine.FindSet();
        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("No.", SalesInvoiceLine."No.");
            SalesShipmentLine.SetRange("Variant Code", SalesInvoiceLine."Variant Code");
            SalesShipmentLine.SetRange(Quantity, SalesInvoiceLine.Quantity);
            SalesShipmentLine.SetRange("Unit Price", SalesInvoiceLine."Unit Price");
            SalesShipmentLine.FindFirst();

            // [THEN] Verify "Realized Gross Sales Price (L." on ILE.
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
            ItemLedgerEntry.SetRange("Document Line No.", SalesShipmentLine."Line No.");
            ItemLedgerEntry.SetRange("Document Type", ItemLedgerEntry."Document Type"::"Sales Shipment");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Sale);
            ItemLedgerEntry.FindFirst();
            Assert.AreEqual(SalesInvoiceLine."BET FN Real Gs Sales Pr LCY", ItemLedgerEntry."BET FN Real Gs Sales Pr LCY", 'Realized Gross Sales Price differs');
        until SalesInvoiceLine.Next() = 0;
    end;

    [Test]
    procedure SalesReturnOrderCreationAndCheckUnitCostV15()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Item: Record Item;
    begin
        // beterna SKe 07.07.2021
        // [FEATURE] [Return]
        // [SCENARIO] Check GetAverageUnitCostReturnOrders() --> avg unit cost is zero. 
        // [SCENARIO] Return Item with no existing avg unit cost and check that purchase price is used.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');


        // [THEN] Check that purchase price is used.
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();

        // PriceListLine.Reset();
        // PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        // PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        // PriceListLine.SetRange("Asset No.", SalesLine."No.");
        // PriceListLine.FindFirst();,

        Item.Get(SalesLine."No.");

        Assert.AreNearlyEqual(SalesLine."Unit Cost (LCY)", Item."Unit Cost" * SalesLine."Qty. per Unit of Measure", 0.01, 'wrong unit cost');
    end;

    [Test]
    procedure SalesReturnOrderCreationAndCheckUnitCostV16()
    var
        Item: Record Item;
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        // beterna SKe 07.07.2021
        // [FEATURE] [Return]
        // [SCENARIO] Check GetAverageUnitCostReturnOrders() --> avg unit cost is zero. 
        // [SCENARIO] Return Item with no existing avg unit cost and check that purchase price is used.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [WHEN] Create sales return order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [THEN] Check that purchase price is used.
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();

        // PriceListLine.Reset();
        // PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        // PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        // PriceListLine.SetRange("Asset No.", SalesLine."No.");
        // PriceListLine.FindFirst();,

        Item.Get(SalesLine."No.");
        Assert.AreNearlyEqual(SalesLine."Unit Cost (LCY)", Item."Unit Cost" * SalesLine."Qty. per Unit of Measure", 0.01, 'wrong unit cost');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure GrossSalesPriceLCYWithDifferentUnitOfMeasures()
    var
        BETFNOrderType: Record "BET FN Order Type";
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ValueEntry: Record "Value Entry";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        PostedSaleInvoiceNo: Code[20];
        NullGuid: Guid;
        NextLineNo: Integer;
        OrderTypeCodeRandom: Code[10];
    begin
        exit;
        // SKe 12.02.2024
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Post two sales with different unit of measures. Check if Gross Sales Price LCY has been posted correctly to value entries.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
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
                                        false);
        PriceListHeader."Price Includes VAT" := true;
        PriceListHeader.Modify();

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

        // [GIVEN] Create a new customer for given customer price group
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer.Validate("Customer Price Group", CustomerPriceGroup.Code);
        Customer.validate("Customer Posting Group", 'INLAND');
        // Customer."Prices Including VAT" := true;
        Customer.Modify();

        // [GIVEN] Create sales order for given item and location. One sales line for each unit of measure (base and qty = 3)
        OrderTypeCodeRandom := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type");
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, OrderTypeCodeRandom, '', false, false);
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, Customer."No.");
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Sales Line with base unit of measure.
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.Validate("Variant Code", '1');
        SalesLine.Modify();
        SalesLine.TestField("Unit of Measure Code", Item."Base Unit of Measure");
        SalesLine.TestField("Unit Price", 49.95);
        SalesLine.TestField("BET FN Gross Sales Price LCY", 49.95);

        // [GIVEN] Create Sales Line with additional unit of measure qty = 3.
        Clear(SalesLine);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.Validate("Variant Code", '1');
        SalesLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        SalesLine.Modify();
        SalesLine.TestField("Unit Price", 129.95);
        SalesLine.TestField("BET FN Gross Sales Price LCY", 129.95);

        // [WHEN] Ship & invoice
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] 
        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedSaleInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 10000); // first sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(49.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        ValueEntry.Reset();
        ValueEntry.SetRange("Document No.", PostedSaleInvoiceNo);
        ValueEntry.SetRange("Document Line No.", 20000); // second sales order line
        ValueEntry.FindFirst();
        Assert.AreEqual(129.95, ValueEntry."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    [HandlerFunctions('ConfirmHandler')]
    procedure CheckGrossSalesPriceLCYUpdateInSalesOrder()
    var
        BETFNOrderType: Record "BET FN Order Type";
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemUnitOfMeasureQty3: Record "Item Unit of Measure";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNHelpersPriceCalc: Codeunit "BET FN Helpers - Price Calc";
        OrderTypeCodeRandom: Code[10];
        NullGuid: Guid;
        NextLineNo: Integer;
    begin
        exit;
        // SKe 12.02.2024
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Create a sales order. Update the unit of measure code. Check if "BET FN Gross Sales Price LCY" has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

        // [GIVEN] Create sales prices within the customer price group for base unit of measure and the additional UoM with quantity = 3
        BETFNHelpersPriceCalc.CreatePriceListHeader(PriceListHeader,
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
                                        false);
        PriceListHeader."Price Includes VAT" := true;
        PriceListHeader.Modify();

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

        // [GIVEN] Create a new customer for given customer price group
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        Customer.Validate("Customer Price Group", CustomerPriceGroup.Code);
        Customer.validate("Customer Posting Group", 'INLAND');
        // Customer."Prices Including VAT" := true;
        Customer.Modify();

        // [GIVEN] Create sales order for given item and location. One sales line for each unit of measure (base and qty = 3)
        OrderTypeCodeRandom := LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type");
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, OrderTypeCodeRandom, '', false, false);
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, Customer."No.");
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Sales Line with base unit of measure.
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.Validate("Variant Code", '1');
        SalesLine.Modify();
        SalesLine.TestField("Unit of Measure Code", Item."Base Unit of Measure");
        SalesLine.TestField("Unit Price", 49.95);
        SalesLine.TestField("BET FN Gross Sales Price LCY", 49.95);

        // [WHEN] Update unit of measure
        SalesLine.Validate("Unit of Measure Code", ItemUnitOfMeasureQty3.Code);
        SalesLine.Modify();

        // [THEN] Check if "BET FN Gross Sales Price LCY" has been updated
        Assert.AreEqual(129.95, SalesLine."BET FN Gross Sales Price LCY", 'Gross Sales Price LCY not equal');

        // teardown
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"Business Central (Version 16.0)");
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
    end;

    [Test]
    procedure CheckOverwriteExtDocNo()
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        BinContent: Record "Bin Content";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        exit;
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check if external doc. no was overwritten on sales orders

        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Fashion Setup Overwrite External Document No.
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" := true;
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        BETFNLibrarySales.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        WarehouseShipmentHeader."External Document No." := '56789';
        WarehouseShipmentHeader.Modify();
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // Post Shipment
        PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] External Document No. on Sales Orders has been overwritten
        SalesHeader.Get(SalesHeader."Document Type"::Order, SalesHeader."No.");
        SalesHeader.TestField("External Document No.", WarehouseShipmentHeader."External Document No.");
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader2."No.");
        SalesHeader2.TestField("External Document No.", WarehouseShipmentHeader."External Document No.");

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure CheckDontOverwriteExtDocNo()
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        BinContent: Record "Bin Content";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        exit;
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check if external doc. no was not overwritten on sales orders

        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Fashion Setup don't Overwrite External Document No.
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" := false;
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        BETFNLibrarySales.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        WarehouseShipmentHeader."External Document No." := '56789';
        WarehouseShipmentHeader.Modify();
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // Post Shipment
        PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] External Document No. on Sales Order has not been overwritten
        SalesHeader.Get(SalesHeader."Document Type"::Order, SalesHeader."No.");
        SalesHeader.TestField("External Document No.", '12345');
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader2."No.");
        SalesHeader2.TestField("External Document No.", '54321');

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;


    [Test]
    procedure SalesOrderArchiveCheckQuanitites_PostSalesOrderDirectly()
    var
        SalesLineArchive: Record "Sales Line Archive";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        exit;
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items, post it and check quantities in sales order archive

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Activate "Archive Orders" in Sales & Receivables Setup
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Sales Order
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Post Sales Order
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Verify that archived sales order has correct quantities
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLineArchive.Reset();
            SalesLineArchive.SetRange("Document Type", SalesHeader."Document Type");
            SalesLineArchive.SetRange("Document No.", SalesHeader."No.");
            SalesLineArchive.SetRange("Line No.", SalesLine."Line No.");
            SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
            SalesLineArchive.SetRange("Version No.", 1);
            SalesLineArchive.FindFirst();
            SalesLineArchive.TestField("Qty. to Ship", SalesLine."Quantity Shipped");
            SalesLineArchive.TestField("Qty. to Invoice", SalesLine."Quantity Invoiced");
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure SalesOrderArchiveCheckQuanitites_PostWhseShipment()
    var
        SalesLineArchive: Record "Sales Line Archive";
        SalesInvoice: Record "Sales Header";
        SalesInvoiceLine: Record "Sales Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        exit;
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items, create whse shipment and post it, create invoice and post it and check quantities in sales order archive

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Activate "Archive Orders" in Sales & Receivables Setup
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);

        // [GIVEN] Create Sales Order
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Post Sales Order (Whse Shipment + Invoice)
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Post warehouse document as ship and create invoice
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // Get invoice line
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        PostedWhseShipmentLine.FindFirst();
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentLine."No.");
        SalesInvoiceLine.SetRange("BET FN Posted Whse Shpt Ln No", PostedWhseShipmentLine."Line No.");
        SalesInvoiceLine.FindFirst();

        // Post invoice
        SalesInvoice.Get(SalesInvoiceLine."Document Type", SalesInvoiceLine."Document No.");
        LibrarySales.PostSalesDocument(SalesInvoice, true, true);

        // [THEN] Verify that archived sales order has correct quantities
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLineArchive.Reset();
            SalesLineArchive.SetRange("Document Type", SalesHeader."Document Type");
            SalesLineArchive.SetRange("Document No.", SalesHeader."No.");
            SalesLineArchive.SetRange("Line No.", SalesLine."Line No.");
            SalesLineArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
            SalesLineArchive.SetRange("Version No.", 1);
            SalesLineArchive.FindFirst();
            SalesLineArchive.TestField("Qty. to Ship", SalesLine."Quantity Shipped");
            SalesLineArchive.TestField("Qty. to Invoice", SalesLine."Quantity Invoiced");
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CheckNotCompleteInInvoiceFlagIsTrueForRessourceInSalesShipment()
    var
        Location: Record Location;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        LibraryResource: Codeunit "Library - Resource";
        PostedSalesShipmentNo: Code[20];
    begin
        exit;
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order with resource lines, ship it and check not complete in invoice flag is true

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Order Type
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type"), '', false, false);

        // [GIVEN] Create Sales Order Header
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, '');
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Sales Line for Resource
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);

        // [WHEN] Post Sales Order (just ship)
        PostedSalesShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Check Not Complete in Invoice flag is true
        SalesShipmentHeader.Get(PostedSalesShipmentNo);
        SalesShipmentHeader.CalcFields("BET FN Not Complete In Invoice");

        SalesShipmentHeader.TestField("BET FN Not Complete In Invoice", true);
    end;

    [Test]
    procedure CheckNotCompleteInInvoiceFlagIsFalseForRessourceInSalesShipment()
    var
        Location: Record Location;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        LibraryResource: Codeunit "Library - Resource";
    begin
        exit;
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order with resource lines, post (ship and invocie) it and check not complete in invoice flag is false

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Order Type
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type"), '', false, false);

        // [GIVEN] Create Sales Order Header
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, '');
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Sales Line for Resource
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);

        // [WHEN] Post Sales Order (ship and invoice)
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Check Not Complete in Invoice flag is false
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindFirst();
        SalesShipmentHeader.CalcFields("BET FN Not Complete In Invoice");

        SalesShipmentHeader.TestField("BET FN Not Complete In Invoice", false);
    end;

    [Test]
    procedure CheckReturnedNotCreditedFlagIsTrueForRessourceInReturnReceipt()
    var
        Location: Record Location;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ReturnReceiptHeader: Record "Return Receipt Header";
        LibraryResource: Codeunit "Library - Resource";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Create Return Order with resource lines, receive it and check returned not credited flag is true

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Order Type
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type"), '', false, false);

        // [GIVEN] Create Return Order Header
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", '');
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Return Order Line for Resource
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);

        // [WHEN] Post Return Order (just receive)
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Check Not Complete in Invoice flag is true
        ReturnReceiptHeader.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptHeader.FindFirst();
        ReturnReceiptHeader.TestField("BET FN Returned Not Credited", true);
    end;

    [Test]
    procedure CheckReturnedNotCreditedFlagIsFalseForRessourceInReturnReceipt()
    var
        Location: Record Location;
        BETFNOrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ReturnReceiptHeader: Record "Return Receipt Header";
        LibraryResource: Codeunit "Library - Resource";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Create Return Order with resource lines, post (receive and invoice) it and check returned not credited flag is false

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Order Type
        BETFNLibraryInventory.CreateOrderType(BETFNOrderType, BETFNOrderType.Type::Sale, LibraryUtility.GenerateRandomCode(BETFNOrderType.FieldNo("Code"), Database::"BET FN Order Type"), '', false, false);

        // [GIVEN] Create Return Order Header
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", '');
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();

        // [GIVEN] Create Return Order Line for Resource
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);

        // [WHEN] Post Return Order (receive and invoice)
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Check Returned Not Credited flag is false
        ReturnReceiptHeader.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptHeader.FindFirst();
        ReturnReceiptHeader.TestField("BET FN Returned Not Credited", false);
    end;

    #region helpers

    local procedure ReleaseWarehouseDocument(DocumentNo: Code[20]): Code[20]
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // beterna SKe 20.06.2019
        // WA freigeben
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung        
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        if WarehouseShipmentHeader."Shipping Agent Code" = '' then begin
            LibraryInventory.CreateShippingAgent(ShippingAgent);
            WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
            WarehouseShipmentHeader.Modify();
        end;

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        exit(WarehouseShipmentHeader."No.");
    end;

    procedure PostWarehouseShipment(DocumentNo: Code[20]; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Get(DocumentNo);
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();
        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();
        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);  // FN Buchungsfunktion
    end;

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        GLEntry.SetRange("Document No.", DocumentNo);
        GLEntry.SetRange("Document Type", GLEntry."Document Type"::Invoice);
        GLEntry.SetFilter(Amount, '>0');
        GLEntry.CalcSums(Amount);
        TotalGLAmount += GLEntry.Amount;
        Assert.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, GLEntry.FieldCaption(Amount), Amount, GLEntry.TableCaption()));
    end;

    local procedure VerifyCustomerLedgerEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        CustLedgerEntry.SetRange("Document No.", DocumentNo);
        CustLedgerEntry.FindFirst();
        CustLedgerEntry.CalcFields("Amount (LCY)");
        Assert.AreNearlyEqual(
          Amount, CustLedgerEntry."Amount (LCY)", GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, CustLedgerEntry.FieldCaption("Amount (LCY)"), Amount, CustLedgerEntry.TableCaption()));
    end;

    local procedure VerifyVATEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATEntry: Record "VAT Entry";
        TotalVATAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        VATEntry.SetRange("Document No.", DocumentNo);
        VATEntry.CalcSums(Base, Amount);
        TotalVATAmount += Abs(VATEntry.Base + VATEntry.Amount);
        Assert.AreNearlyEqual(
          Amount, TotalVATAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, VATEntry.FieldCaption(Amount), Amount, VATEntry.TableCaption()));
    end;

    local procedure VerifyValueEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        ValueEntry: Record "Value Entry";
        SalesAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        ValueEntry.SetRange("Document No.", DocumentNo);
        ValueEntry.CalcSums("Sales Amount (Actual)");
        SalesAmount += ValueEntry."Sales Amount (Actual)";
        Assert.AreNearlyEqual(
          Amount, SalesAmount, GeneralLedgerSetup."Amount Rounding Precision",
          StrSubstNo(AmountErr, ValueEntry.FieldCaption("Sales Amount (Actual)"), Amount, ValueEntry.TableCaption()));
    end;

    #endregion helpers

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
        ;
    end;

    /// <summary>
    /// Returns true for confirm
    /// </summary>
    [ConfirmHandler]
    procedure ConfirmHandlerTrue(Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [ModalPageHandler]
    procedure SalesListPageHandler(var SalesList: TestPage "Sales List")
    begin
        SalesList.OK().Invoke();
    end;

    #endregion handlers

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);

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
}

