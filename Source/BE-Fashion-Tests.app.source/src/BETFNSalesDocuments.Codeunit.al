// [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Archive] [transfer-customer] [edi] [FN WHS] [commission] [Substitute] [adv-text]
codeunit 92003 "BET FN Sales Documents"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        Assert: Codeunit Assert;
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [WHEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [THEN] Verify Sales Order created.
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();
        SalesLine.TESTFIELD("BET FN Size Run");
        SalesLine.TESTFIELD("BET FN Size");
        SalesLine.TESTFIELD("BET FN Colour");
        SalesLine.TESTFIELD("BET FN Division");
        SalesLine.TESTFIELD("BET FN Main Waregroup");
        SalesLine.TESTFIELD("Item Category Code");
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

        // [GIVEN] Ativate "Archive Orders in Sales & Receivables Setup.
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := TRUE;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Delete Sales Order.
        SalesHeader.DELETE(TRUE);

        // [THEN] Verify that archived sales order is "Deleted manually".
        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesHeaderArchive.SetRange("Version No.", 1);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TESTFIELD("BET FN Deleted manually", TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Release sales order.
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] Sales order status must be released
        SalesHeader.TESTFIELD(Status, SalesHeader.Status::Released);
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
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count;

        // [WHEN] Ship sales order (post).
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, TRUE, FALSE);

        // [THEN] No. of Sales shipment lines must be equal with No. of sales lines.
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.COUNT, STRSUBSTNO(FieldErr, SalesLine.TABLECAPTION,
            SalesShipmentLine.TABLECAPTION));
    end;

    [Test]
    procedure SalesOrderAsInvoice_FN()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship & invoice sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, TRUE, TRUE);

        // [THEN] Verify posted GL Entries, VAT Entries, Value Entries and Customer Ledger Entries.
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);
        SalesInvoiceHeader.CALCFIELDS(Amount, "Amount Including VAT");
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Post a sales order with warehouse location (using warehouse shipment) and check posted sales shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Release sales order, create & post warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), FALSE);

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, FALSE);

        // [THEN] Verify posted quantity in shipment document. Compare posted whse shipment line and sales line.
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesShipmentLine.FindFirst();
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLine.FindSet();
        REPEAT
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            Assert.AreEqual(SalesLine."Quantity Shipped", PostedWhseShipmentLine.Quantity, STRSUBSTNO(FieldErr, SalesLine.TABLECAPTION,
                SalesShipmentLine.TABLECAPTION));
        UNTIL SalesLine.Next() = 0;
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
        PostedSaleInvoiceNo: Code[20];
        PostedSaleShipmentNo: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Test if post a sales order with warehouse location and generate posted sales shipment entry.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] Create sales order and post warehouse shipment with sales invoice creation.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), FALSE);

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, TRUE);

        // [THEN] Verify "Quantity Posted" in shipment document.
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesShipmentLine.FindFirst();
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLine.FindSet();
        REPEAT
            // [THEN] Compare posted whse shipment line and sales line.
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            PostedWhseShipmentLine.FindFirst();
            Assert.AreEqual(SalesLine."Quantity Shipped", PostedWhseShipmentLine.Quantity, STRSUBSTNO(FieldErr, SalesLine.TABLECAPTION,
                SalesShipmentLine.TABLECAPTION));
            // [THEN] Check sales invoice line exists.
            SalesLine2.Reset();
            SalesLine2.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentLine."No."); // ToDo wird nicht gefüllt in FN
            SalesLine2.SetRange("BET FN Posted Whse Shpt Ln No", PostedWhseShipmentLine."Line No.");
            SalesLine2.FindFirst();
            // [THEN] Compare "qty. in invoice" and shipped qty.
            Assert.AreEqual(SalesLine2.Quantity, PostedWhseShipmentLine.Quantity, STRSUBSTNO(FieldErr, SalesLine2.TABLECAPTION,
                PostedWhseShipmentLine.TABLECAPTION));
        UNTIL SalesLine.Next() = 0;

        // [WHEN] Post sales invoice
        SalesHeader.Get(SalesLine2."Document Type", SalesLine2."Document No.");
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, TRUE, TRUE);

        // [THEN] Verify: GL Entry, VAT Entry, Value Entry and Customer Ledger Entry.
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);
        SalesInvoiceHeader.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo, SalesInvoiceHeader."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo, SalesInvoiceHeader.Amount);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [WHEN] Release Sales Return Order.
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] Sales Return Order Status must be released.
        SalesHeader.TESTFIELD(Status, SalesHeader.Status::Released);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader, TRUE, TRUE); // Ship, Invoice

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
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, TRUE, ''); // Use Bins
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count;

        WhseEntryCountBeforePosting := WarehouseEntry.Count;
        ILECountBeforePosting := ItemLedgerEntry.Count;

        // [WHEN] Verkaufsauftrag liefern
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, TRUE, FALSE);

        // [THEN] Anzahl Verkaufsauftragszeilen muss gleich der Verkaufslieferzeilen sein
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.COUNT, STRSUBSTNO(FieldErr, SalesLine.TABLECAPTION,
            SalesShipmentLine.TABLECAPTION));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        REPEAT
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
        UNTIL SalesShipmentLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount, ItemLedgerEntry.COUNT, 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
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
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, TRUE, ''); // Use Bins
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count;

        WhseEntryCountBeforePosting := WarehouseEntry.Count;
        ILECountBeforePosting := ItemLedgerEntry.Count;

        // [WHEN] Post Sales Order with Warehouse Shipment.
        PostedSaleShipmentNo := NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), FALSE);

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Post Warehouse Document as Ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, FALSE);

        // [THEN] Verify Sales Shipment Line Count with Sales Line Count.
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(SalesLineCount, SalesShipmentLine.COUNT, STRSUBSTNO(FieldErr, SalesLine.TABLECAPTION,
            SalesShipmentLine.TABLECAPTION));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.FindSet();
        REPEAT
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
        UNTIL SalesShipmentLine.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount, ItemLedgerEntry.COUNT, 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        BETFNWarehouseJnlLnBuf: Codeunit "BET FN Warehouse Jnl Ln Buf";
        ILECountBeforePosting: Integer;
        SalesLineCount: Integer;
        SalesLineCount2: Integer;
        SalesLineCount3: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] 3 Verkaufsaufträge in einem Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] 3 Verkaufsaufträge anlegen
        LibraryWarehouse.CreateLocationWMS(Location, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory
        // 1st Sales Order
        SalesHeader3.SetHideValidationDialog(TRUE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, TRUE, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count;

        // 2nd Sales Order
        SalesHeader3.SetHideValidationDialog(TRUE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, TRUE, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type"::Order);
        SalesLineCount2 := SalesLine.Count;

        // 3rd Sales Order
        CLEAR(BETFNLibrarySales);
        SalesHeader3.SetHideValidationDialog(TRUE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader3, Location.Code, TRUE, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader3);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader3."No.");
        SalesLine.SetRange("Document Type", SalesHeader3."Document Type"::Order);
        SalesLineCount3 := SalesLine.Count;

        WhseEntryCountBeforePosting := WarehouseEntry.Count;
        ILECountBeforePosting := ItemLedgerEntry.Count;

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
        REPEAT
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        UNTIL WarehouseShipmentLine.Next() = 0;

        // Post Warehouse Shipment.
        PostWarehouseShipment(WarehouseShipmentHeader."No.", FALSE);

        // [THEN] Global Buffer is empty after posting
        BETFNWarehouseJnlLnBuf.GetWhseJnlLinesFromBuffer_FN(WarehouseJournalLine);
        Assert.Compare(WarehouseJournalLine.COUNT, 0);

        // [THEN] Find 3 Sales Shipments
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SETFILTER("Order No.", SalesHeader."No." + '|' + SalesHeader2."No." + '|' + SalesHeader3."No.");
        SalesShipmentHeader.FindSet();
        Assert.Compare(SalesShipmentHeader.COUNT, 3);
        REPEAT
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
            SalesShipmentLine.FindSet();
            REPEAT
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
            UNTIL SalesShipmentLine.Next() = 0;
        UNTIL SalesShipmentHeader.Next() = 0;

        // [THEN] die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + SalesLineCount + SalesLineCount2 + SalesLineCount3, ItemLedgerEntry.COUNT, 'Abweichung in Posten');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount + SalesLineCount2 + SalesLineCount3, WarehouseEntry.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        LibrarySales.SetStockoutWarning(FALSE);
        BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment();

        // [WHEN] Create sales order and create/release warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        WhseShipNo := ReleaseWarehouseDocument(SalesHeader."No.");

        // [THEN] warehouse shipment header is released
        WarehouseShipmentHeader.Get(WhseShipNo);
        WarehouseShipmentHeader.testfield(Status, WarehouseShipmentHeader.Status::Released);

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WhseShipNo);
        WarehouseShipmentLine.FindSet();
        REPEAT
            // [THEN] warehouse shipment lines are released
            WarehouseShipmentLine.TESTFIELD("BET FN Header Status", WarehouseShipmentHeader.Status);
        UNTIL WarehouseShipmentHeader.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
    end;

    [Test]
    procedure SalesOrderWhseShipmentForBlockedCustomer()
    var
        Customer: Record Customer;
        BETFNCustomerBlockReason: Record "BET FN Customer Block Reason";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeriesManagement: Codeunit NoSeriesManagement;
        ExpErrorMsgENLbl: Label 'Customer';
        ExpErrorMsgDELbl: Label 'Debitor';
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen für Debitor der für Lieferung gesperrt ist. Das darf nicht möglich sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag Debitor mit Sperrgrund für erstellen.
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        BETFNLibrarySales.CreateCustomerBlockReason(BETFNCustomerBlockReason, FALSE, FALSE, TRUE, 0);
        Customer."BET FN Customer Block Rsn Code" := BETFNCustomerBlockReason.Code;
        Customer.Modify();

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, Customer."No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), FALSE);

        // [WHEN] WA freigeben/buchen
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ASSERTERROR BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, FALSE);

        // [THEN] Fehlermeldung verhindert Freigabe
        if System.GlobalLanguage() = 1031 then begin // support de-de error message
            IF COPYSTR(GETLASTERRORTEXT, 1, 5) <> COPYSTR(ExpErrorMsgDELbl, 1, 5) THEN
                ERROR('Unexpected error: %1', GETLASTERRORTEXT);
        end else
            IF COPYSTR(GETLASTERRORTEXT, 1, 5) <> COPYSTR(ExpErrorMsgENLbl, 1, 5) THEN
                ERROR('Unexpected error: %1', GETLASTERRORTEXT);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CreateOUTORDRSPOnWarehouseRelease()
    var
        Customer: Record Customer;
        BETFNEDIExportHandler: Record "BET FN EDI Export Handler";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeriesManagement: Codeunit NoSeriesManagement;
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales] [edi]
        // [SCENARIO] Prüfen, ob OUT ORDRSP für WA erstellt wird bei WA-Freigabe

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag & Warenausgang für Debitor mit EDI Partner und aktiver OUT ORDRSP Erstellung anlegen
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();
        BETFNEDIPartner."Create OUT ORDRSP" := TRUE;
        BETFNEDIPartner.Modify();

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, Customer."No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), FALSE);

        // [WHEN] WA Freigabe
        ReleaseWarehouseDocument(SalesHeader."No.");

        // [THEN] Es wurde ein EDI Export Posten erstellt
        BETFNEDIExportHandler.Reset();
        BETFNEDIExportHandler.SetRange("Source Type", DATABASE::"Sales Header");
        BETFNEDIExportHandler.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNEDIExportHandler.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportHandler);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CheckSalesPrice()
    var
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesPrice: Record "Sales Price";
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

        SalesPrice.Reset();
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
        SalesPrice.SetRange("Item No.", Item."No.");
        SalesPrice.SetRange("Price Includes VAT", TRUE);
        SalesPrice.FindFirst();

        Customer.Get(CustomerNo);
        Customer.Validate("Customer Price Group", SalesPrice."Sales Code");
        Customer.Modify();

        // [GIVEN] Create Sales Order Header.
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, CustomerNo);

        // [WHEN] Create Sales Line for Item Variant.
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);

        // [THEN] Verify Suggested Retail Price. on Sales Line.
        SalesLine.TESTFIELD("Unit Price");
        SalesLine.TESTFIELD("BET FN Suggested Retail Price");

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CheckSalesPricePerShipmentDateV15()
    var
        Customer: Record Customer;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        SalesPrice: Record "Sales Price";
        SalesPrice2: Record "Sales Price";
        CustomerNo: Code[20];
    begin
        // beterna SKe 06.08.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums

        // [GIVEN] Setup FN demonstration data..
        Initialize();
        BETFNHelpersSetup.EnableSalesPricePerShipmentDate();

        // [GIVEN] Create item with 2 sales prices for same customer price group. 1st starts today and end today+6d, 2nd starts in today+7d.
        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
        SalesPrice.Reset();
        SalesPrice.SetRange("Item No.", Item."No.");
        SalesPrice.SetRange("Price Includes VAT", TRUE);
        SalesPrice.FindFirst();
        SalesPrice."Ending Date" := CALCDATE('<+6d>', WorkDate());
        SalesPrice.Modify();
        BETFNLibraryInventory.CreateSalesPrice(SalesPrice2, Item."No.", SalesPrice."Sales Type"::"Customer Price Group", SalesPrice."Sales Code", CALCDATE('<+7d>', WorkDate()), '', '', '', 0, LibraryRandom.RandDecInRange(101, 120, 2));

        // [GIVEN] Create Customer with same customer price group as sales prices
        CustomerNo := BETFNLibrarySales.CreateCustomerNo();

        Customer.Get(CustomerNo);
        Customer.Validate("Customer Price Group", SalesPrice."Sales Code");
        Customer.Validate("Prices Including VAT", TRUE);
        Customer.Modify();

        // [WHEN] Create sales order with 2 sales lines. 1st line shipment date today, 2nd shipment date today
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, CustomerNo);

        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.Validate("Shipment Date", SalesPrice."Starting Date"); // Workdate
        SalesLine.Modify();

        LibrarySales.CreateSalesLine(SalesLine2, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine2.Validate("Shipment Date", SalesPrice2."Starting Date"); // +7
        SalesLine2.Modify();

        // [THEN] 1st sales line must have sales line with sales price starting today
        SalesLine.TESTFIELD("Unit Price", SalesPrice."Unit Price");

        // [THEN] 2nd sales line must have sales line with sales price starting today+7d
        SalesLine2.TESTFIELD("Unit Price", SalesPrice2."Unit Price");

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
        BETFNHelpersSetup.DisableSalesPricePerShipmentDate();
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
        BinContent.MODIFY(TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [THEN] commission lines created and calculated.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TESTFIELD("Agent No.", SalesLine."BET FN Agent No");
            BETFNDocumentCommissionLn.TestField("Commission Code", BETFNAgent."Commission Code");
            BETFNDocumentCommissionLn.TestField("Commission %", BETFNAgent."Commission %");
            BETFNDocumentCommissionLn.TestField("Original Commission Code", BETFNDocumentCommissionLn."Commission Code");
            BETFNDocumentCommissionLn.TestField("Original Commission %", BETFNDocumentCommissionLn."Commission %");
            BETFNDocumentCommissionLn.TestField("Main Agent", true);

            // check calculation (on release)
            BETFNDocumentCommissionLn.TESTFIELD(Amount, SalesLine.Amount);
            BETFNDocumentCommissionLn.TESTFIELD("Amount Including VAT", SalesLine."Amount Including VAT");
            BETFNDocumentCommissionLn.TESTFIELD("Discount %", SalesLine."Line Discount %");

        UNTIL SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        NoOfSalesLines := SalesLine.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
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
        LibrarySales.SetStockoutWarning(TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify();

        // [WHEN] Change agent on first sales line.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindFirst();
        CLEAR(BETFNAgent);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateAgent(BETFNAgent);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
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
        REPEAT
            Clear(BETFNCommission);
            BETFNLibrarySales.CreateCommission(BETFNCommission);
            SalesLine.validate("BET FN Commission Code", BETFNCommission.Code);
            SalesLine.Modify(true);
        UNTIL SalesLine.Next() = 0;

        // [THEN] commission line must be updated with new commission code.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN Agent No", SalesHeader."BET FN Agent No");

            // check existence (on sales line insert)
            BETFNDocumentCommissionLn.Reset();
            BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
            BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
            BETFNDocumentCommissionLn.SetRange("Document Line No.", SalesLine."Line No.");
            BETFNDocumentCommissionLn.FindFirst();
            BETFNDocumentCommissionLn.TESTFIELD("Agent No.", SalesLine."BET FN Agent No");
            BETFNDocumentCommissionLn.TestField("Commission Code", SalesLine."BET FN Commission Code");
            BETFNDocumentCommissionLn.TestField("Commission %", 0);
            BETFNDocumentCommissionLn.TestField("Manual Commission", true);
        UNTIL SalesLine.Next() = 0;

        BETFNDocumentCommissionLn.Reset();
        BETFNDocumentCommissionLn.SetRange("Document Type", SalesHeader."Document Type");
        BETFNDocumentCommissionLn.SetRange("Document No.", SalesHeader."No.");
        NoOfDocComLines := BETFNDocumentCommissionLn.Count;
        NoOfSalesLines := SalesLine.Count;
        Assert.AreEqual(NoOfSalesLines, NoOfDocComLines, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales.SetStockoutWarning(TRUE);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [WHEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, TRUE);

        // [THEN] Verify substitute order created.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", TRUE);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        REPEAT
            // find substitute order line.
            SalesLine2.Reset();
            SalesLine2.SetRange("Document Type", SalesHeader2."Document Type");
            SalesLine2.SetRange("BET FN From Return Order No", SalesLine."Document No.");
            SalesLine2.SetRange("BET FN From Return Order Ln No", SalesLine."Line No.");
            SalesLine2.FindFirst();
            SalesLine2.TESTFIELD(Type, SalesLine.Type);
            SalesLine2.TESTFIELD("No.", SalesLine."No.");
            SalesLine2.TESTFIELD("Variant Code", SalesLine."Variant Code");

            SalesLine.TESTFIELD("BET FN Substitute Order No", SalesLine2."Document No.");
            SalesLine.TESTFIELD("BET FN Substitute Order Ln No", SalesLine2."Line No.");
        UNTIL SalesLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, TRUE);

        // [WHEN] Delete substitute order.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", TRUE);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();
        SalesHeader2.DELETE(TRUE);

        // [THEN] Linked fields on source sales line must be cleared.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN Substitute Order No", '');
            SalesLine.TESTFIELD("BET FN Substitute Order Ln No", 0);
        UNTIL SalesLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.CreateSubstOrderFromReturnOrd(SalesHeader, SalesLine, TRUE);

        // [WHEN] Delete source sales order.
        SalesHeader.DELETE(TRUE);

        // [THEN] Linked fields on substitute order sales line must be cleared.
        SalesHeader2.Reset();
        SalesHeader2.SetRange("BET FN Substitute Order", TRUE);
        SalesHeader2.SetRange("BET FN From Return Order No", SalesHeader."No.");
        SalesHeader2.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN From Return Order No", '');
            SalesLine.TESTFIELD("BET FN From Return Order Ln No", 0);
        UNTIL SalesLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        Location.Validate("BET FN Location Price Group", 'RETAIL');
        Location.Modify();

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Find first created sales line
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindFirst();

        // [THEN] "BET FN Gross Sales Price LCY" must be calculated.
        SalesLine.TESTFIELD("BET FN Gross Sales Price LCY");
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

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

        SalesLine.TESTFIELD("BET FN Amount LCY", SalesLine.Amount);
        SalesLine.TESTFIELD("BET FN Invoice Disc Amt LCY", SalesLine."Inv. Discount Amount");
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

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
        SalesLine.MODIFY(TRUE);

        SalesLine.TESTFIELD("BET FN Amount LCY", 0);
        SalesLine.TESTFIELD("BET FN Invoice Disc Amt LCY", 0);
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [WHEN] Cancel sales order.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            AmountLCYBuffer := SalesLine."BET FN Amount LCY";
            SalesLine.Validate("BET FN Canceled", TRUE);
            // [THEN] canceled amount equals former line amount.
            SalesLine.TESTFIELD("BET FN Canceled Amount LCY", AmountLCYBuffer);
            SalesLine.Modify();
        UNTIL SalesLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [WHEN] Loop through sales lines.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            // [THEN] Adv text must be copied to sales line.
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", FORMAT(SalesLine."Line No."));
            Assert.RecordIsNotEmpty(BETFNAdvancedTextMgtHdr);
        UNTIL SalesLine.Next() = 0;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Adv texts must be copied to sales lines.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            BETFNAdvancedTextMgtHdr.Reset();
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
            BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", FORMAT(SalesLine."Line No."));
            BETFNAdvancedTextMgtHdr.FindFirst();
        UNTIL SalesLine.Next() = 0;

        // [WHEN] Delete sales line.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted.
        BETFNAdvancedTextMgtHdr.Reset();
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 1", '1');
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 2", SalesLine."Document No.");
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", FORMAT(SalesLine."Line No."));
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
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
        BETFNAdvancedTextMgtHdr.SetRange("Source Field 3", FORMAT(SalesLine."Line No."));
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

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
        SalesLine.MODIFY(TRUE);

        // [THEN] Weights mus be calculated on sales line.
        WITH SalesLine DO BEGIN
            TESTFIELD("Gross Weight", ItemVariant."BET FN Gross Weight" * "Qty. per Unit of Measure");
            TESTFIELD("Net Weight", ItemVariant."BET FN Net Weight" * "Qty. per Unit of Measure");
        END;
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [GIVEN] Outstanding amount equals amount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            Assert.AreNearlyEqual(SalesLine."BET FN Net Outstanding Amount",
              (SalesLine.Amount * SalesLine."Outstanding Quantity" / SalesLine.Quantity), 0.1, SalesLine.FIELDCAPTION("BET FN Net Outstanding Amount"));

            Assert.AreNearlyEqual(SalesLine."BET FN Net Outstanding Amt LCY",
              (SalesLine.Amount * SalesLine."Outstanding Quantity" / SalesLine.Quantity), 0.1, SalesLine.FIELDCAPTION("BET FN Net Outstanding Amt LCY"));
        UNTIL SalesLine.Next() = 0;

        // [WHEN] Set quantity to zero.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.Validate(Quantity, 0);
            SalesLine.MODIFY(TRUE);
        UNTIL SalesLine.Next() = 0;

        // [THEN] Outstanding amounts must be zero.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN Net Outstanding Amount", 0);
            SalesLine.TESTFIELD("BET FN Net Outstanding Amt LCY", 0);
        UNTIL SalesLine.Next() = 0;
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
        // beterna SKe 19.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales return order and get unit prices from last posted sales invoice instead of regular price finding

        // [GIVEN] Create sales order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');

        // [GIVEN] Add +10.00 to unit price for all order lines.
        AddToUnitPrice := 10;
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.Validate("Unit Price", SalesLine."Unit Price" + AddToUnitPrice);
            SalesLine.Modify();
        UNTIL SalesLine.Next() = 0;

        // [GIVEN] Post sales order as ship and invoice.
        LibrarySales.PostSalesDocument(SalesHeader, TRUE, TRUE);

        // [GIVEN] Sales invoice unit price is +10 higher than regular sales price of item
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesInvoiceLine.Reset();
            SalesInvoiceLine.SetRange("Order No.", SalesLine."Document No.");
            SalesInvoiceLine.SetRange("Order Line No.", SalesLine."Line No.");
            SalesInvoiceLine.FindFirst();
            SalesInvoiceLine.TESTFIELD("Unit Price", SalesLine."Unit Price");
        UNTIL SalesLine.Next() = 0;

        // [WHEN] Create fashion sales return order for sales order.
        BETFNLibrarySales.CreateSalesReturnOrderForSalesOrder_FN(SalesRetOrdHeader, SalesHeader);

        // [THEN] Sales return order line must use unit price from posted sales invoice instead of regular price.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesRetOrdHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesRetOrdHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("BET FN Price From Sales Inv No");
            SalesLine.TESTFIELD("BET FN Pr Frm Sales Inv Ln No");
            SalesInvoiceLine.Reset();
            SalesInvoiceLine.SetRange("Document No.", SalesLine."BET FN Price From Sales Inv No");
            SalesInvoiceLine.SetRange("Line No.", SalesLine."BET FN Pr Frm Sales Inv Ln No");
            SalesInvoiceLine.FindFirst();
            SalesLine.TESTFIELD("Unit Price", SalesInvoiceLine."Unit Price"); // should be regular price + 10.00
        UNTIL SalesLine.Next() = 0;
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
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount ist kept.

        // [GIVEN] Create sales return order.
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Add 10% whole discount.
        Discount := 10.0;
        SalesHeader.Validate("BET FN Whole Discount Pctg", Discount);
        SalesHeader.MODIFY(TRUE);

        // [GIVEN] Sales lines have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("Line Discount %", Discount);
        UNTIL SalesLine.Next() = 0;

        // [WHEN] Call UpdateUnitPrice() to trigger "Line Discount %"-modification.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.UpdateUnitPrice(0);
            SalesLine.MODIFY(TRUE);
        UNTIL SalesLine.Next() = 0;

        // [THEN] Sales lines still have 10% line discount.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        REPEAT
            SalesLine.TESTFIELD("Line Discount %", Discount);
        UNTIL SalesLine.Next() = 0;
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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Warehouse shipment must be deleted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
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
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is NOT deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Shipment"
        BETFNHelpersSetup.DisableCompleteWhseShipment();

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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Warehouse shipment must NOT be deleted
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment lines must be filled
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Check warehouse entries
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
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
            WarehouseEntry.TestField("BET FN Vendor Item No", Item."Vendor Item No.");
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
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Check Warehouse Entries
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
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
            WarehouseEntry.TestField("BET FN Vendor Item No", Item."Vendor Item No.");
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
        NoSeriesManagement: Codeunit NoSeriesManagement;
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        CustomerCode: Code[20];
        PostedSaleShipmentNo: Code[20];
        PostedSaleShipmentNo2: Code[20];
        ShipmentNoTxt: Label 'Shipment No. %1 (%2):', Comment = '%1 %2';
        Description: Text;
    begin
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
        PostedSaleShipmentNo := NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), false);
        // Post first warehouse shipment
        BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment(); // init with zero
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 10000); //ship only first line
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // get first posted warehouse shipment no.
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Type", DATABASE::"Sales Line");
        PostedWhseShipmentLine.SetRange("Source Line No.", 10000);
        PostedWhseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        PostedWhseShipmentLine.FindLast();

        // [GIVEN] Create 2nd sales order, create & post warehouse shipment.
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        PostedSaleShipmentNo2 := NoSeriesManagement.GetNextNo(SalesHeader."Shipping No. Series", WorkDate(), false);

        // Post warehouse document as ship.
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0); //ship all other lines
        BETFNLibrarySales.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // get 2nd posted warehouse shipment no.
        PostedWhseShipmentLine2.Reset();
        PostedWhseShipmentLine2.SetRange("Source Type", DATABASE::"Sales Line");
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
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
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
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

        EXIT(WarehouseShipmentHeader."No.");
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
        BETFNWarehousePostShpt.RUN(WarehouseShipmentLine);  // FN Buchungsfunktion
    end;

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        GLEntry.SetRange("Document No.", DocumentNo);
        GLEntry.SETFILTER(Amount, '>0');
        GLEntry.CALCSUMS(Amount);
        TotalGLAmount += GLEntry.Amount;
        Assert.AreNearlyEqual(
          Amount, TotalGLAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, GLEntry.FIELDCAPTION(Amount), Amount, GLEntry.TABLECAPTION));
    end;

    local procedure VerifyCustomerLedgerEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        CustLedgerEntry.SetRange("Document No.", DocumentNo);
        CustLedgerEntry.FindFirst();
        CustLedgerEntry.CALCFIELDS("Amount (LCY)");
        Assert.AreNearlyEqual(
          Amount, CustLedgerEntry."Amount (LCY)", GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, CustLedgerEntry.FIELDCAPTION("Amount (LCY)"), Amount, CustLedgerEntry.TABLECAPTION));
    end;

    local procedure VerifyVATEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        VATEntry: Record "VAT Entry";
        TotalVATAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        VATEntry.SetRange("Document No.", DocumentNo);
        VATEntry.CALCSUMS(Base, Amount);
        TotalVATAmount += ABS(VATEntry.Base + VATEntry.Amount);
        Assert.AreNearlyEqual(
          Amount, TotalVATAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, VATEntry.FIELDCAPTION(Amount), Amount, VATEntry.TABLECAPTION));
    end;

    local procedure VerifyValueEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        ValueEntry: Record "Value Entry";
        SalesAmount: Decimal;
    begin
        GeneralLedgerSetup.Get();
        ValueEntry.SetRange("Document No.", DocumentNo);
        ValueEntry.CALCSUMS("Sales Amount (Actual)");
        SalesAmount += ValueEntry."Sales Amount (Actual)";
        Assert.AreNearlyEqual(
          Amount, SalesAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, ValueEntry.FIELDCAPTION("Sales Amount (Actual)"), Amount, ValueEntry.TABLECAPTION));
    end;

    #endregion helpers

    #region handler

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

    #endregion handler

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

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
        isInitialized := TRUE;
        Commit();
    end;
}

