codeunit 92020 "FN Transfer Customer"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Transfer Customer]
    end;

    var
        Assert_GC: Codeunit Assert;
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        isInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';

    [Test]
    procedure SalesOrderCreation()
    var
        SalesHeader_LT: Record "Sales Header";
        Customer_LT: Record Customer;
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer.
        Initialize();

        // [WHEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, false);

        // [THEN] Sales order and customer must have transfer customer setup & data.
        Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.");
        Customer_LT.TestField("Transfer Customer");
        Customer_LT.TestField("Transfer Cust. Location Code");
        SalesHeader_LT.TestField("Location Code");
        SalesHeader_LT.TestField("Transfer Customer");
        SalesHeader_LT.TestField("Transfer Cust. Location Code", Customer_LT."Transfer Cust. Location Code");
    end;

    [Test]
    procedure SalesOrderAsShip()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create and post sales order for transfer customer.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, false);

        // [WHEN] Post sales order.
        PostSalesOrder(SalesHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader_LT, SalesShipmentLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure SalesOrderAsTransfWithInvoiceCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        Initialize();

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [WHEN] Post sales order for transfer customer.
        PostSalesOrder(SalesHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine_LT);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader_LT, Location_LT);
        CheckPurchInvHeader(SalesHeader_LT, Location_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderAsTransfWithInvoiceCrMemo2()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use Qty. to ship = 1 instead of full quantity.
        Initialize();

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [WHEN] Post sales order with qty. to ship = 1
        LibrarySalesFN_GC.SetQtyToShip(SalesHeader_LT, 1);
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, true, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, 1);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine_LT);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader_LT, Location_LT);
        CheckPurchInvHeader(SalesHeader_LT, Location_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithWhseShipment()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer with whse. shipment. Post whse. shipment.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, false);

        // [GIVEN] Create warehouse shipment
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader_LT, SalesShipmentLine_LT);

        until SalesLine_LT.Next() = 0;

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithWhseShipmentAndWithInvoiceCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use warehouse shipment.
        Initialize();

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [GIVEN] Create warehouse shipment
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine_LT);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader_LT, Location_LT);
        CheckPurchInvHeader(SalesHeader_LT, Location_LT);

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithBins()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
        SalesLineCount_L: Integer;
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer with whse. shipment. Use bins.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, true);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLineCount_L := SalesLine_LT.Count;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.Count;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.Count;

        // [GIVEN] Create warehouse shipment
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader_LT, SalesShipmentLine_LT);

            // posted via cod5763
            CheckWhseEntryForSalesShipmentLine(SalesShipmentLine_LT);
        until SalesLine_LT.Next() = 0;

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader_LT);

        // 1 sales line posted as transfer = 2 ledger entries
        ItemLedgerEntry_LT.Reset();
        Assert_GC.AreEqual(ILECountBeforePosting_L + (SalesLineCount_L) * 2, ItemLedgerEntry_LT.Count, 'Abweichung in ILE');

        WarehouseEntry_LT.Reset();
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L, WarehouseEntry_LT.Count, 'Abweichung in WE');
    end;

    [Test]
    procedure SalesOrderAsShipPartDeliverySkipEmptyLines()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 23.06.2020
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Post a part delivery and use "Filter empty lines (Sales)" = true.
        // [SCENARIO] Check if sales lines with qty. to ship = 0 have been skipped in the sales shipment line.
        Initialize();
        SetFilterEmptyLines(true);

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, false);

        // [GIVEN] Set qty. to ship = 0 in all sales lines except the first one.
        LibrarySalesFN_GC.SetPartDeliveryOnSalesOrderLines(SalesHeader_LT);

        // [WHEN] Post sales order.
        Clear(LibrarySales_GC);
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, true, false);

        // [THEN] Sales shipment has been posted.
        LibrarySales_GC.FindFirstSalesLine(SalesLine_LT, SalesHeader_LT);
        CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

        CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

        // [THEN] Transfer item ledgers entries have been posted.
        CheckILEForSalesShipmentLine(SalesHeader_LT, SalesShipmentLine_LT);

        // [THEN] Sales shipment lines for sales lines with qty. to ship = 0 do not exist
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetFilter("Line No.", '>%1', 10000);
        SalesLine_LT.FindSet();
        repeat
            CheckIfSalesShipmentLineDoesNotExist(SalesLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure SalesOrderAsShipPartDelivery()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        // beterna SKe 23.06.2020
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Post a part delivery and use "Filter empty lines (Sales)" = false.
        // [SCENARIO] Check if sales lines with qty. to ship = 0 have not been skipped in the sales shipment line.
        Initialize();
        SetFilterEmptyLines(false);

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, false, false);

        // [GIVEN] Set qty. to ship = 0 in all sales lines except the first one.
        LibrarySalesFN_GC.SetPartDeliveryOnSalesOrderLines(SalesHeader_LT);

        // [WHEN] Post sales order.
        Clear(LibrarySales_GC);
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, true, false);

        // [THEN] Sales shipment has been posted.
        LibrarySales_GC.FindFirstSalesLine(SalesLine_LT, SalesHeader_LT);
        CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

        CheckSalesShipmentLine(SalesLine_LT, SalesShipmentLine_LT);

        // [THEN] Transfer item ledgers entries have been posted.
        CheckILEForSalesShipmentLine(SalesHeader_LT, SalesShipmentLine_LT);

        // [THEN] Sales shipment lines for sales lines with qty. to ship = 0 do exist
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetFilter("Line No.", '>%1', 10000);
        SalesLine_LT.FindSet();
        repeat
            CheckIfSalesShipmentLineExists(SalesLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Test]
    procedure SalesReturnOrderCreation()
    var
        SalesHeader_LT: Record "Sales Header";
        Customer_LT: Record Customer;
    begin
        // beterna SKe 10.06.2020
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer.
        Initialize();

        // [WHEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, false, false);

        // [THEN] Sales Order and Customer must have Transfer Customer setup & data.
        Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.");
        Customer_LT.TestField("Transfer Customer");
        Customer_LT.TestField("Transfer Cust. Location Code");
        SalesHeader_LT.TestField("Location Code");
        SalesHeader_LT.TestField("Transfer Customer");
        SalesHeader_LT.TestField("Transfer Cust. Location Code", Customer_LT."Transfer Cust. Location Code");
    end;

    [Test]
    procedure SalesRetOrderAsTransfWithInvoiceCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        Initialize();

        // [GIVEN] Create sales return order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        PostSalesReturnOrder(SalesHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine_LT);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader_LT, Location_LT);
        CheckPurchCrMemoHeader(SalesHeader_LT, Location_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderAsTransfWithInvoiceCrMemo2()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 18.06.2020
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use Qty. to receive = 1 instead of full quantity.
        Initialize();

        // [GIVEN] Create sales return order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        LibrarySalesFN_GC.SetReturnQtyToReceive(SalesHeader_LT, 1);
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, true, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, 1);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine_LT);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader_LT, Location_LT);
        CheckPurchCrMemoHeader(SalesHeader_LT, Location_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderWithWhseReceive()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer with whse. receipt. Post whse. receipt.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, false, false);

        // [GIVEN] Create warehouse receive
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromSalesReturnOrder(SalesHeader_LT);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForReturnReceiptLine(SalesHeader_LT, ReturnReceiptLine_LT, ReturnReceiptLine_LT.Quantity);
        until SalesLine_LT.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderWithWhseReceiveAndWithInvoiceCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use warehouse receipt.
        Initialize();

        // [GIVEN] Create sales return order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, true, false);
        Location_LT.Get(SalesHeader_LT."Transfer Cust. Location Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location_LT, SalesHeader_LT."Sell-to Customer No.", LibraryPurchase_GC.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        PostSalesReturnOrder(SalesHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine_LT);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine_LT);
        until SalesLine_LT.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader_LT, Location_LT);
        CheckPurchCrMemoHeader(SalesHeader_LT, Location_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderWithBins()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order for transfer customer with whse. receive. Use Bins.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, false, true);

        // [GIVEN] Create warehouse receive
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromSalesReturnOrder(SalesHeader_LT);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForReturnReceiptLine(SalesHeader_LT, ReturnReceiptLine_LT, ReturnReceiptLine_LT.Quantity);

            // posted via cod5760
            CheckWhseEntryForReturnReceiptLine(ReturnReceiptLine_LT);

        until SalesLine_LT.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderWithoutInventory()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales return order that contains a higher quantity than there is inventory on the transfer customer location.
        // [SCENARIO] The difference between defined quantity and inventory should be posted via positive/negative adjustments instead of a regular transfer posting.
        Initialize();

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader_LT, false, false);

        // [GIVEN] Double the quantity so there is a higher quantity defined as there is inventory
        MultiplyQtyInSalesDocument(SalesHeader_LT, 2);

        // [GIVEN] Create warehouse receive
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseReceiptFromSalesReturnOrder(SalesHeader_LT);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader_LT."No.", 0, false);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine_LT, SalesLine_LT.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine_LT, ReturnReceiptLine_LT);

            // [THEN] Transfer item ledgers entries have been posted for half the quantity.
            CheckILEForReturnReceiptLine(SalesHeader_LT, ReturnReceiptLine_LT, ReturnReceiptLine_LT.Quantity / 2);

            // [THEN] Positive and negative adjustments  have been posted for second half of the quantity.
            // transfer-from - negative adjustment
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", ReturnReceiptLine_LT."Document No.");
            ItemLedgerEntry_LT.SetRange("Item No.", ReturnReceiptLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", ReturnReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_LT."Transfer Cust. Location Code");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::"Negative Adjmt.");
            ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
            ItemLedgerEntry_LT.CalcSums(Quantity);

            Assert_GC.AreEqual((ReturnReceiptLine_LT.Quantity / 2) * (-1), ItemLedgerEntry_LT.Quantity, StrSubstNo(FieldErr, ReturnReceiptLine_LT.TableCaption,
                ItemLedgerEntry_LT.TableCaption));

            // transfer-to (receipt) - positive adjustment
            ItemLedgerEntry_LT.Reset();
            ItemLedgerEntry_LT.SetRange("Document No.", ReturnReceiptLine_LT."Document No.");
            ItemLedgerEntry_LT.SetRange("Item No.", ReturnReceiptLine_LT."No.");
            ItemLedgerEntry_LT.SetRange("Variant Code", ReturnReceiptLine_LT."Variant Code");
            ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_LT."Location Code");
            ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::"Positive Adjmt.");
            ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.SetRange("Order Line No.", SalesLine_LT."Line No.");
            ItemLedgerEntry_LT.CalcSums(Quantity);

            Assert_GC.AreEqual((ReturnReceiptLine_LT.Quantity / 2), ItemLedgerEntry_LT.Quantity, StrSubstNo(FieldErr, ReturnReceiptLine_LT.TableCaption,
                ItemLedgerEntry_LT.TableCaption));
        until SalesLine_LT.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader_LT);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    local procedure CreateAndPostItemJrnlWithLocationAndCost(EntryType: Option; ItemNo: Code[20]; ItemVariantCode_P: Code[10]; Qty: Decimal; Cost: Decimal; LocationCode: Code[10])
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        CreateItemJrnl(ItemJournalLine, EntryType, ItemNo, Qty);
        with ItemJournalLine do begin
            Validate("Variant Code", ItemVariantCode_P);
            Validate("Location Code", LocationCode);
            Validate("Unit Cost", Cost);
            Modify(true);
        end;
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

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // beterna SKe 07.06.2019
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        if LineNo_P > 0 then
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", WarehouseShipmentLine_LT.Quantity);
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;
    end;

    local procedure ReleaseWarehouseDocument(DocumentNo_P: Code[20]): Code[20]
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ShippingAgent_LT: Record "Shipping Agent";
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

        exit(WarehouseShipmentHeader_LT."No.");
    end;

    local procedure ShipWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // beterna SKe 20.06.2019
        // WA buchen
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        if LineNo_P > 0 then
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.Validate("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.Run(WarehouseShipmentLine_LT);
    end;

    local procedure ReceiveWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WhsePostReceiptFN_LC: Codeunit "Whse.-Post Receipt FN";
    begin
        // beterna SKe 20.06.2019
        // WE buchen
        WarehouseReceiptLine_LT.SetRange("Source No.", DocumentNo_P);
        if LineNo_P > 0 then
            WarehouseReceiptLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseReceiptLine_LT.FindFirst();

        WhsePostReceiptFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostReceiptFN_LC.Run(WarehouseReceiptLine_LT);
    end;

    [Normal]
    local procedure TestIfBufferIsEmpty()
    var
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        TransferCustomerBuffer_LC: Codeunit "Transfer Customer Buffer";
        HeaderCreated_L: Boolean;
        InvoiceLineNo_L: Integer;
        BufferNotEmptyErr: Label 'Posting Buffer not empty';
    begin
        HeaderCreated_L := false;
        InvoiceLineNo_L := 0;
        TransferCustomerBuffer_LC.GetHeaderCreated(HeaderCreated_L);
        TransferCustomerBuffer_LC.GetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_LT);
        TransferCustomerBuffer_LC.GetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_LT);
        TransferCustomerBuffer_LC.GetInvoiceLineNo(InvoiceLineNo_L);
        if not HeaderCreated_L = false then
            Error(BufferNotEmptyErr);
        if PostAsInvoiceSalesHeader_LT."No." <> '' then
            Error(BufferNotEmptyErr);
        if PostAsInvoicePurchHeader_LT."No." <> '' then
            Error(BufferNotEmptyErr);
        if InvoiceLineNo_L <> 0 then
            Error(BufferNotEmptyErr);
    end;

    [Normal]
    local procedure CheckSalesInvoiceHeader(SalesHeader_PT: Record "Sales Header"; Location_PT: Record Location)
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader_LT.Reset();
        SalesInvoiceHeader_LT.SetRange("Source Type", DATABASE::"Sales Header");
        SalesInvoiceHeader_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        SalesInvoiceHeader_LT.SetRange("Source No.", SalesHeader_PT."No.");
        SalesInvoiceHeader_LT.FindFirst();
        SalesInvoiceHeader_LT.TestField("Location Code", SalesHeader_PT."Location Code"); // Sales: location of sales order
        SalesInvoiceHeader_LT.TestField("Sell-to Customer No.", Location_PT."Sell-to Customer No.");
        SalesInvoiceHeader_LT.TestField("Sell-to Customer No.", Location_PT."Sell-to Customer No.");
        SalesInvoiceHeader_LT.TestField("Your Reference", SalesHeader_PT."No.");
        SalesInvoiceHeader_LT.TestField("Order Date", SalesHeader_PT."Posting Date");
        SalesInvoiceHeader_LT.TestField("Posting Date", SalesHeader_PT."Posting Date");
        SalesInvoiceHeader_LT.TestField("Shipment Date", SalesHeader_PT."Shipment Date");
        SalesInvoiceHeader_LT.TestField("Currency Code", SalesHeader_PT."Currency Code");
        SalesInvoiceHeader_LT.TestField("Location Code", SalesHeader_PT."Location Code");
        SalesInvoiceHeader_LT.TestField("Ship-to Code", '');
        SalesInvoiceHeader_LT.TestField("Ship-to Name", SalesHeader_PT."Ship-to Name");
        SalesInvoiceHeader_LT.TestField("Ship-to Name 2", SalesHeader_PT."Ship-to Name 2");
        SalesInvoiceHeader_LT.TestField("Ship-to Address", SalesHeader_PT."Ship-to Address");
        SalesInvoiceHeader_LT.TestField("Ship-to Address 2", SalesHeader_PT."Ship-to Address 2");
        SalesInvoiceHeader_LT.TestField("Ship-to City", SalesHeader_PT."Ship-to City");
        SalesInvoiceHeader_LT.TestField("Ship-to Contact", SalesHeader_PT."Ship-to Contact");
        SalesInvoiceHeader_LT.TestField("Ship-to Post Code", SalesHeader_PT."Ship-to Post Code");
        SalesInvoiceHeader_LT.TestField("Ship-to County", SalesHeader_PT."Ship-to County");
        SalesInvoiceHeader_LT.TestField("Ship-to Country/Region Code", SalesHeader_PT."Ship-to Country/Region Code");
        SalesInvoiceHeader_LT.TestField("Source Type", DATABASE::"Sales Header");
        SalesInvoiceHeader_LT.TestField("Source Subtype", SalesHeader_PT."Document Type");
        SalesInvoiceHeader_LT.TestField("Source No.", SalesHeader_PT."No.");
    end;

    [Normal]
    local procedure CheckPurchInvHeader(SalesHeader_PT: Record "Sales Header"; Location_PT: Record Location)
    var
        PurchInvHeader_LT: Record "Purch. Inv. Header";
    begin
        PurchInvHeader_LT.Reset();
        PurchInvHeader_LT.SetRange("Source Type", DATABASE::"Sales Header");
        PurchInvHeader_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        PurchInvHeader_LT.SetRange("Source No.", SalesHeader_PT."No.");
        PurchInvHeader_LT.FindFirst();
        PurchInvHeader_LT.TestField("Location Code", Location_PT.Code); // Purchase: transfer location
        PurchInvHeader_LT.TestField("Buy-from Vendor No.", Location_PT."Buy-from Vendor No.");
        PurchInvHeader_LT.TestField("Buy-from Vendor No.", Location_PT."Buy-from Vendor No.");
        PurchInvHeader_LT.TestField("Your Reference", SalesHeader_PT."No.");
        PurchInvHeader_LT.TestField("Order Date", SalesHeader_PT."Posting Date");
        PurchInvHeader_LT.TestField("Posting Date", SalesHeader_PT."Posting Date");
        PurchInvHeader_LT.TestField("Document Date", SalesHeader_PT."Posting Date");
        PurchInvHeader_LT.TestField("Expected Receipt Date", SalesHeader_PT."Shipment Date");
        PurchInvHeader_LT.TestField("Currency Code", SalesHeader_PT."Currency Code");
        PurchInvHeader_LT.TestField("Location Code", SalesHeader_PT."Transfer Cust. Location Code");
        PurchInvHeader_LT.TestField("Source Type", DATABASE::"Sales Header");
        PurchInvHeader_LT.TestField("Source Subtype", SalesHeader_PT."Document Type");
        PurchInvHeader_LT.TestField("Source No.", SalesHeader_PT."No.");
    end;

    [Normal]
    local procedure CheckSalesShipmentLine(SalesLine_PT: Record "Sales Line"; var SalesShipmentLine_PT: Record "Sales Shipment Line")
    begin
        SalesShipmentLine_PT.Reset();
        SalesShipmentLine_PT.SetRange("Order No.", SalesLine_PT."Document No.");
        SalesShipmentLine_PT.SetRange("Order Line No.", SalesLine_PT."Line No.");
        SalesShipmentLine_PT.FindLast();
        SalesShipmentLine_PT.TestField(Quantity, SalesLine_PT."Quantity Shipped");
        SalesShipmentLine_PT.TestField("Quantity Invoiced", SalesLine_PT."Quantity Invoiced");
        SalesShipmentLine_PT.TestField("No.", SalesLine_PT."No.");
        SalesShipmentLine_PT.TestField("Variant Code", SalesLine_PT."Variant Code");
    end;

    [Normal]
    local procedure CheckILEForSalesShipmentLine(SalesHeader_PT: Record "Sales Header"; var SalesShipmentLine_PT: Record "Sales Shipment Line")
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // transfer-from
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetRange("Document No.", SalesShipmentLine_PT."Document No.");
        ItemLedgerEntry_LT.SetRange("Item No.", SalesShipmentLine_PT."No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", SalesShipmentLine_PT."Variant Code");
        ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_PT."Location Code");
        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
        ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_PT."No.");
        ItemLedgerEntry_LT.CalcSums(Quantity);

        Assert_GC.AreEqual(SalesShipmentLine_PT.Quantity, Abs(ItemLedgerEntry_LT.Quantity), StrSubstNo(FieldErr, SalesShipmentLine_PT.TableCaption,
            ItemLedgerEntry_LT.TableCaption));

        // transfer-to
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetRange("Document No.", SalesShipmentLine_PT."Document No.");
        ItemLedgerEntry_LT.SetRange("Item No.", SalesShipmentLine_PT."No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", SalesShipmentLine_PT."Variant Code");
        ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_PT."Transfer Cust. Location Code");
        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
        ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_PT."No.");
        ItemLedgerEntry_LT.CalcSums(Quantity);

        Assert_GC.AreEqual(SalesShipmentLine_PT.Quantity, ItemLedgerEntry_LT.Quantity, StrSubstNo(FieldErr, SalesShipmentLine_PT.TableCaption,
            ItemLedgerEntry_LT.TableCaption));
    end;

    [Normal]
    local procedure CheckPostedSalesLine(SalesLine_PT: Record "Sales Line"; QtyToCheck_P: Decimal)
    begin
        SalesLine_PT.TestField("Quantity Invoiced", QtyToCheck_P);
        if SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Order then
            SalesLine_PT.TestField("Quantity Shipped", QtyToCheck_P);
        if SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Return Order" then
            SalesLine_PT.TestField("Return Qty. Received", QtyToCheck_P);
    end;

    [Normal]
    local procedure PostSalesOrder(var SalesHeader_PT: Record "Sales Header")
    begin
        LibrarySalesFN_GC.InitQtyToShipInSalesOrder(SalesHeader_PT);
        Clear(LibrarySales_GC);
        LibrarySales_GC.PostSalesDocument(SalesHeader_PT, true, false);
    end;

    [Normal]
    local procedure PostSalesReturnOrder(var SalesHeader_PT: Record "Sales Header")
    begin
        LibrarySalesFN_GC.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader_PT);
        Clear(LibrarySales_GC);
        LibrarySales_GC.PostSalesDocument(SalesHeader_PT, true, false);
    end;

    [Normal]
    local procedure CheckWhseShipmentHasBeenPosted(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        WarehouseShipmentHeader_LT.Reset();
        WarehouseShipmentHeader_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
        WarehouseShipmentHeader_LT.SetRange("Source No.", SalesHeader_PT."No.");
        Assert_GC.RecordIsEmpty(WarehouseShipmentHeader_LT);

        PostedWhseShipmentHeader_LT.Reset();
        PostedWhseShipmentHeader_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
        PostedWhseShipmentHeader_LT.SetRange("Source No.", SalesHeader_PT."No.");
        Assert_GC.RecordIsNotEmpty(PostedWhseShipmentHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Reset();
            WarehouseShipmentLine_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
            WarehouseShipmentLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
            WarehouseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsEmpty(WarehouseShipmentLine_LT);

            PostedWhseShipmentLine_LT.Reset();
            PostedWhseShipmentLine_LT.SetRange("Source Document", PostedWhseShipmentLine_LT."Source Document"::"Sales Order");
            PostedWhseShipmentLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
            PostedWhseShipmentLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsNotEmpty(PostedWhseShipmentLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Normal]
    local procedure CheckSalesInvoiceLine(SalesLine_PT: Record "Sales Line")
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        SalesInvoiceLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        SalesInvoiceLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        SalesInvoiceLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        SalesInvoiceLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        SalesInvoiceLine_LT.FindFirst();
        SalesInvoiceLine_LT.TestField("No.", SalesLine_PT."No.");
        SalesInvoiceLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
        SalesInvoiceLine_LT.TestField(Quantity, SalesLine_PT."Quantity Shipped");
        SalesInvoiceLine_LT.TestField(Quantity, SalesLine_PT."Quantity Invoiced");

        // Sales shipment line from posted invoice must exist
        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        SalesShipmentLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        SalesShipmentLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        SalesShipmentLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        SalesShipmentLine_LT.FindLast();
        SalesShipmentLine_LT.TestField(Quantity, SalesLine_PT."Quantity Shipped");
        SalesShipmentLine_LT.TestField("Quantity Invoiced", SalesLine_PT."Quantity Invoiced");
        SalesShipmentLine_LT.TestField("No.", SalesLine_PT."No.");
        SalesShipmentLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
    end;

    [Normal]
    local procedure CheckPurchInvoiceLine(SalesLine_PT: Record "Sales Line")
    var
        PurchInvLine_LT: Record "Purch. Inv. Line";
    begin
        PurchInvLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        PurchInvLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        PurchInvLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        PurchInvLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        PurchInvLine_LT.FindFirst();
        PurchInvLine_LT.TestField("No.", SalesLine_PT."No.");
        PurchInvLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
        PurchInvLine_LT.TestField(Quantity, SalesLine_PT."Quantity Shipped");
        PurchInvLine_LT.TestField(Quantity, SalesLine_PT."Quantity Invoiced");
        PurchInvLine_LT.TestField("Source Type", DATABASE::"Sales Line");
        PurchInvLine_LT.TestField("Source Subtype", SalesLine_PT."Document Type");
        PurchInvLine_LT.TestField("Source No.", SalesLine_PT."Document No.");
        PurchInvLine_LT.TestField("Source Line No.", SalesLine_PT."Line No.");
    end;

    [Normal]
    local procedure SetupLocationForTransferwithInvoiceCrMemo(var Location_PT: Record Location; CustomerNo_P: Code[20]; VendorNo_P: Code[20])
    begin
        Location_PT.Validate("Buy-from Vendor No.", VendorNo_P);
        Location_PT.Validate("Sell-to Customer No.", CustomerNo_P);
        Location_PT."Transfer with Invoice/Cr. Memo" := true;
        Location_PT.Modify();
    end;

    [Normal]
    local procedure CheckWhseEntryForSalesShipmentLine(SalesShipmentLine_PT: Record "Sales Shipment Line")
    var
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Reference No.", SalesShipmentLine_PT."Document No.");
        WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
        WarehouseEntry_LT.SetRange("Source No.", SalesShipmentLine_PT."Order No.");
        WarehouseEntry_LT.SetRange("Source Line No.", SalesShipmentLine_PT."Order Line No.");
        WarehouseEntry_LT.SetRange("Bin Code", SalesShipmentLine_PT."Bin Code");
        WarehouseEntry_LT.SetRange("Item No.", SalesShipmentLine_PT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", SalesShipmentLine_PT."Variant Code");
        WarehouseEntry_LT.SetRange(Quantity, SalesShipmentLine_PT.Quantity * (-1)); // Sale is negative
        Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
    end;

    [Normal]
    local procedure CheckReturnReceiptLine(SalesLine_PT: Record "Sales Line"; var ReturnReceiptLine_PT: Record "Return Receipt Line")
    begin
        ReturnReceiptLine_PT.Reset();
        ReturnReceiptLine_PT.SetRange("Return Order No.", SalesLine_PT."Document No.");
        ReturnReceiptLine_PT.SetRange("Return Order Line No.", SalesLine_PT."Line No.");
        ReturnReceiptLine_PT.FindLast();
        ReturnReceiptLine_PT.TestField("No.", SalesLine_PT."No.");
        ReturnReceiptLine_PT.TestField("Variant Code", SalesLine_PT."Variant Code");
        ReturnReceiptLine_PT.TestField(Quantity, SalesLine_PT."Return Qty. Received");
        ReturnReceiptLine_PT.TestField("Quantity Invoiced", SalesLine_PT."Quantity Invoiced");
    end;

    [Normal]
    local procedure CheckSalesCrMemoHeader(SalesHeader_PT: Record "Sales Header"; Location_PT: Record Location)
    var
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
    begin
        SalesCrMemoHeader_LT.Reset();
        SalesCrMemoHeader_LT.SetRange("Source Type", DATABASE::"Sales Header");
        SalesCrMemoHeader_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        SalesCrMemoHeader_LT.SetRange("Source No.", SalesHeader_PT."No.");
        SalesCrMemoHeader_LT.FindFirst();
        SalesCrMemoHeader_LT.TestField("Location Code", SalesHeader_PT."Location Code"); // Sales: location of sales order
        SalesCrMemoHeader_LT.TestField("Sell-to Customer No.", Location_PT."Sell-to Customer No.");
        SalesCrMemoHeader_LT.TestField("Sell-to Customer No.", Location_PT."Sell-to Customer No.");
        //SalesCrMemoHeader_LT.TESTFIELD("Your Reference", SalesHeader_LT."No.");
        SalesCrMemoHeader_LT.TestField("Posting Date", SalesHeader_PT."Posting Date");
        SalesCrMemoHeader_LT.TestField("Shipment Date", SalesHeader_PT."Shipment Date");
        SalesCrMemoHeader_LT.TestField("Currency Code", SalesHeader_PT."Currency Code");
        SalesCrMemoHeader_LT.TestField("Location Code", SalesHeader_PT."Location Code");
        SalesCrMemoHeader_LT.TestField("Ship-to Code", '');
        SalesCrMemoHeader_LT.TestField("Ship-to Name", SalesHeader_PT."Ship-to Name");
        SalesCrMemoHeader_LT.TestField("Ship-to Name 2", SalesHeader_PT."Ship-to Name 2");
        SalesCrMemoHeader_LT.TestField("Ship-to Address", SalesHeader_PT."Ship-to Address");
        SalesCrMemoHeader_LT.TestField("Ship-to Address 2", SalesHeader_PT."Ship-to Address 2");
        SalesCrMemoHeader_LT.TestField("Ship-to City", SalesHeader_PT."Ship-to City");
        SalesCrMemoHeader_LT.TestField("Ship-to Contact", SalesHeader_PT."Ship-to Contact");
        SalesCrMemoHeader_LT.TestField("Ship-to Post Code", SalesHeader_PT."Ship-to Post Code");
        SalesCrMemoHeader_LT.TestField("Ship-to County", SalesHeader_PT."Ship-to County");
        SalesCrMemoHeader_LT.TestField("Ship-to Country/Region Code", SalesHeader_PT."Ship-to Country/Region Code");
    end;

    [Normal]
    local procedure CheckPurchCrMemoHeader(SalesHeader_PT: Record "Sales Header"; Location_PT: Record Location)
    var
        PurchCrMemoHdr_LT: Record "Purch. Cr. Memo Hdr.";
    begin
        PurchCrMemoHdr_LT.Reset();
        PurchCrMemoHdr_LT.SetRange("Source Type", DATABASE::"Sales Header");
        PurchCrMemoHdr_LT.SetRange("Source Subtype", SalesHeader_PT."Document Type");
        PurchCrMemoHdr_LT.SetRange("Source No.", SalesHeader_PT."No.");
        PurchCrMemoHdr_LT.FindFirst();
        PurchCrMemoHdr_LT.TestField("Location Code", Location_PT.Code); // Purchase: transfer location
        PurchCrMemoHdr_LT.TestField("Buy-from Vendor No.", Location_PT."Buy-from Vendor No.");
        PurchCrMemoHdr_LT.TestField("Buy-from Vendor No.", Location_PT."Buy-from Vendor No.");
        //PurchCrMemoHdr_LT.TESTFIELD("Your Reference", SalesHeader_LT."No.");
        PurchCrMemoHdr_LT.TestField("Posting Date", SalesHeader_PT."Posting Date");
        PurchCrMemoHdr_LT.TestField("Document Date", PurchCrMemoHdr_LT."Posting Date");
        PurchCrMemoHdr_LT.TestField("Expected Receipt Date", SalesHeader_PT."Shipment Date");
        PurchCrMemoHdr_LT.TestField("Currency Code", SalesHeader_PT."Currency Code");
        PurchCrMemoHdr_LT.TestField("Location Code", SalesHeader_PT."Transfer Cust. Location Code");
    end;

    [Normal]
    local procedure CheckSalesCrMemoLine(SalesLine_PT: Record "Sales Line")
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        SalesCrMemoLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        SalesCrMemoLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        SalesCrMemoLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        SalesCrMemoLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        SalesCrMemoLine_LT.FindFirst();
        SalesCrMemoLine_LT.TestField("No.", SalesLine_PT."No.");
        SalesCrMemoLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
        SalesCrMemoLine_LT.TestField(Quantity, SalesLine_PT."Return Qty. Received");
        SalesCrMemoLine_LT.TestField(Quantity, SalesLine_PT."Quantity Invoiced");

        // Return receipt line from sales credit memo.
        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        ReturnReceiptLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        ReturnReceiptLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        ReturnReceiptLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        ReturnReceiptLine_LT.FindFirst();
        ReturnReceiptLine_LT.TestField("No.", SalesLine_PT."No.");
        ReturnReceiptLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
        ReturnReceiptLine_LT.TestField(Quantity, SalesLine_PT."Return Qty. Received");
        ReturnReceiptLine_LT.TestField(Quantity, SalesLine_PT."Quantity Invoiced");
    end;

    [Normal]
    local procedure CheckPurchCrMemoLine(SalesLine_PT: Record "Sales Line")
    var
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
    begin
        PurchCrMemoLine_LT.Reset();
        PurchCrMemoLine_LT.SetRange("Source Type", DATABASE::"Sales Line");
        PurchCrMemoLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        PurchCrMemoLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        PurchCrMemoLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        PurchCrMemoLine_LT.FindFirst();
        PurchCrMemoLine_LT.TestField("No.", SalesLine_PT."No.");
        PurchCrMemoLine_LT.TestField("Variant Code", SalesLine_PT."Variant Code");
        PurchCrMemoLine_LT.TestField(Quantity, SalesLine_PT."Return Qty. Received");
        PurchCrMemoLine_LT.TestField(Quantity, SalesLine_PT."Quantity Invoiced");
    end;

    [Normal]
    local procedure CheckILEForReturnReceiptLine(SalesHeader_PT: Record "Sales Header"; ReturnReceiptLine_PT: Record "Return Receipt Line"; QtyToCheck_P: Decimal)
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // transfer-from
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetRange("Document No.", ReturnReceiptLine_PT."Document No.");
        ItemLedgerEntry_LT.SetRange("Item No.", ReturnReceiptLine_PT."No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", ReturnReceiptLine_PT."Variant Code");
        ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_PT."Location Code");
        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
        ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_PT."No.");
        ItemLedgerEntry_LT.CalcSums(Quantity);

        Assert_GC.AreEqual(QtyToCheck_P, Abs(ItemLedgerEntry_LT.Quantity), StrSubstNo(FieldErr, ReturnReceiptLine_PT.TableCaption,
            ItemLedgerEntry_LT.TableCaption));

        // transfer-to (receipt)
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetRange("Document No.", ReturnReceiptLine_PT."Document No.");
        ItemLedgerEntry_LT.SetRange("Item No.", ReturnReceiptLine_PT."No.");
        ItemLedgerEntry_LT.SetRange("Variant Code", ReturnReceiptLine_PT."Variant Code");
        ItemLedgerEntry_LT.SetRange("Location Code", SalesHeader_PT."Transfer Cust. Location Code");
        ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
        ItemLedgerEntry_LT.SetRange("Order No.", SalesHeader_PT."No.");
        ItemLedgerEntry_LT.CalcSums(Quantity);

        Assert_GC.AreEqual(QtyToCheck_P, ItemLedgerEntry_LT.Quantity * (-1), StrSubstNo(FieldErr, ReturnReceiptLine_PT.TableCaption,
            ItemLedgerEntry_LT.TableCaption));
    end;

    [Normal]
    local procedure CheckWhseEntryForReturnReceiptLine(ReturnReceiptLine_PT: Record "Return Receipt Line")
    var
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetRange("Reference No.", ReturnReceiptLine_PT."Document No.");
        WarehouseEntry_LT.SetRange("Source Document", WarehouseEntry_LT."Source Document"::"S. Return Order");
        WarehouseEntry_LT.SetRange("Source No.", ReturnReceiptLine_PT."Return Order No.");
        WarehouseEntry_LT.SetRange("Source Line No.", ReturnReceiptLine_PT."Return Order Line No.");
        WarehouseEntry_LT.SetRange("Bin Code", ReturnReceiptLine_PT."Bin Code");
        WarehouseEntry_LT.SetRange("Item No.", ReturnReceiptLine_PT."No.");
        WarehouseEntry_LT.SetRange("Variant Code", ReturnReceiptLine_PT."Variant Code");
        // WarehouseEntry_LT.SETRANGE(Quantity, ReceiptLine_PT.Quantity); #todo
        Assert_GC.RecordIsNotEmpty(WarehouseEntry_LT);
    end;

    [Normal]
    local procedure CheckWhseReceiptHasBeenPosted(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
    begin
        // WarehouseReceiptHeader_LT.Reset();
        // WarehouseReceiptHeader_LT.SETRANGE("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Return Order");
        // WarehouseReceiptHeader_LT.SETRANGE("Source No.", SalesHeader_PT."No.");
        // Assert_GC.RecordIsEmpty(WarehouseReceiptHeader_LT);
        //
        // PostedWhseReceiptHeader_LT.Reset();
        // PostedWhseReceiptHeader_LT.SETRANGE("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Return Order");
        // PostedWhseReceiptHeader_LT.SETRANGE("Source No.", SalesHeader_PT."No.");
        // Assert_GC.RecordIsNotEmpty(PostedWhseReceiptHeader_LT);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Sales Return Order");
            WarehouseReceiptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
            WarehouseReceiptLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsEmpty(WarehouseReceiptLine_LT);

            PostedWhseReceiptLine_LT.Reset();
            PostedWhseReceiptLine_LT.SetRange("Source Document", WarehouseReceiptLine_LT."Source Document"::"Sales Return Order");
            PostedWhseReceiptLine_LT.SetRange("Source No.", SalesHeader_PT."No.");
            PostedWhseReceiptLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
            Assert_GC.RecordIsNotEmpty(PostedWhseReceiptLine_LT);
        until SalesLine_LT.Next() = 0;
    end;

    [Normal]
    procedure SetFilterEmptyLines(FilterEmptyLines_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        FashionSetup_LT.Get();
        FashionSetup_LT."Filter empty lines (Sales)" := FilterEmptyLines_P;
        FashionSetup_LT.Modify();
    end;

    [Normal]
    procedure MultiplyQtyInSalesDocument(var SalesHeader_PT: Record "Sales Header"; Factor_P: Integer)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity * Factor_P);
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    [Normal]
    procedure CheckIfSalesShipmentLineExists(SalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Order No.", SalesLine_PT."Document No.");
        SalesShipmentLine_LT.SetRange("Order Line No.", SalesLine_PT."Line No.");
        Assert_GC.RecordIsNotEmpty(SalesShipmentLine_LT);
    end;

    [Normal]
    procedure CheckIfSalesShipmentLineDoesNotExist(SalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Order No.", SalesLine_PT."Document No.");
        SalesShipmentLine_LT.SetRange("Order Line No.", SalesLine_PT."Line No.");
        Assert_GC.RecordIsEmpty(SalesShipmentLine_LT);
    end;

    local procedure Initialize()
    var
        FashionSetup_LT: Record "Fashion Setup";
        SalesHeader: Record "Sales Header";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Shipment" := false;
        FashionSetup_LT."Init. Whse. Qty. to Ship" := false;
        FashionSetup_LT."Filter empty lines (Sales)" := false;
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
        isInitialized := true;
        Commit();
    end;

}

