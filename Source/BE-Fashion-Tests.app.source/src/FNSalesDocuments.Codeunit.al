codeunit 92003 "FN Sales Documents"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Archive] [Transfer Customer] [EDI] [FN WHS] [Commission] [Substitute] [AdvText]
    end;

    var
        Assert_GC: Codeunit Assert;
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryRandom_GC: Codeunit "Library - Random";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        isInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';

    [Test]
    procedure SalesOrderCreation()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [WHEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [THEN] Verify Sales Order created.
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.TESTFIELD("Size Run");
        SalesLine_LT.TESTFIELD(Size);
        SalesLine_LT.TESTFIELD(Colour);
        SalesLine_LT.TESTFIELD(Division);
        SalesLine_LT.TESTFIELD("Main Waregroup");
        SalesLine_LT.TESTFIELD("Item Category Code");
    end;

    [Test]
    procedure SalesOrderDeletion()
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 02.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items and delete the sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Ativate "Archive Orders in Sales & Receivables Setup.
        SalesReceivablesSetup_LT.Get();
        SalesReceivablesSetup_LT."Archive Orders" := TRUE;
        SalesReceivablesSetup_LT.Modify();

        // [GIVEN] Create Location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Delete Sales Order.
        SalesHeader_LT.DELETE(TRUE);

        // [THEN] Verify that archived sales order is "Deleted manually".
        SalesHeaderArchive_LT.Reset();
        SalesHeaderArchive_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SetRange("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SetRange("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SetRange("Version No.", 1);
        SalesHeaderArchive_LT.FindFirst();
        SalesHeaderArchive_LT.TESTFIELD("Deleted manually", TRUE);
    end;

    [Test]
    procedure SalesOrderCreationAndRelease()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create and release sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create sales order.
        LibrarySalesFN_LC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Release sales order.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [THEN] Sales order status must be released
        SalesHeader_LT.TESTFIELD(Status, SalesHeader_LT.Status::Released);
    end;

    [Test]
    procedure SalesOrderAsShip_FN()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
        SalesLineCount_L: Integer;
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.Count;

        // [WHEN] Ship sales order (post).
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [THEN] No. of Sales shipment lines must be equal with No. of sales lines.
        SalesShipmentHeader_LT.Get(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));
    end;

    [Test]
    procedure SalesOrderAsInvoice_FN()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PostedSaleInvoiceNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship & invoice sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [THEN] Verify posted GL Entries, VAT Entries, Value Entries and Customer Ledger Entries.
        SalesInvoiceHeader_LT.Get(PostedSaleInvoiceNo_L);
        SalesInvoiceHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT.Amount);
    end;

    [Test]
    procedure SalesOrderForWarehouseLocation_FN()
    var
        Location_LT: Record Location;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Post a sales order with warehouse location (using warehouse shipment) and check posted sales shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Release sales order, create & post warehouse shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // Post warehouse document as ship.
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Verify posted quantity in shipment document. Compare posted whse shipment line and sales line.
        SalesShipmentLine_LT.SetRange("Document No.", PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.FindFirst();
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLine_LT.FindSet();
        REPEAT
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FindFirst();
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                SalesShipmentLine_LT.TABLECAPTION));
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure SalesOrderForWarehouseLocationAndPostSalesInvoice()
    var
        Location_LT: Record Location;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleInvoiceNo_L: Code[20];
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Test if post a sales order with warehouse location and generate posted sales shipment entry.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Create sales order and post warehouse shipment with sales invoice creation.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // Post warehouse document as ship.
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, TRUE);

        // [THEN] Verify "Quantity Posted" in shipment document.
        SalesShipmentLine_LT.SetRange("Document No.", PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.FindFirst();
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLine_LT.FindSet();
        REPEAT
            // [THEN] Compare posted whse shipment line and sales line.
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FindFirst();
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                SalesShipmentLine_LT.TABLECAPTION));
            // [THEN] Check sales invoice line exists.
            SalesLine2_LT.Reset();
            SalesLine2_LT.SetRange("Posted Whs. Shipm. No.", PostedWhseShipmentLine_LT."No."); // ToDo wird nicht gefŽ‰llt in FN
            SalesLine2_LT.SetRange("Posted Whs. Shipm. Line No.", PostedWhseShipmentLine_LT."Line No.");
            SalesLine2_LT.FindFirst();
            // [THEN] Compare "qty. in invoice" and shipped qty.
            Assert_GC.AreEqual(SalesLine2_LT.Quantity, PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine2_LT.TABLECAPTION,
                PostedWhseShipmentLine_LT.TABLECAPTION));
        UNTIL SalesLine_LT.Next() = 0;

        // [WHEN] Post sales invoice
        SalesHeader_LT.Get(SalesLine2_LT."Document Type", SalesLine2_LT."Document No.");
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [THEN] Verify: GL Entry, VAT Entry, Value Entry and Customer Ledger Entry.
        SalesInvoiceHeader_LT.Get(PostedSaleInvoiceNo_L);
        SalesInvoiceHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT.Amount);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure SalesReturnOrderCreation()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create FN sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [THEN] Verify that sales return order was created.
        SalesHeader_LT.Get(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(SalesLine_LT);
    end;

    [Test]
    procedure SalesReturnOrderCreationAndRelease()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create and release FN sales return order.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Sales Return Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Release Sales Return Order.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [THEN] Sales Return Order Status must be released.
        SalesHeader_LT.TESTFIELD(Status, SalesHeader_LT.Status::Released);
    end;

    [Test]
    procedure SalesReturnOrderRecieveandInvoice()
    var
        SalesHeader_LT: Record "Sales Header";
        Location_LT: Record Location;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Post FN sales return order (ship & invoice).

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create Sales Return Order and post & invoice.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE); // Ship, Invoice

        // [THEN] Verify posting of Sales Return Order, G/L Entry, Customer Ledger Entry, Value Entry and VAT Entry.
        // #todo
        // Sales Return Shipment
        // Sales Return Cr.Memo
    end;

    [Test]
    procedure SalesOrderAsShipWithFNWhsePosting_FN()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
        SalesLineCount_L: Integer;
        PostedSaleShipmentNo_L: Code[20];
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.Count;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [WHEN] Verkaufsauftrag liefern
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [THEN] Anzahl Verkaufsauftragszeilen muss gleich der Verkaufslieferzeilen sein
        SalesShipmentHeader_LT.Get(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
        SalesShipmentLine_LT.FindSet();
        REPEAT
            // [THEN] Artikelposten für Verkaufslieferung muss existieren
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
            ItemLedgerEntry_LT.SetRange("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SetRange("Document Line No.", SalesShipmentLine_LT."Line No.");
            ItemLedgerEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry_LT.FindFirst();

            // [THEN] Lagerplatzposten für Verkaufslieferung muss existieren
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Reference No.", SalesShipmentLine_LT."Document No.");
            WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
            WarehouseEntry_LT.SetRange("Source No.", SalesShipmentLine_LT."Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", SalesShipmentLine_LT."Order Line No.");
            WarehouseEntry_LT.SetRange("Bin Code", SalesShipmentLine_LT."Bin Code");
            WarehouseEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
            WarehouseEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            WarehouseEntry_LT.FindFirst();
        UNTIL SalesShipmentLine_LT.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.Reset();
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.Reset();
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        WarehouseEntry_LT: Record "Warehouse Entry";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
        ILECountBeforePosting_L: Integer;
        SalesLineCount_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag per Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.Count;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [WHEN] Post Sales Order with Warehouse Shipment.
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Post Warehouse Document as Ship.
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Verify Sales Shipment Line Count with Sales Line Count.
        SalesShipmentHeader_LT.Get(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
        SalesShipmentLine_LT.FindSet();
        REPEAT
            // [THEN] Check Item Ledger Entries
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
            ItemLedgerEntry_LT.SetRange("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SetRange("Document Line No.", SalesShipmentLine_LT."Line No.");
            ItemLedgerEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry_LT.FindFirst();

            // [THEN] Check Warehouse Entries
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Reference No.", SalesShipmentLine_LT."Document No.");
            WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
            WarehouseEntry_LT.SetRange("Source No.", SalesShipmentLine_LT."Order No.");
            WarehouseEntry_LT.SetRange("Source Line No.", SalesShipmentLine_LT."Order Line No.");
            WarehouseEntry_LT.SetRange("Bin Code", SalesShipmentLine_LT."Bin Code");
            WarehouseEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
            WarehouseEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            WarehouseEntry_LT.FindFirst();
        UNTIL SalesShipmentLine_LT.Next() = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.Reset();
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.Reset();
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure MultipleSalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        BinContent_LT: Record "Bin Content";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesHeader3_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseJournalLine_LTT: Record "Warehouse Journal Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseSourceFilter_LT: Record "Warehouse Source Filter";
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
        ILECountBeforePosting_L: Integer;
        SalesLineCount_L: Integer;
        SalesLineCount2_L: Integer;
        SalesLineCount3_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] 3 Verkaufsaufträge in einem Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        EnableFNWhseEntryPosting();

        // [GIVEN] 3 Verkaufsaufträge anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory
        // 1st Sales Order
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.Count;

        // 2nd Sales Order
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader2_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader2_LT);
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader2_LT."Document Type"::Order);
        SalesLineCount2_L := SalesLine_LT.Count;

        // 3rd Sales Order
        CLEAR(LibrarySalesFN_GC);
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader3_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader3_LT);
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader3_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader3_LT."Document Type"::Order);
        SalesLineCount3_L := SalesLine_LT.Count;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders
        LibrarySalesFN_GC.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader_LT, SalesHeader_LT."Location Code");
        LibraryWarehouse_GC.CreateWarehouseSourceFilter(WarehouseSourceFilter_LT, WarehouseSourceFilter_LT.Type::Outbound);
        WarehouseSourceFilter_LT.Validate("Source No. Filter", SalesHeader_LT."No." + '|' + SalesHeader2_LT."No." + '|' + SalesHeader3_LT."No.");
        WarehouseSourceFilter_LT.Modify();
        LibraryWarehouse_GC.GetSourceDocumentsShipment(WarehouseShipmentHeader_LT, WarehouseSourceFilter_LT, SalesHeader_LT."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_LT."No.");
        WarehouseShipmentLine_LT.FindSet();
        REPEAT
            BinContent_LT.Reset();
            BinContent_LT.SetRange("Location Code", WarehouseShipmentLine_LT."Location Code");
            BinContent_LT.SetRange("Item No.", WarehouseShipmentLine_LT."Item No.");
            BinContent_LT.SetRange("Variant Code", WarehouseShipmentLine_LT."Variant Code");
            BinContent_LT.FindFirst();
            WarehouseShipmentLine_LT.Validate("Bin Code", BinContent_LT."Bin Code");
            WarehouseShipmentLine_LT.Modify();
        UNTIL WarehouseShipmentLine_LT.Next() = 0;

        // Post Warehouse Shipment.
        PostWarehouseShipment(WarehouseShipmentHeader_LT."No.", FALSE);

        // [THEN] Global Buffer is empty after posting
        WarehouseJournalLineBuffer_LC.GetWhseJnlLinesFromBuffer_FN(WarehouseJournalLine_LTT);
        Assert_GC.Compare(WarehouseJournalLine_LTT.COUNT, 0);

        // [THEN] Find 3 Sales Shipments
        SalesShipmentHeader_LT.Reset();
        SalesShipmentHeader_LT.SETFILTER("Order No.", SalesHeader_LT."No." + '|' + SalesHeader2_LT."No." + '|' + SalesHeader3_LT."No.");
        SalesShipmentHeader_LT.FindSet();
        Assert_GC.Compare(SalesShipmentHeader_LT.COUNT, 3);
        REPEAT
            SalesShipmentLine_LT.Reset();
            SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
            SalesShipmentLine_LT.FindSet();
            REPEAT
                // [THEN] Check Item Ledger Entries
                ItemLedgerEntry_LT.Reset();
                ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                ItemLedgerEntry_LT.SetRange("Document No.", SalesShipmentLine_LT."Document No.");
                ItemLedgerEntry_LT.SetRange("Document Line No.", SalesShipmentLine_LT."Line No.");
                ItemLedgerEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
                ItemLedgerEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
                ItemLedgerEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
                ItemLedgerEntry_LT.FindFirst();

                // [THEN] Check Warehouse Entries
                WarehouseEntry_LT.Reset();
                WarehouseEntry_LT.SetRange("Reference No.", SalesShipmentLine_LT."Document No.");
                WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
                WarehouseEntry_LT.SetRange("Source No.", SalesShipmentLine_LT."Order No.");
                WarehouseEntry_LT.SetRange("Source Line No.", SalesShipmentLine_LT."Order Line No.");
                WarehouseEntry_LT.SetRange("Bin Code", SalesShipmentLine_LT."Bin Code");
                WarehouseEntry_LT.SetRange("Item No.", SalesShipmentLine_LT."No.");
                WarehouseEntry_LT.SetRange("Variant Code", SalesShipmentLine_LT."Variant Code");
                WarehouseEntry_LT.SetRange(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
                WarehouseEntry_LT.FindFirst();
            UNTIL SalesShipmentLine_LT.Next() = 0;
        UNTIL SalesShipmentHeader_LT.Next() = 0;

        // [THEN] die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.Reset();
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L + SalesLineCount2_L + SalesLineCount3_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.Reset();
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L + SalesLineCount2_L + SalesLineCount3_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderWhseShipmentReleaseChecks()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        WhseShipNo_L: Code[20];
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen und freigeben. Div. Felder auf Zeilen müssen gefüllt sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales_GC.SetStockoutWarning(FALSE);
        InitializeBeFashion_LC.EnableInitQtyToShipInWhseShipment();

        // [WHEN] Create sales order and create/release warehouse shipment
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        WhseShipNo_L := ReleaseWarehouseDocument(SalesHeader_LT."No.");

        // [THEN] warehouse shipment header is released
        WarehouseShipmentHeader_LT.Get(WhseShipNo_L);
        WarehouseShipmentHeader_LT.testfield(Status, WarehouseShipmentHeader_LT.Status::Released);

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WhseShipNo_L);
        WarehouseShipmentLine_LT.FindSet();
        REPEAT
            // [THEN] warehouse shipment lines are released
            WarehouseShipmentLine_LT.TESTFIELD("Header Status", WarehouseShipmentHeader_LT.Status);
        UNTIL WarehouseShipmentHeader_LT.Next() = 0;


        LibrarySales_GC.SetStockoutWarning(TRUE);
        InitializeBeFashion_LC.DisableInitQtyToShipInWhseShipment();
    end;

    [Test]
    procedure SalesOrderWhseShipmentForBlockedCustomer()
    var
        Customer_LT: Record Customer;
        CustomerBlockReason_LT: Record "Customer Block Reason";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
        ExpErrorMsgENLbl: Label 'Customer';
        ExpErrorMsgDELbl: Label 'Debitor';
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen für Debitor der für Lieferung gesperrt ist. Das darf nicht möglich sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag Debitor mit Sperrgrund für erstellen.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer_LT.Get(LibrarySales_GC.CreateCustomerNo());
        LibrarySalesFN_GC.CreateCustomerBlockReason(CustomerBlockReason_LT, FALSE, FALSE, TRUE, 0);
        Customer_LT."Customer Block Reason Code" := CustomerBlockReason_LT.Code;
        Customer_LT.Modify();

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, Customer_LT."No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // [WHEN] WA freigeben/buchen
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ASSERTERROR LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Fehlermeldung verhindert Freigabe
        if System.GlobalLanguage() = 1031 then begin // support de-de error message
            IF COPYSTR(GETLASTERRORTEXT, 1, 5) <> COPYSTR(ExpErrorMsgDELbl, 1, 5) THEN
                ERROR('Unexpected error: %1', GETLASTERRORTEXT);
        end else
            IF COPYSTR(GETLASTERRORTEXT, 1, 5) <> COPYSTR(ExpErrorMsgENLbl, 1, 5) THEN
                ERROR('Unexpected error: %1', GETLASTERRORTEXT);


        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CreateOUTORDRSPOnWarehouseRelease()
    var
        Customer_LT: Record Customer;
        EDIExportHandler_LT: Record "EDI Export Handler";
        EDIPartner_LT: Record "EDI Partner";
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        PostedSaleShipmentNo_L: Code[20];
        WhseShipNo_L: Code[20];
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales] [EDI]
        // [SCENARIO] Prüfen, ob OUT ORDRSP für WA erstellt wird bei WA-Freigabe

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag & Warenausgang für Debitor mit EDI Partner und aktiver OUT ORDRSP Erstellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer_LT.Get(LibrarySales_GC.CreateCustomerNo());
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Customer_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Customer_LT.Modify();
        EDIPartner_LT."Create OUT ORDRSP" := TRUE;
        EDIPartner_LT.Modify();

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, Customer_LT."No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WorkDate(), FALSE);

        // [WHEN] WA Freigabe
        WhseShipNo_L := ReleaseWarehouseDocument(SalesHeader_LT."No.");

        // [THEN] Es wurde ein EDI Export Posten erstellt
        EDIExportHandler_LT.Reset();
        EDIExportHandler_LT.SetRange("Source Type", DATABASE::"Sales Header");
        EDIExportHandler_LT.SetRange("Source Subtype", SalesHeader_LT."Document Type");
        EDIExportHandler_LT.SetRange("Source No.", SalesHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(EDIExportHandler_LT);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CheckSalesPrice()
    var
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesPrice_LT: Record "Sales Price";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        CustomerNo_L: Code[20];
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Fashion Preisfindung prüfen

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Item. Sales Price has Suggested Retail Price.
        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        // [GIVEN] Create Customer with same Customer Price Group as Sales Price
        CustomerNo_L := LibrarySales_GC.CreateCustomerNo();

        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        SalesPrice_LT.SetRange("Price Includes VAT", TRUE);
        SalesPrice_LT.FindFirst();

        Customer_LT.Get(CustomerNo_L);
        Customer_LT.Validate("Customer Price Group", SalesPrice_LT."Sales Code");
        Customer_LT.Modify();

        // [GIVEN] Create Sales Order Header.
        SalesHeader_LT.SetHideValidationDialog(true);
        LibrarySales_GC.CreateSalesHeader(SalesHeader_LT, SalesHeader_LT."Document Type"::Order, CustomerNo_L);

        // [WHEN] Create Sales Line for Item Variant.
        LibrarySales_GC.CreateSalesLine(SalesLine_LT, SalesHeader_LT, SalesLine_LT.Type::Item, Item_LT."No.", 1);

        // [THEN] Verify Suggested Retail Price. on Sales Line.
        SalesLine_LT.TESTFIELD("Unit Price");
        SalesLine_LT.TESTFIELD("Suggested Retail Price");

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure CheckSalesPricePerShipmentDate()
    var
        Customer_LT: Record Customer;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        SalesPrice_LT: Record "Sales Price";
        SalesPrice2_LT: Record "Sales Price";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        CustomerNo_L: Code[20];
    begin
        // beterna SKe 06.08.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums

        // [GIVEN] Setup FN demonstration data..
        Initialize();
        InitializeBeFashion_LC.EnableSalesPricePerShipmentDate();

        // [GIVEN] Create item with 2 sales prices for same customer price group. 1st starts today and end today+6d, 2nd starts in today+7d.
        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        SalesPrice_LT.Reset();
        SalesPrice_LT.SetRange("Item No.", Item_LT."No.");
        SalesPrice_LT.SetRange("Price Includes VAT", TRUE);
        SalesPrice_LT.FindFirst();
        SalesPrice_LT."Ending Date" := CALCDATE('<+6d>', WorkDate());
        SalesPrice_LT.Modify();
        LibraryInventoryFN_LC.CreateSalesPrice(SalesPrice2_LT, Item_LT."No.", SalesPrice_LT."Sales Type"::"Customer Price Group", SalesPrice_LT."Sales Code", CALCDATE('<+7d>', WorkDate()), '', '', '', 0, LibraryRandom_GC.RandDecInRange(101, 120, 2));

        // [GIVEN] Create Customer with same customer price group as sales prices
        CustomerNo_L := LibrarySales_GC.CreateCustomerNo();

        Customer_LT.Get(CustomerNo_L);
        Customer_LT.Validate("Customer Price Group", SalesPrice_LT."Sales Code");
        Customer_LT.Validate("Prices Including VAT", TRUE);
        Customer_LT.Modify();

        // [WHEN] Create sales order with 2 sales lines. 1st line shipment date today, 2nd shipment date today
        SalesHeader_LT.SetHideValidationDialog(true);
        LibrarySales_GC.CreateSalesHeader(SalesHeader_LT, SalesHeader_LT."Document Type"::Order, CustomerNo_L);

        LibrarySales_GC.CreateSalesLine(SalesLine_LT, SalesHeader_LT, SalesLine_LT.Type::Item, Item_LT."No.", 1);
        SalesLine_LT.Validate("Shipment Date", SalesPrice_LT."Starting Date"); // Workdate
        SalesLine_LT.Modify();

        LibrarySales_GC.CreateSalesLine(SalesLine2_LT, SalesHeader_LT, SalesLine_LT.Type::Item, Item_LT."No.", 1);
        SalesLine2_LT.Validate("Shipment Date", SalesPrice2_LT."Starting Date"); // +7
        SalesLine2_LT.Modify();

        // [THEN] 1st sales line must have sales line with sales price starting today
        SalesLine_LT.TESTFIELD("Unit Price", SalesPrice_LT."Unit Price");

        // [THEN] 2nd sales line must have sales line with sales price starting today+7d
        SalesLine2_LT.TESTFIELD("Unit Price", SalesPrice2_LT."Unit Price");

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    local procedure CreateBinAndBinContent(var Bin: Record Bin; LocationCode: Code[10]; ItemNo: Code[20]; UnitOfMeasure: Code[10]; IsDefault: Boolean)
    var
        BinContent: Record "Bin Content";
        LibraryWarehouse: Codeunit "Library - Warehouse";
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
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        NoOfDocComLines_L: Decimal;
        NoOfSalesLines_L: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.Validate("Agent No.", Agent_LT.Code);
        SalesHeader_LT.Modify();

        // [WHEN] Release sales order
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [THEN] commission lines created and calculated.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Agent No.", SalesHeader_LT."Agent No.");

            // check existance (on sales line insert)
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst();
            DocCommissionLine_LT.TESTFIELD("Agent No.", SalesLine_LT."Agent No.");

            // check calculation (on release)
            DocCommissionLine_LT.TESTFIELD(Amount, SalesLine_LT.Amount);
            DocCommissionLine_LT.TESTFIELD("Amount Including VAT", SalesLine_LT."Amount Including VAT");
            DocCommissionLine_LT.TESTFIELD("Discount %", SalesLine_LT."Line Discount %");

        UNTIL SalesLine_LT.Next() = 0;

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        NoOfSalesLines_L := SalesLine_LT.Count;
        Assert_GC.AreEqual(NoOfSalesLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndReopenSO()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Reopen sales order to delete commission lines.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.Validate("Agent No.", Agent_LT.Code);
        SalesHeader_LT.Modify();

        // [GIVEN] Release sales order
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [WHEN] Reopen sales order
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);

        // [THEN] Comm. lines values must be resetted
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
            DocCommissionLine_LT.FindSet();
            repeat
                DocCommissionLine_LT.TestField(Amount, 0);
                DocCommissionLine_LT.TestField("Amount Including VAT", 0);
                DocCommissionLine_LT.TestField("Discount Amount", 0);
                DocCommissionLine_LT.TestField("Currency Code", '');
                DocCommissionLine_LT.TestField("Posting Date", 0D);
                DocCommissionLine_LT.TestField("Calculated Commission %", 0);
                DocCommissionLine_LT.TestField("Commission Amount", 0);
                DocCommissionLine_LT.TestField("Base Amount", 0);
                DocCommissionLine_LT.TestField(Status, DocCommissionLine_LT.Status::Open);
            until DocCommissionLine_LT.Next() = 0;
        until SalesLine_LT.Next() = 0;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndRecreateSalesLines()
    var
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        NoOfSalesLines_L: Decimal;
        NoOfDocComLines_L: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, false);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // [GIVEN] Renumber sales line line nos (simulate AutoSplitKey).
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            SalesLine2_LT := SalesLine_LT;
            SalesLine2_LT."Line No." := SalesLine_LT."Line No." / 2;
            SalesLine2_LT.Insert(true);
            SalesLine_LT.Delete();
        until SalesLine_LT.Next() = 0;

        NoOfSalesLines_L := SalesLine_LT.Count;

        // validate agent no. to trigger commission line creation
        SalesHeader_LT.Validate("Agent No.", Agent_LT.Code);
        SalesHeader_LT.Modify();

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no.
        SalesHeader_LT.SetHideValidationDialog(true);
        Customer_LT.Get(LibrarySales_GC.CreateCustomerNo());
        Customer_LT.Validate("Agent No.", Agent_LT.Code);
        Customer_LT.Modify();
        SalesHeader_LT.Validate("Sell-to Customer No.", Customer_LT."No.");
        SalesHeader_LT.Modify();

        // [THEN] Commission lines must be created for new sales line line nos.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            DocCommissionLine_LT.Reset();
            DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst();
        until SalesLine_LT.Next() = 0;

        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        Assert_GC.AreEqual(NoOfSalesLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderCreationWithCommissionAndLineUpdates()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Change sales line data to see if com. lines get updated.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.Validate("Agent No.", Agent_LT.Code);
        SalesHeader_LT.Modify();

        // [WHEN] Change agent on first sales line.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindFirst();
        CLEAR(Agent_LT);
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        SalesLine_LT.Validate("Agent No.", Agent_LT.Code);
        SalesLine_LT.Modify();

        // [THEN] commission line must be updated with new agent.
        DocCommissionLine_LT.Reset();
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
        DocCommissionLine_LT.FindFirst();
        Assert_GC.AreEqual(Agent_LT."Commission %", DocCommissionLine_LT."Commission %", 'Commission % not identical');
        Assert_GC.AreEqual(SalesLine_LT."Agent No.", DocCommissionLine_LT."Agent No.", 'Agent No.not identical');
    end;

    [Test]
    procedure CreateSubstituteOrder()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [THEN] Verify substitute order created.
        SalesHeader2_LT.Reset();
        SalesHeader2_LT.SetRange("Substitute Order", TRUE);
        SalesHeader2_LT.SetRange("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            // find substitute order line.
            SalesLine2_LT.Reset();
            SalesLine2_LT.SetRange("Document Type", SalesHeader2_LT."Document Type");
            SalesLine2_LT.SetRange("From Return Order No.", SalesLine_LT."Document No.");
            SalesLine2_LT.SetRange("From Return Order Line No.", SalesLine_LT."Line No.");
            SalesLine2_LT.FindFirst();
            SalesLine2_LT.TESTFIELD(Type, SalesLine_LT.Type);
            SalesLine2_LT.TESTFIELD("No.", SalesLine_LT."No.");
            SalesLine2_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");

            SalesLine_LT.TESTFIELD("Substitute Order No.", SalesLine2_LT."Document No.");
            SalesLine_LT.TESTFIELD("Substitute Order Line No.", SalesLine2_LT."Line No.");
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CreateSubstituteOrderAndDeleteIt()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete it

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [WHEN] Delete substitute order.
        SalesHeader2_LT.Reset();
        SalesHeader2_LT.SetRange("Substitute Order", TRUE);
        SalesHeader2_LT.SetRange("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FindFirst();
        SalesHeader2_LT.DELETE(TRUE);

        // [THEN] Linked fields on source sales line must be cleared.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Substitute Order No.", '');
            SalesLine_LT.TESTFIELD("Substitute Order Line No.", 0);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CreateSubstituteOrderAndDeleteReturnOrder()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete source sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [WHEN] Delete source sales order.
        SalesHeader_LT.DELETE(TRUE);

        // [THEN] Linked fields on substitute order sales line must be cleared.
        SalesHeader2_LT.Reset();
        SalesHeader2_LT.SetRange("Substitute Order", TRUE);
        SalesHeader2_LT.SetRange("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("From Return Order No.", '');
            SalesLine_LT.TESTFIELD("From Return Order Line No.", 0);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure SetSalesShipmentQtyInInvoice()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment and check "Quantity in Invoice".

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [WHEN] Create sales invoice and add all shipment lines.
        SalesHeader2_LT.SetHideValidationDialog(true);
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Document No.", PostedSaleShipmentNo_L);
        IF NOT SalesShpmtLine_LT.ISEMPTY THEN
            SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);

        // [THEN] Sales shipment line is complete in invoice.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            SalesShpmtLine_LT.Reset();
            SalesShpmtLine_LT.SetRange("Order No.", SalesLine_LT."Document No.");
            SalesShpmtLine_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
            SalesShpmtLine_LT.FindFirst();
            SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", TRUE);
            SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", SalesLine_LT.Quantity);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure UpdateSalesShipmentQtyInInvoice()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment. Delete sales line and check "Quantity in Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [GIVEN] Create sales invoice and add all shipment lines.
        SalesHeader2_LT.SetHideValidationDialog(true);
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Document No.", PostedSaleShipmentNo_L);
        SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);

        // [WHEN] Delete first sales line (invoice).
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SetRange("Order Line No.", 10000);
        SalesShpmtLine_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.SetRange("Shipment No.", SalesShpmtLine_LT."Document No.");
        SalesLine_LT.SetRange("Shipment Line No.", SalesShpmtLine_LT."Line No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.DELETE(TRUE);

        // [THEN] Sales shipment line is not "complete in invoice" and "quantity in invoice" is zero.
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SetRange("Order Line No.", 10000);
        SalesShpmtLine_LT.FindFirst();
        SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", FALSE);
        SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", 0);
    end;

    [Test]
    procedure UpdateSalesInvoiceQtyAndCheckSalesShipQtyInInvoice()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 11.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment. Update qty in sales line and check "Quantity in Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [GIVEN] Create sales invoice and add all shipment lines.
        SalesHeader2_LT.SetHideValidationDialog(true);
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Document No.", PostedSaleShipmentNo_L);
        SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);

        // [WHEN] Update quantity in sales line (invoice).
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SetRange("Order Line No.", 10000);
        SalesShpmtLine_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.SetRange("Shipment No.", SalesShpmtLine_LT."Document No.");
        SalesLine_LT.SetRange("Shipment Line No.", SalesShpmtLine_LT."Line No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity - 1);
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Sales shipment line quantity is updated.
        SalesShpmtLine_LT.Reset();
        SalesShpmtLine_LT.SetRange("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SetRange("Order Line No.", 10000);
        SalesShpmtLine_LT.FindFirst();
        SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", FALSE);
        SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", SalesLine_LT.Quantity);
    end;

    [Test]
    procedure SetReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt and check "Quantity in Cr. Memo".

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.Reset();
        // ReturnReceiptLine_LT.SetRange("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [THEN] Return receipt line is complete in sales cr. memo.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        REPEAT
            ReturnReceiptLine_LT.Reset();
            ReturnReceiptLine_LT.SetRange("Return Order No.", SalesLine_LT."Document No.");
            ReturnReceiptLine_LT.SetRange("Return Order Line No.", SalesLine_LT."Line No.");
            ReturnReceiptLine_LT.FindFirst();
            ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", TRUE);
            ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", SalesLine_LT.Quantity);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure UpdateReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "Quantity in Cr. Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.Reset();
        // ReturnReceiptLine_LT.SetRange("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [WHEN] Delete first cr. memo line (invoice).
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Return Receipt No.", ReturnReceiptLine_LT."Document No.");
        SalesLine_LT.SetRange("Return Receipt Line No.", ReturnReceiptLine_LT."Line No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.DELETE(TRUE);

        // [THEN] Return receipt line is not "complete in cr. memo" and "quantity in cr. memo" is zero.
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FindFirst();
        ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", 0);
    end;

    [Test]
    procedure UpdateSalesCrMemoQtyAndCheckReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "Quantity in Cr. Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.Reset();
        // ReturnReceiptLine_LT.SetRange("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [WHEN] Update qty in first cr. memo line (invoice).
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FindFirst();

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Return Receipt No.", ReturnReceiptLine_LT."Document No.");
        SalesLine_LT.SetRange("Return Receipt Line No.", ReturnReceiptLine_LT."Line No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity - 1);
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Return receipt line "quantity in cr. memo" is updated to sales line quantity.
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FindFirst();
        ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", SalesLine_LT.Quantity);
    end;

    [Test]
    procedure CheckGrossSalesPrice()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;

    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check gross sales price calculation.

        Initialize();

        // [GIVEN] Create location with customer price group 'RETAIL'.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        Location_LT.Validate("Location Price Group", 'RETAIL');
        Location_LT.Modify();

        // [GIVEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Find first created sales line
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.FindFirst();

        // [THEN] "Gross Sales Price (LCY)" must be calculated.
        SalesLine_LT.TESTFIELD("Gross Sales Price (LCY)");
    end;

    [Test]
    procedure CalcFNAmountFields()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Trigger amount calculation
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.UpdateAmounts();
        until SalesLine_LT.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindFirst();

        SalesLine_LT.TESTFIELD("Amount (LCY)", SalesLine_LT.Amount);
        SalesLine_LT.TESTFIELD("Inv. Discount Amount (LCY)", SalesLine_LT."Inv. Discount Amount");
    end;

    [Test]
    procedure ResetFNAmountFields()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Trigger amount calculation
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.UpdateAmounts();
        until SalesLine_LT.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.Validate(Quantity, 0);
        SalesLine_LT.MODIFY(TRUE);

        SalesLine_LT.TESTFIELD("Amount (LCY)", 0);
        SalesLine_LT.TESTFIELD("Inv. Discount Amount (LCY)", 0);
    end;

    [Test]
    procedure CheckCanceledAmountLCYOnSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        AmountLCYBuffer_L: Decimal;
    begin
        // beterna SKe 11.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and cancel all lines. Check if "canceled amount" equals former line amount.

        Initialize();

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Cancel sales order.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            AmountLCYBuffer_L := SalesLine_LT."Amount (LCY)";
            SalesLine_LT.Validate(Canceled, TRUE);
            // [THEN] canceled amount equals former line amount.
            SalesLine_LT.TESTFIELD("Canceled Amount (LCY)", AmountLCYBuffer_L);
            SalesLine_LT.Modify();
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckRealizedGrossSalesPriceCalculation()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and check "Realized Gross Sales Price (L." Calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Find first sales line.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        Assert_GC.RecordIsNotEmpty(SalesLine_LT);

        // [THEN] "Realized Gross Sales Price (L." must be calculated.
        // #todo
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvText()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Check if texts are copied to sales order.

        Initialize();

        // [GIVEN] Create sales order for items with adv text.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Loop through sales lines.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            // [THEN] Adv text must be copied to sales line.
            AdvancedTextMgtHeader_LT.Reset();
            AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SetRange("Source Field 2", SalesLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(SalesLine_LT."Line No."));
            Assert_GC.RecordIsNotEmpty(AdvancedTextMgtHeader_LT);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvTextAndDeleteSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Delete sales line and check if adv text gets deleted.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Adv texts must be copied to sales lines.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            AdvancedTextMgtHeader_LT.Reset();
            AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SetRange("Source Field 2", SalesLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(SalesLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FindFirst();
        UNTIL SalesLine_LT.Next() = 0;

        // [WHEN] Delete sales line.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted.
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SetRange("Source Field 2", SalesLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(SalesLine_LT."Line No."));
        Assert_GC.RecordIsEmpty(AdvancedTextMgtHeader_LT);
    end;

    [Test]
    procedure CreateSalesOrderWithItemWithAdvTextAndUpdateSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Update sales line with new item.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create new item.
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);

        // [WHEN] Find first sales line and change item no.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindFirst();
        SalesLine_LT.Validate("No.", Item_LT."No.");

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text.
        AdvancedTextMgtHeader_LT.Reset();
        AdvancedTextMgtHeader_LT.SetRange("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SetRange("Source Field 2", SalesLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SetRange("Source Field 3", FORMAT(SalesLine_LT."Line No."));
        Assert_GC.RecordIsEmpty(AdvancedTextMgtHeader_LT);
    end;

    [Test]
    procedure CheckWeightsFromItemVariantOnSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 18.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order for items with weights and check calculated weights on sales line.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Add weights to item variant in last sales line.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindLast();
        ItemVariant_LT.Get(SalesLine_LT."No.", SalesLine_LT."Variant Code");
        ItemVariant_LT."Net Weight" := 1;
        ItemVariant_LT."Tara Weight" := 1;
        ItemVariant_LT."Gross Weight" := 1;
        ItemVariant_LT.Modify();

        // [WHEN] Validate variant code.
        SalesLine_LT.Validate("Variant Code");
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Weights mus be calculated on sales line.
        WITH SalesLine_LT DO BEGIN
            TESTFIELD("Gross Weight", ItemVariant_LT."Gross Weight" * "Qty. per Unit of Measure");
            TESTFIELD("Net Weight", ItemVariant_LT."Net Weight" * "Qty. per Unit of Measure");
        END;
    end;

    [Test]
    procedure CheckNetOutstandingAmounts()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order and check outstanding amount calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Outstanding amount equals amount.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            Assert_GC.AreNearlyEqual(SalesLine_LT."Net Outstanding Amount",
              (SalesLine_LT.Amount * SalesLine_LT."Outstanding Quantity" / SalesLine_LT.Quantity), 0.1, SalesLine_LT.FIELDCAPTION("Net Outstanding Amount"));

            Assert_GC.AreNearlyEqual(SalesLine_LT."Net Outstanding Amount (LCY)",
              (SalesLine_LT.Amount * SalesLine_LT."Outstanding Quantity" / SalesLine_LT.Quantity), 0.1, SalesLine_LT.FIELDCAPTION("Net Outstanding Amount (LCY)"));
        UNTIL SalesLine_LT.Next() = 0;

        // [WHEN] Set quantity to zero.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.Validate(Quantity, 0);
            SalesLine_LT.MODIFY(TRUE);
        UNTIL SalesLine_LT.Next() = 0;

        // [THEN] Outstanding amounts must be zero.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Net Outstanding Amount", 0);
            SalesLine_LT.TESTFIELD("Net Outstanding Amount (LCY)", 0);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure GetUnitPriceForReturnOrderFromLastPostedInvoice()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesRetOrdHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PostedSaleInvoiceNo_L: Code[20];
        AddToUnitPrice_L: Decimal;
    begin
        // beterna SKe 19.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales return order and get unit prices from last posted sales invoice instead of regular price finding

        // [GIVEN] Create sales order.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Add +10.00 to unit price for all order lines.
        AddToUnitPrice_L := 10;
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.Validate("Unit Price", SalesLine_LT."Unit Price" + AddToUnitPrice_L);
            SalesLine_LT.Modify();
        UNTIL SalesLine_LT.Next() = 0;

        // [GIVEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [GIVEN] Sales invoice unit price is +10 higher than regular sales price of item
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesInvoiceLine_LT.Reset();
            SalesInvoiceLine_LT.SetRange("Order No.", SalesLine_LT."Document No.");
            SalesInvoiceLine_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
            SalesInvoiceLine_LT.FindFirst();
            SalesInvoiceLine_LT.TESTFIELD("Unit Price", SalesLine_LT."Unit Price");
        UNTIL SalesLine_LT.Next() = 0;

        // [WHEN] Create fashion sales return order for sales order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForSalesOrder_FN(SalesRetOrdHeader_LT, SalesHeader_LT);

        // [THEN] Sales return order line must use unit price from posted sales invoice instead of regular price.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesRetOrdHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesRetOrdHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Price from Sls. Inv. No.");
            SalesLine_LT.TESTFIELD("Price from Sls. Inv. Line No.");
            SalesInvoiceLine_LT.Reset();
            SalesInvoiceLine_LT.SetRange("Document No.", SalesLine_LT."Price from Sls. Inv. No.");
            SalesInvoiceLine_LT.SetRange("Line No.", SalesLine_LT."Price from Sls. Inv. Line No.");
            SalesInvoiceLine_LT.FindFirst();
            SalesLine_LT.TESTFIELD("Unit Price", SalesInvoiceLine_LT."Unit Price"); // should be regular price + 10.00
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckWholeDiscountForSalesReturnOrder()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        Discount_L: Decimal;
    begin
        // beterna SKe 19.09.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount ist kept.

        // [GIVEN] Create sales return order.
        Initialize();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Add 10% whole discount.
        Discount_L := 10.0;
        SalesHeader_LT.Validate("Whole Discount %", Discount_L);
        SalesHeader_LT.MODIFY(TRUE);

        // [GIVEN] Sales lines have 10% line discount.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Line Discount %", Discount_L);
        UNTIL SalesLine_LT.Next() = 0;

        // [WHEN] Call UpdateUnitPrice() to trigger "Line Discount %"-modification.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.UpdateUnitPrice(0);
            SalesLine_LT.MODIFY(TRUE);
        UNTIL SalesLine_LT.Next() = 0;

        // [THEN] Sales lines still have 10% line discount.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        REPEAT
            SalesLine_LT.TESTFIELD("Line Discount %", Discount_L);
        UNTIL SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckDoCompleteWhseShipments()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 11.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Enable FashionSetup_LT."Complete Whse. Shipment"
        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Shipment" := true;
        FashionSetup_LT."Init. Whse. Qty. to Ship" := false;
        FashionSetup_LT.Modify();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales_GC.SetStockoutWarning(false);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [GIVEN] Set "Qty. to Ship" to "1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.FindLast();

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_LT."No.");
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", 1);
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;

        // [WHEN] Post warehouse shipment
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] Warehouse shipment must be deleted
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            WarehouseShipmentLine_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
            WarehouseShipmentLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
            WarehouseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsEmpty(WarehouseShipmentLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckDoNotCompleteWhseShipments()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 11.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is NOT deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup_LT."Complete Whse. Shipment"
        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Shipment" := false;
        FashionSetup_LT."Init. Whse. Qty. to Ship" := false;
        FashionSetup_LT.Modify();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales_GC.SetStockoutWarning(false);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [GIVEN] Set "Qty. to Ship" to "1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.FindLast();

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_LT."No.");
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", 1);
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;

        // [WHEN] Post warehouse shipment
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] Warehouse shipment must NOT be deleted
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            WarehouseShipmentLine_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
            WarehouseShipmentLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
            WarehouseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsNotEmpty(WarehouseShipmentLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckFNFieldsOnPostedWhseShptLine()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment line.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales_GC.SetStockoutWarning(false);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // add a line discount
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.Validate("Line Discount %", 10);
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;

        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment lines must be filled
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FindFirst();
            PostedWhseShipmentLine_LT.TestField("Unit Price");
            PostedWhseShipmentLine_LT.TestField("Line Discount %");
            PostedWhseShipmentLine_LT.TestField(Amount);
            PostedWhseShipmentLine_LT.TestField("Amount (LCY)");
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckFNFieldsOnPostedWhseShpHeader()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment header.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales_GC.SetStockoutWarning(false);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        // save warehouse shipment header before posting to compare values
        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.SetRange("Source Document", WarehouseShipmentHeader_LT."Source Document"::"Sales Order");
        WarehouseShipmentHeader_LT.SetRange("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentHeader_LT.FindLast();

        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment header must be filled
        PostedWhseShipmentHeader_LT.Reset();
        PostedWhseShipmentHeader_LT.SetRange("Source Document", PostedWhseShipmentHeader_LT."Source Document"::"Sales Order");
        PostedWhseShipmentHeader_LT.SetRange("Source No.", SalesHeader_LT."No.");
        PostedWhseShipmentHeader_LT.FindLast();

        PostedWhseShipmentHeader_LT.TestField("Allocation Document No.", WarehouseShipmentHeader_LT."Allocation Document No.");
        PostedWhseShipmentHeader_LT.TestField("Source Type", WarehouseShipmentHeader_LT."Source Type");
        PostedWhseShipmentHeader_LT.TestField("Source Subtype", WarehouseShipmentHeader_LT."Source Subtype");
        PostedWhseShipmentHeader_LT.TestField("Source No.", WarehouseShipmentHeader_LT."Source No.");
        PostedWhseShipmentHeader_LT.TestField("Source Document", WarehouseShipmentHeader_LT."Source Document");
        PostedWhseShipmentHeader_LT.TestField("Destination Type", WarehouseShipmentHeader_LT."Destination Type");
        PostedWhseShipmentHeader_LT.TestField("Destination No.", WarehouseShipmentHeader_LT."Destination No.");
        PostedWhseShipmentHeader_LT.TestField("Payment Terms Code", WarehouseShipmentHeader_LT."Payment Terms Code");
        PostedWhseShipmentHeader_LT.TestField("Payment Method Code", WarehouseShipmentHeader_LT."Payment Method Code");
        PostedWhseShipmentHeader_LT.TestField("Currency Code", WarehouseShipmentHeader_LT."Currency Code");
        PostedWhseShipmentHeader_LT.TestField("Pickinglist Printed", WarehouseShipmentHeader_LT."Pickinglist Printed");
        PostedWhseShipmentHeader_LT.TestField("First Printdate Pickinglist", WarehouseShipmentHeader_LT."First Printdate Pickinglist");
        PostedWhseShipmentHeader_LT.TestField("No. Printed", WarehouseShipmentHeader_LT."No. Printed");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Code", WarehouseShipmentHeader_LT."Ship-to Code");

        PostedWhseShipmentHeader_LT.TestField("Ship-to Name", WarehouseShipmentHeader_LT."Ship-to Name");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Name 2", WarehouseShipmentHeader_LT."Ship-to Name 2");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Address", WarehouseShipmentHeader_LT."Ship-to Address");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Address 2", WarehouseShipmentHeader_LT."Ship-to Address 2");
        PostedWhseShipmentHeader_LT.TestField("Ship-to City", WarehouseShipmentHeader_LT."Ship-to City");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Contact", WarehouseShipmentHeader_LT."Ship-to Contact");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Post Code", WarehouseShipmentHeader_LT."Ship-to Post Code");
        PostedWhseShipmentHeader_LT.TestField("Ship-to County", WarehouseShipmentHeader_LT."Ship-to County");
        PostedWhseShipmentHeader_LT.TestField("Ship-to Country/Region Code", WarehouseShipmentHeader_LT."Ship-to Country/Region Code");

        PostedWhseShipmentHeader_LT.TestField("Prepayment Necessary", WarehouseShipmentHeader_LT."Prepayment Necessary");
        PostedWhseShipmentHeader_LT.TestField("Prepayment Invoice Posted", WarehouseShipmentHeader_LT."Prepayment Invoice Posted");
        PostedWhseShipmentHeader_LT.TestField("Prepayment Cr. Memo Posted", WarehouseShipmentHeader_LT."Prepayment Cr. Memo Posted");
        PostedWhseShipmentHeader_LT.TestField("Advance Prepayments", WarehouseShipmentHeader_LT."Advance Prepayments");
        PostedWhseShipmentHeader_LT.TestField("Advance Prepayments from", WarehouseShipmentHeader_LT."Advance Prepayments from");
        PostedWhseShipmentHeader_LT.TestField("Advance Prepayments at", WarehouseShipmentHeader_LT."Advance Prepayments at");

        PostedWhseShipmentHeader_LT.TestField("Last Tracking ID", WarehouseShipmentHeader_LT."Last Tracking ID");

        // PostedWhseShipmentHeader_LT.TestField("Picking Type", WarehouseShipmentHeader_LT."Picking Type");
    end;

    [Test]
    procedure CheckFNFieldsOnWhseEntriesPostedFromWarehouseShipment()
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        DisableFNWhseEntryPosting();
        //EnableFNWhseEntryPosting();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] Check Warehouse Entries
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FindFirst();
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Whse. Document Type", WarehouseEntry_LT."Whse. Document Type"::Shipment);
            WarehouseEntry_LT.SetRange("Whse. Document No.", PostedWhseShipmentLine_LT."No.");
            WarehouseEntry_LT.SetRange("Whse. Document Line No.", PostedWhseShipmentLine_LT."Line No.");
            WarehouseEntry_LT.FindFirst();
            WarehouseEntry_LT.TestField("Size Run", PostedWhseShipmentLine_LT."Size Run");
            WarehouseEntry_LT.TestField(Size, PostedWhseShipmentLine_LT.Size);
            WarehouseEntry_LT.TestField(Colour, PostedWhseShipmentLine_LT.Colour);
            WarehouseEntry_LT.TestField("Item Category Code", PostedWhseShipmentLine_LT."Item Category Code");
            Item_LT.Get(PostedWhseShipmentLine_LT."Item No.");
            WarehouseEntry_LT.TestField("Vendor Item No.", Item_LT."Vendor Item No.");
            WarehouseEntry_LT.TestField("Item No. 2", Item_LT."No. 2");
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure CheckFNFieldsOnWhseEntriesPostedFromWarehouseShipmentWithFNWhsePosting()
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // beterna SKe 12.05.2020
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment with FN Whse. Entry Posting and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        EnableFNWhseEntryPosting();
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] Check Warehouse Entries
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FindFirst();
            WarehouseEntry_LT.Reset();
            WarehouseEntry_LT.SetRange("Whse. Document Type", WarehouseEntry_LT."Whse. Document Type"::Shipment);
            WarehouseEntry_LT.SetRange("Whse. Document No.", PostedWhseShipmentLine_LT."No.");
            WarehouseEntry_LT.SetRange("Whse. Document Line No.", PostedWhseShipmentLine_LT."Line No.");
            WarehouseEntry_LT.FindFirst();
            WarehouseEntry_LT.TestField("Size Run", PostedWhseShipmentLine_LT."Size Run");
            WarehouseEntry_LT.TestField(Size, PostedWhseShipmentLine_LT.Size);
            WarehouseEntry_LT.TestField(Colour, PostedWhseShipmentLine_LT.Colour);
            WarehouseEntry_LT.TestField("Item Category Code", PostedWhseShipmentLine_LT."Item Category Code");
            Item_LT.Get(PostedWhseShipmentLine_LT."Item No.");
            WarehouseEntry_LT.TestField("Vendor Item No.", Item_LT."Vendor Item No.");
            WarehouseEntry_LT.TestField("Item No. 2", Item_LT."No. 2");
        until SalesLine_LT.Next() = 0;
    end;

    // helpers

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // beterna SKe 07.06.2019
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindSet();
        REPEAT
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", WarehouseShipmentLine_LT.Quantity);
            WarehouseShipmentLine_LT.Modify();
        UNTIL WarehouseShipmentLine_LT.Next() = 0;
    end;

    local procedure ReleaseWarehouseDocument(DocumentNo_P: Code[20]): Code[20]
    var
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // beterna SKe 20.06.2019
        // WA freigeben
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.Validate("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        EXIT(WarehouseShipmentHeader_LT."No.");
    end;


    procedure PostWarehouseShipment(DocumentNo_P: Code[20]; CreateInvoice_P: Boolean)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // beterna SKe 20.06.2019
        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.Get(DocumentNo_P);
        WarehouseShipmentHeader_LT.Validate("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.Modify();
        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", DocumentNo_P);
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FindFirst();
        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.RUN(WarehouseShipmentLine_LT);  // FN Buchungsfunktion
    end;

    local procedure CreateAndPostItemJrnlWithLocationAndCost(EntryType: Option; ItemNo: Code[20]; ItemVariantCode_P: Code[10]; Qty: Decimal; Cost: Decimal; LocationCode: Code[10])
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        CreateItemJrnl(ItemJournalLine, EntryType, ItemNo, Qty);
        WITH ItemJournalLine DO BEGIN
            VALIDATE("Variant Code", ItemVariantCode_P);
            VALIDATE("Location Code", LocationCode);
            VALIDATE("Unit Cost", Cost);
            MODIFY(TRUE);
        END;
        LibraryInventory_GC.PostItemJournalLine(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name");
    end;

    local procedure CreateItemJrnl(var ItemJournalLine: Record "Item Journal Line"; EntryType: Option; ItemNo: Code[20]; Qty: Decimal)
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
    begin
        LibraryInventory_GC.SelectItemJournalTemplateName(ItemJournalTemplate, ItemJournalTemplate.Type::Item);
        LibraryInventory_GC.SelectItemJournalBatchName(ItemJournalBatch, ItemJournalTemplate.Type::Item, ItemJournalTemplate.Name);
        LibraryInventory_GC.CreateItemJournalLine(
          ItemJournalLine, ItemJournalBatch."Journal Template Name", ItemJournalBatch.Name, EntryType, ItemNo, Qty);
    end;


    procedure EnableFNWhseEntryPosting()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte FN Whse Buchung aktivieren
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := true;
        BEWarehouseSetup_LT.Modify();
    end;


    procedure DisableFNWhseEntryPosting()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte FN Whse Buchung aktivieren
        BEWarehouseSetup_LT.Get();
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := false;
        BEWarehouseSetup_LT.Modify();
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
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
        Assert_GC.AreNearlyEqual(
          Amount, SalesAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, ValueEntry.FIELDCAPTION("Sales Amount (Actual)"), Amount, ValueEntry.TABLECAPTION));
    end;

    // handler
    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
        ;
    end;

    local procedure Initialize()
    var
        FashionSetup_LT: Record "Fashion Setup";
        SalesHeader: Record "Sales Header";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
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
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();
        InitializeBeFashion_LC.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        InitializeBeFashion_LC.DisableUniqueBinCode();

        FashionSetup_LT.Get(); // #todo refactoring als fkt. in InitializeBeFashion_LC
        FashionSetup_LT."Complete Whse. Shipment" := false;
        FashionSetup_LT.Modify();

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

