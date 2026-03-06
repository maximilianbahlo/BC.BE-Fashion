namespace BeTerna.Fashion.Test.Sales;

using Microsoft.Warehouse.Setup;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Customer;
using Microsoft.Sales.History;
using Microsoft.Inventory.Ledger;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Document;
using Microsoft.Foundation.Shipping;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Warehouse.History;
using Microsoft.Pricing.Calculation;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
// [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [transfer-customer]
codeunit 92020 "Transfer Customer ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        Assert: Codeunit Assert;
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit "PurchaseScenario";
        WarehouseHelper: Codeunit "WarehouseHelper";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        DefaultTransferShipmentLocationCode: Code[10];
        isInitialized: Boolean;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';

    trigger OnRun()
    begin
    end;

    [Test]
    procedure SalesOrderCreation()
    var
        SalesHeader: Record "Sales Header";
        Customer: Record Customer;
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer.
        Initialize();

        // [WHEN] Create sales order.
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, false, Location);

        // [THEN] Sales order and customer must have transfer customer setup & data.
        Customer.Get(SalesHeader."Sell-to Customer No.");
        Customer.TestField("BET FN Transfer Customer");
        Customer.TestField("BET FN Transfer Cust Loc Code");
        SalesHeader.TestField("Location Code");
        SalesHeader.TestField("BET FN Transfer Customer");
        SalesHeader.TestField("BET FN Transfer Cust Loc Code", Customer."BET FN Transfer Cust Loc Code");
    end;

    [Test]
    procedure SalesOrderAsShip()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create and post sales order for transfer customer.
        Initialize();

        // [GIVEN] Create sales order
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, false, Location);

        // [WHEN] Post sales order.
        PostSalesOrder(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader, SalesShipmentLine);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure SalesOrderAsTransfWithInvoiceCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, true, Location);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [WHEN] Post sales order for transfer customer.
        PostSalesOrder(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader, Location);
        CheckPurchInvHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderAsTransfWithInvoiceCrMemo2()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use Qty. to ship = 1 instead of full quantity.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, true, Location);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [WHEN] Post sales order with qty. to ship = 1
        SalesScenario.SetQtyToShip(SalesHeader, 1);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, 1);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader, Location);
        CheckPurchInvHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithWhseShipment()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer with whse. shipment. Post whse. shipment.
        Initialize();

        // [GIVEN] Create sales order
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, false, Location);

        // [GIVEN] Create warehouse shipment
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader, SalesShipmentLine);

        until SalesLine.Next() = 0;

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithWhseShipmentAndWithInvoiceCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use warehouse shipment.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, true, Location);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [GIVEN] Create warehouse shipment
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader, Location);
        CheckPurchInvHeader(SalesHeader, Location);

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesOrderWithBins()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        Location: Record Location;
        SalesLineCount: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales order for transfer customer with whse. shipment. Use bins.
        Initialize();

        // [GIVEN] Create sales order
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, false, Location);

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLineCount := SalesLine.Count;

        WhseEntryCountBeforePosting := WarehouseEntry.Count;
        ILECountBeforePosting := ItemLedgerEntry.Count;

        // [GIVEN] Create warehouse shipment
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment has been posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForSalesShipmentLine(SalesHeader, SalesShipmentLine);

            // posted via cod5763
            CheckWhseEntryForSalesShipmentLine(SalesShipmentLine);
        until SalesLine.Next() = 0;

        // [THEN] Warehouse Shipment has been posted.
        CheckWhseShipmentHasBeenPosted(SalesHeader);

        // 1 sales line posted as transfer = 2 ledger entries
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + (SalesLineCount) * 2, ItemLedgerEntry.Count, 'Abweichung in ILE');

        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.Count, 'Abweichung in WE');
    end;

    [Test]
    procedure SalesOrderAsShipPartDeliverySkipEmptyLines()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Post a part delivery and use "Filter empty lines (Sales)" = true.
        // [SCENARIO] Check if sales lines with qty. to ship = 0 have been skipped in the sales shipment line.
        Initialize();
        SetFilterEmptyLines(true);

        // [GIVEN] Create sales order
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSalesOrderTransferCustomer_FN(SalesHeader, false, Location, 2);

        // [GIVEN] Set qty. to ship = 0 in all sales lines except the first one.
        SalesScenario.SetPartDeliveryOnSalesOrderLines(SalesHeader);

        // [WHEN] Post sales order.
        Clear(LibrarySales);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Sales shipment has been posted.
        LibrarySales.FindFirstSalesLine(SalesLine, SalesHeader);
        CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

        CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

        // [THEN] Transfer item ledgers entries have been posted.
        CheckILEForSalesShipmentLine(SalesHeader, SalesShipmentLine);

        // [THEN] Sales shipment lines for sales lines with qty. to ship = 0 do not exist
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Line No.", '>%1', 10000);
        SalesLine.FindSet();
        repeat
            CheckIfSalesShipmentLineDoesNotExist(SalesLine);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure SalesOrderAsShipPartDelivery()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Post a part delivery and use "Filter empty lines (Sales)" = false.
        // [SCENARIO] Check if sales lines with qty. to ship = 0 have not been skipped in the sales shipment line.
        Initialize();
        SetFilterEmptyLines(false);

        // [GIVEN] Create sales order
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSalesOrderTransferCustomer_FN(SalesHeader, false, Location, 2);

        // [GIVEN] Set qty. to ship = 0 in all sales lines except the first one.
        SalesScenario.SetPartDeliveryOnSalesOrderLines(SalesHeader);

        // [WHEN] Post sales order.
        Clear(LibrarySales);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Sales shipment has been posted.
        LibrarySales.FindFirstSalesLine(SalesLine, SalesHeader);
        CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

        CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

        // [THEN] Transfer item ledgers entries have been posted.
        CheckILEForSalesShipmentLine(SalesHeader, SalesShipmentLine);

        // [THEN] Sales shipment lines for sales lines with qty. to ship = 0 do exist
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Line No.", '>%1', 10000);
        SalesLine.FindSet();
        repeat
            CheckIfSalesShipmentLineExists(SalesLine);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure SalesReturnOrderCreation()
    var
        SalesHeader: Record "Sales Header";
        Customer: Record Customer;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer.
        Initialize();

        // [WHEN] Create sales order.
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, false, false);

        // [THEN] Sales Order and Customer must have Transfer Customer setup & data.
        Customer.Get(SalesHeader."Sell-to Customer No.");
        Customer.TestField("BET FN Transfer Customer");
        Customer.TestField("BET FN Transfer Cust Loc Code");
        SalesHeader.TestField("Location Code");
        SalesHeader.TestField("BET FN Transfer Customer");
        SalesHeader.TestField("BET FN Transfer Cust Loc Code", Customer."BET FN Transfer Cust Loc Code");
    end;

    [Test]
    procedure SalesRetOrderAsTransfWithInvoiceCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        Initialize();

        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales return order.
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, true, false);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        PostSalesReturnOrder(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader, Location);
        CheckPurchCrMemoHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesRetOrderAsTransfWithInvoiceCrMemo2()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use Qty. to receive = 1 instead of full quantity.
        Initialize();

        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales return order.
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, true, false);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        SalesScenario.SetReturnQtyToReceive(SalesHeader, 1);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, 1);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader, Location);
        CheckPurchCrMemoHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesRetOrderWithWhseReceive()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer with whse. receipt. Post whse. receipt.
        Initialize();

        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales order
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, false, false);

        // [GIVEN] Create warehouse receive
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForReturnReceiptLine(SalesHeader, ReturnReceiptLine, ReturnReceiptLine.Quantity);
        until SalesLine.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesRetOrderWithWhseReceiveAndWithInvoiceCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).
        // [SCENARIO] Use warehouse receipt.
        Initialize();

        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales return order.
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, true, false);
        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [WHEN] Post sales return order for transfer customer.
        PostSalesReturnOrder(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Return receipt line must be posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Sales credit memo must be posted.
            CheckSalesCrMemoLine(SalesLine);

            // [THEN] Purchase credit memo must be posted.
            CheckPurchCrMemoLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesCrMemoHeader(SalesHeader, Location);
        CheckPurchCrMemoHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesRetOrderWithBins()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order for transfer customer with whse. receive. Use Bins.
        Initialize();

        // [GIVEN] Create sales order
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, false, true);

        // [GIVEN] Create warehouse receive
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Transfer item ledgers entries have been posted.
            CheckILEForReturnReceiptLine(SalesHeader, ReturnReceiptLine, ReturnReceiptLine.Quantity);

            // posted via cod5760
            CheckWhseEntryForReturnReceiptLine(ReturnReceiptLine);

        until SalesLine.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();
    end;

    [Test]
    procedure SalesRetOrderWithoutInventory()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create sales return order that contains a higher quantity than there is inventory on the transfer customer location.
        // [SCENARIO] The difference between defined quantity and inventory should be posted via positive/negative adjustments instead of a regular transfer posting.
        Initialize();

        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales order
        SalesScenario.CreateSingleLineTransferCustomerSalesReturnOrder(SalesHeader, false, false);

        // [GIVEN] Double the quantity so there is a higher quantity defined as there is inventory
        MultiplyQtyInSalesDocument(SalesHeader, 2);

        // [GIVEN] Create warehouse receive
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);

        // [WHEN] Post warehouse receive
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Return Receipt has been posted.
            CheckReturnReceiptLine(SalesLine, ReturnReceiptLine);

            // [THEN] Transfer item ledgers entries have been posted for half the quantity.
            CheckILEForReturnReceiptLine(SalesHeader, ReturnReceiptLine, ReturnReceiptLine.Quantity / 2);

            // [THEN] Positive and negative adjustments  have been posted for second half of the quantity.
            // transfer-from - negative adjustment
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", ReturnReceiptLine."Document No.");
            ItemLedgerEntry.SetRange("Item No.", ReturnReceiptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", ReturnReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", SalesHeader."BET FN Transfer Cust Loc Code");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::"Negative Adjmt.");
            ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
            ItemLedgerEntry.SetRange("Order Line No.", SalesLine."Line No.");
            ItemLedgerEntry.CalcSums(Quantity);

            Assert.AreEqual((ReturnReceiptLine.Quantity / 2) * (-1), ItemLedgerEntry.Quantity, StrSubstNo(FieldErr, ReturnReceiptLine.TableCaption,
                ItemLedgerEntry.TableCaption));

            // transfer-to (receipt) - positive adjustment
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetRange("Document No.", ReturnReceiptLine."Document No.");
            ItemLedgerEntry.SetRange("Item No.", ReturnReceiptLine."No.");
            ItemLedgerEntry.SetRange("Variant Code", ReturnReceiptLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", SalesHeader."Location Code");
            ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::"Positive Adjmt.");
            ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
            ItemLedgerEntry.SetRange("Order Line No.", SalesLine."Line No.");
            ItemLedgerEntry.CalcSums(Quantity);

            Assert.AreEqual((ReturnReceiptLine.Quantity / 2), ItemLedgerEntry.Quantity, StrSubstNo(FieldErr, ReturnReceiptLine.TableCaption,
                ItemLedgerEntry.TableCaption));
        until SalesLine.Next() = 0;

        // [THEN] Warehouse Receipt has been posted.
        CheckWhseReceiptHasBeenPosted(SalesHeader);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        SalesScenario.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesOrderFromFullWhseAsTransfWithInvoiceCrMemo()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [FEATURE] [Sales] [transfer-customer] [innercompany-posting]
        // [SCENARIO] Post Innercompany-transfer with full warehouse. Check sales shipment and sales invoice.
        Initialize();
        BETFNHelpersSetup.DisableDefaultBinLength();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateFullWMSLocation(Location, 2);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, true, Location);

        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [GIVEN] Create warehouse shipment. Create and register pick. Post whse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
#pragma warning disable AL0603
        WarehouseShipmentHeader.Get(SalesScenario.FindWhseShipmentNo(WarehouseShipmentLine."Source Document"::"Sales Order", SalesHeader."No."));
#pragma warning restore AL0603
        LibraryWarehouse.CreatePick(WarehouseShipmentHeader);
#pragma warning disable AL0603
        WarehouseHelper.RegisterWarehouseActivity(SalesHeader."No.", WarehouseActivityLine."Activity Type"::Pick);
#pragma warning restore AL0603

        // [WHEN] Post warehouse shipment.
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, false);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Sales invoice must be posted.
            CheckSalesInvoiceLine(SalesLine);

            // [THEN] Purchase invoice must be posted.
            CheckPurchInvoiceLine(SalesLine);
        until SalesLine.Next() = 0;

        CheckSalesInvoiceHeader(SalesHeader, Location);
        CheckPurchInvHeader(SalesHeader, Location);

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        BETFNHelpersSetup.SetDefBinLengthToMax();
    end;

    [Test]
    procedure SalesOrderFromFullWhseAsTransfWithInvoiceCrMemo2()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        ILECountBeforePosting: Integer;
        SalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [transfer-customer] [innercompany-posting]
        // [SCENARIO] Post Innercompany-transfer with full warehouse. Check created entries. FN Ticket #1543 Bug #13297.
        Initialize();
        BETFNHelpersSetup.DisableDefaultBinLength();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateFullWMSLocation(Location, 2);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, true);
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, true, Location);

        Location.Get(SalesHeader."BET FN Transfer Cust Loc Code");
        SetupLocationForTransferwithInvoiceCrMemo(Location, SalesHeader."Sell-to Customer No.", PurchaseScenario.CreateVendorNo());

        // [GIVEN] Create warehouse shipment. Create and register pick. Post whse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
#pragma warning disable AL0603
        WarehouseShipmentHeader.Get(SalesScenario.FindWhseShipmentNo(WarehouseShipmentLine."Source Document"::"Sales Order", SalesHeader."No."));
#pragma warning restore AL0603
        LibraryWarehouse.CreatePick(WarehouseShipmentHeader);
#pragma warning disable AL0603
        WarehouseHelper.RegisterWarehouseActivity(SalesHeader."No.", WarehouseActivityLine."Activity Type"::Pick);
#pragma warning restore AL0603

        // [WHEN] Post warehouse shipment.
        WhseEntryCountBeforePosting := WarehouseEntry.Count;
        ILECountBeforePosting := ItemLedgerEntry.Count;
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // Die Buchung der Artikel- sowie Lagerplatzposten darf nicht aus dem Auftrag kommen,
        // sondern müssen aus der VK-Rechnung gebucht werden.

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindSet();
        SalesLineCount := SalesLine.Count();
        repeat
            CheckPostedSalesLine(SalesLine, SalesLine.Quantity);
            // #todo prüfen posten aus vk-auftrag dürfen nicht da sein

            // [THEN] Sales shipment line must be posted.
            CheckSalesShipmentLine(SalesLine, SalesShipmentLine);

            // [THEN] Sales invoice must use bin code of sales line
            SalesInvoiceLine.SetRange("BET FN Source Type", Database::"Sales Line");
            SalesInvoiceLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
            SalesInvoiceLine.SetRange("BET FN Source No", SalesLine."Document No.");
            SalesInvoiceLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
            SalesInvoiceLine.FindFirst();
            Assert.AreEqual(SalesInvoiceLine."Bin Code", SalesLine."Bin Code", 'Bin Code not matching');

            // [THEN] Check warehouse entries posted by sales invoice line
            WarehouseEntry.Reset();
            WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Invoice");
            //WarehouseEntry_LT.SetRange("Source No.", SalesInvoiceLine_LT."Document No.");
            WarehouseEntry.SetRange("Source Line No.", SalesInvoiceLine."Line No.");
            WarehouseEntry.SetRange("Item No.", SalesInvoiceLine."No.");
            WarehouseEntry.SetRange("Variant Code", SalesInvoiceLine."Variant Code");
            WarehouseEntry.SetRange("Bin Code", SalesInvoiceLine."Bin Code");
            WarehouseEntry.SetRange(Quantity, SalesInvoiceLine.Quantity * (-1));
            WarehouseEntry.SetRange("BET FN Open", false);
            Assert.RecordIsNotEmpty(WarehouseEntry);

        until SalesLine.Next() = 0;

        // [THEN] No more items may be posted than there are sales line.
        // Jeweils Einkaufs- sowie Verkaufsbuchung
        ItemLedgerEntry.Reset();
        Assert.AreEqual(ILECountBeforePosting + (SalesLineCount * 2), ItemLedgerEntry.Count, 'Abweichung in Posten');

        // Abgangsbuchung von WA-Stellplatz
        WarehouseEntry.Reset();
        Assert.AreEqual(WhseEntryCountBeforePosting + SalesLineCount, WarehouseEntry.Count, 'Abweichung in Posten');

        // Single instance buffer must be empty
        TestIfBufferIsEmpty();

        // teardown
        BETFNHelpersSetup.SetDefBinLengthToMax();
    end;

    [Test]
    procedure TransferCustomerShippedNotInvoicedFlag()
    var
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        Location: Record Location;
    begin
        // [FEATURE] [Sales] [transfer-customer]
        // [SCENARIO] Create and post sales order for transfer customer, field Shipped not Invoiced on Sales Shipment Header should be false. FN Bug #27436.
        Initialize();

        // [GIVEN] Create sales order
        Location.Get(GetDefaultTransferShipmentLocationCode());
        SalesScenario.CreateSingleLineTransferCustomerSalesOrder(SalesHeader, false, Location);

        // [WHEN] Post sales order.
        PostSalesOrder(SalesHeader);

        // [THEN] Shipped not Invoiced is false
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindLast();
        Assert.AreEqual(false, SalesShipmentHeader."BET FN Shipped Not Invoiced", '');
    end;

    #region helpers

    local procedure GetDefaultTransferShipmentLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultTransferShipmentLocationCode <> '' then
            exit(DefaultTransferShipmentLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        DefaultTransferShipmentLocationCode := Location.Code;
        exit(DefaultTransferShipmentLocationCode);
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", WarehouseShipmentLine.Quantity);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
    end;

    /// <summary>
    /// WA buchen
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    /// <param name="CreateInvoice_P"></param>
    local procedure ShipWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    /// <summary>
    /// WE buchen
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    /// <param name="CreateInvoice_P"></param>
    local procedure ReceiveWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        WarehouseReceiptLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseReceiptLine.SetRange("Source Line No.", LineNo_P);
        WarehouseReceiptLine.FindFirst();

        BETFNWarehousePostRcptEx.SetCreateInvoice_FN(CreateInvoice_P);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
    end;

    local procedure TestIfBufferIsEmpty()
    var
        PostAsInvoicePurchHeader: Record "Purchase Header";
        PostAsInvoiceSalesHeader: Record "Sales Header";
        BETFNTransferCustomerBuf: Codeunit "BET FN Transfer Customer Buf";
        HeaderCreated: Boolean;
        InvoiceLineNo: Integer;
        BufferNotEmptyErr: Label 'Posting Buffer not empty';
    begin
        HeaderCreated := false;
        InvoiceLineNo := 0;
        BETFNTransferCustomerBuf.GetHeaderCreated(HeaderCreated);
        BETFNTransferCustomerBuf.GetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader);
        BETFNTransferCustomerBuf.GetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader);
        BETFNTransferCustomerBuf.GetInvoiceLineNo(InvoiceLineNo);
        if not HeaderCreated = false then
            Error(BufferNotEmptyErr);
        if PostAsInvoiceSalesHeader."No." <> '' then
            Error(BufferNotEmptyErr);
        if PostAsInvoicePurchHeader."No." <> '' then
            Error(BufferNotEmptyErr);
        if InvoiceLineNo <> 0 then
            Error(BufferNotEmptyErr);
    end;

    local procedure CheckSalesInvoiceHeader(SalesHeader: Record "Sales Header"; Location: Record Location)
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetRange("BET FN Source Type", Database::"Sales Header");
        SalesInvoiceHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type");
        SalesInvoiceHeader.SetRange("BET FN Source No", SalesHeader."No.");
        SalesInvoiceHeader.FindFirst();
        SalesInvoiceHeader.TestField("Location Code", SalesHeader."Location Code"); // Sales: location of sales order
        SalesInvoiceHeader.TestField("Sell-to Customer No.", Location."BET FN Sell To Customer No");
        SalesInvoiceHeader.TestField("Sell-to Customer No.", Location."BET FN Sell To Customer No");
        SalesInvoiceHeader.TestField("Your Reference", SalesHeader."No.");
        SalesInvoiceHeader.TestField("Order Date", SalesHeader."Posting Date");
        SalesInvoiceHeader.TestField("Posting Date", SalesHeader."Posting Date");
        SalesInvoiceHeader.TestField("Shipment Date", SalesHeader."Shipment Date");
        SalesInvoiceHeader.TestField("Currency Code", SalesHeader."Currency Code");
        SalesInvoiceHeader.TestField("Location Code", SalesHeader."Location Code");
        SalesInvoiceHeader.TestField("Ship-to Code", '');
        SalesInvoiceHeader.TestField("Ship-to Name", SalesHeader."Ship-to Name");
        SalesInvoiceHeader.TestField("Ship-to Name 2", SalesHeader."Ship-to Name 2");
        SalesInvoiceHeader.TestField("Ship-to Address", SalesHeader."Ship-to Address");
        SalesInvoiceHeader.TestField("Ship-to Address 2", SalesHeader."Ship-to Address 2");
        SalesInvoiceHeader.TestField("Ship-to City", SalesHeader."Ship-to City");
        SalesInvoiceHeader.TestField("Ship-to Contact", SalesHeader."Ship-to Contact");
        SalesInvoiceHeader.TestField("Ship-to Post Code", SalesHeader."Ship-to Post Code");
        SalesInvoiceHeader.TestField("Ship-to County", SalesHeader."Ship-to County");
        SalesInvoiceHeader.TestField("Ship-to Country/Region Code", SalesHeader."Ship-to Country/Region Code");
        SalesInvoiceHeader.TestField("BET FN Source Type", Database::"Sales Header");
        SalesInvoiceHeader.TestField("BET FN Source Subtype", SalesHeader."Document Type");
        SalesInvoiceHeader.TestField("BET FN Source No", SalesHeader."No.");
    end;

    local procedure CheckPurchInvHeader(SalesHeader: Record "Sales Header"; Location: Record Location)
    var
        PurchInvHeader: Record "Purch. Inv. Header";
    begin
        PurchInvHeader.Reset();
        PurchInvHeader.SetRange("BET FN Source Type", Database::"Sales Header");
        PurchInvHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type");
        PurchInvHeader.SetRange("BET FN Source No", SalesHeader."No.");
        PurchInvHeader.FindFirst();
        PurchInvHeader.TestField("Location Code", Location.Code); // Purchase: transfer location
        PurchInvHeader.TestField("Buy-from Vendor No.", Location."BET FN Buying From Vendor No");
        PurchInvHeader.TestField("Buy-from Vendor No.", Location."BET FN Buying From Vendor No");
        PurchInvHeader.TestField("Your Reference", SalesHeader."No.");
        PurchInvHeader.TestField("Order Date", SalesHeader."Posting Date");
        PurchInvHeader.TestField("Posting Date", SalesHeader."Posting Date");
        PurchInvHeader.TestField("Document Date", SalesHeader."Posting Date");
        PurchInvHeader.TestField("Expected Receipt Date", SalesHeader."Shipment Date");
        PurchInvHeader.TestField("Currency Code", SalesHeader."Currency Code");
        PurchInvHeader.TestField("Location Code", SalesHeader."BET FN Transfer Cust Loc Code");
        PurchInvHeader.TestField("BET FN Source Type", Database::"Sales Header");
        PurchInvHeader.TestField("BET FN Source Subtype", SalesHeader."Document Type");
        PurchInvHeader.TestField("BET FN Source No", SalesHeader."No.");
    end;

    local procedure CheckSalesShipmentLine(SalesLine: Record "Sales Line"; var SalesShipmentLine: Record "Sales Shipment Line")
    begin
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        SalesShipmentLine.FindLast();
        SalesShipmentLine.TestField(Quantity, SalesLine."Quantity Shipped");
        SalesShipmentLine.TestField("Quantity Invoiced", SalesLine."Quantity Invoiced");
        SalesShipmentLine.TestField("No.", SalesLine."No.");
        SalesShipmentLine.TestField("Variant Code", SalesLine."Variant Code");
    end;

    local procedure CheckILEForSalesShipmentLine(SalesHeader: Record "Sales Header"; var SalesShipmentLine: Record "Sales Shipment Line")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // transfer-from
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
        ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
        ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
        ItemLedgerEntry.SetRange("Location Code", SalesHeader."Location Code");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
        ItemLedgerEntry.CalcSums(Quantity);

        Assert.AreEqual(SalesShipmentLine.Quantity, Abs(ItemLedgerEntry.Quantity), StrSubstNo(FieldErr, SalesShipmentLine.TableCaption,
            ItemLedgerEntry.TableCaption));

        // transfer-to
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", SalesShipmentLine."Document No.");
        ItemLedgerEntry.SetRange("Item No.", SalesShipmentLine."No.");
        ItemLedgerEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
        ItemLedgerEntry.SetRange("Location Code", SalesHeader."BET FN Transfer Cust Loc Code");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
        ItemLedgerEntry.CalcSums(Quantity);

        Assert.AreEqual(SalesShipmentLine.Quantity, ItemLedgerEntry.Quantity, StrSubstNo(FieldErr, SalesShipmentLine.TableCaption,
            ItemLedgerEntry.TableCaption));
    end;

    local procedure CheckPostedSalesLine(SalesLine: Record "Sales Line"; QtyToCheck: Decimal)
    begin
        SalesLine.TestField("Quantity Invoiced", QtyToCheck);
        if SalesLine."Document Type" = SalesLine."Document Type"::Order then
            SalesLine.TestField("Quantity Shipped", QtyToCheck);
        if SalesLine."Document Type" = SalesLine."Document Type"::"Return Order" then
            SalesLine.TestField("Return Qty. Received", QtyToCheck);
    end;

    local procedure PostSalesOrder(var SalesHeader: Record "Sales Header")
    begin
        SalesScenario.InitQtyToShipInSalesOrder(SalesHeader);
        Clear(LibrarySales);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);
    end;

    local procedure PostSalesReturnOrder(var SalesHeader: Record "Sales Header")
    begin
        SalesScenario.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader);
        Clear(LibrarySales);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);
    end;

    local procedure CheckWhseShipmentHasBeenPosted(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
    begin
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        Assert.RecordIsEmpty(WarehouseShipmentHeader);

        PostedWhseShipmentHeader.Reset();
        PostedWhseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
        PostedWhseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        Assert.RecordIsNotEmpty(PostedWhseShipmentHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
            WarehouseShipmentLine.SetRange("Source No.", SalesLine."Document No.");
            WarehouseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsEmpty(WarehouseShipmentLine);

            PostedWhseShipmentLine.Reset();
            PostedWhseShipmentLine.SetRange("Source Document", PostedWhseShipmentLine."Source Document"::"Sales Order");
            PostedWhseShipmentLine.SetRange("Source No.", SalesLine."Document No.");
            PostedWhseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsNotEmpty(PostedWhseShipmentLine);
        until SalesLine.Next() = 0;
    end;

    local procedure CheckSalesInvoiceLine(SalesLine: Record "Sales Line")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesInvoiceLine.SetRange("BET FN Source Type", Database::"Sales Line");
        SalesInvoiceLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        SalesInvoiceLine.SetRange("BET FN Source No", SalesLine."Document No.");
        SalesInvoiceLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        SalesInvoiceLine.FindFirst();
        SalesInvoiceLine.TestField("No.", SalesLine."No.");
        SalesInvoiceLine.TestField("Variant Code", SalesLine."Variant Code");
        SalesInvoiceLine.TestField(Quantity, SalesLine."Quantity Shipped");
        SalesInvoiceLine.TestField(Quantity, SalesLine."Quantity Invoiced");

        // Sales shipment line from posted invoice must exist
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("BET FN Source Type", Database::"Sales Line");
        SalesShipmentLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        SalesShipmentLine.SetRange("BET FN Source No", SalesLine."Document No.");
        SalesShipmentLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        SalesShipmentLine.FindLast();
        SalesShipmentLine.TestField(Quantity, SalesLine."Quantity Shipped");
        SalesShipmentLine.TestField("Quantity Invoiced", SalesLine."Quantity Invoiced");
        SalesShipmentLine.TestField("No.", SalesLine."No.");
        SalesShipmentLine.TestField("Variant Code", SalesLine."Variant Code");
    end;

    local procedure CheckPurchInvoiceLine(SalesLine: Record "Sales Line")
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        PurchInvLine.SetRange("BET FN Source Type", Database::"Sales Line");
        PurchInvLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        PurchInvLine.SetRange("BET FN Source No", SalesLine."Document No.");
        PurchInvLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        PurchInvLine.FindFirst();
        PurchInvLine.TestField("No.", SalesLine."No.");
        PurchInvLine.TestField("Variant Code", SalesLine."Variant Code");
        PurchInvLine.TestField(Quantity, SalesLine."Quantity Shipped");
        PurchInvLine.TestField(Quantity, SalesLine."Quantity Invoiced");
        PurchInvLine.TestField("BET FN Source Type", Database::"Sales Line");
        PurchInvLine.TestField("BET FN Source Subtype", SalesLine."Document Type");
        PurchInvLine.TestField("BET FN Source No", SalesLine."Document No.");
        PurchInvLine.TestField("BET FN Source Line No", SalesLine."Line No.");
    end;

    local procedure SetupLocationForTransferwithInvoiceCrMemo(var Location: Record Location; CustomerNo: Code[20]; VendorNo_P: Code[20])
    begin
        Location.Validate("BET FN Buying From Vendor No", VendorNo_P);
        Location.Validate("BET FN Sell To Customer No", CustomerNo);
        Location."BET FN Trans With Inv Cr Memo" := true;
        Location.Modify();
    end;

    local procedure CheckWhseEntryForSalesShipmentLine(SalesShipmentLine: Record "Sales Shipment Line")
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Reference No.", SalesShipmentLine."Document No.");
        WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Order");
        WarehouseEntry.SetRange("Source No.", SalesShipmentLine."Order No.");
        WarehouseEntry.SetRange("Source Line No.", SalesShipmentLine."Order Line No.");
        WarehouseEntry.SetRange("Bin Code", SalesShipmentLine."Bin Code");
        WarehouseEntry.SetRange("Item No.", SalesShipmentLine."No.");
        WarehouseEntry.SetRange("Variant Code", SalesShipmentLine."Variant Code");
        WarehouseEntry.SetRange(Quantity, SalesShipmentLine.Quantity * (-1)); // Sale is negative
        Assert.RecordIsNotEmpty(WarehouseEntry);
    end;

    local procedure CheckReturnReceiptLine(SalesLine: Record "Sales Line"; var ReturnReceiptLine: Record "Return Receipt Line")
    begin
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesLine."Document No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", SalesLine."Line No.");
        ReturnReceiptLine.FindLast();
        ReturnReceiptLine.TestField("No.", SalesLine."No.");
        ReturnReceiptLine.TestField("Variant Code", SalesLine."Variant Code");
        ReturnReceiptLine.TestField(Quantity, SalesLine."Return Qty. Received");
        ReturnReceiptLine.TestField("Quantity Invoiced", SalesLine."Quantity Invoiced");
    end;

    local procedure CheckSalesCrMemoHeader(SalesHeader: Record "Sales Header"; Location: Record Location)
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        SalesCrMemoHeader.Reset();
        SalesCrMemoHeader.SetRange("BET FN Source Type", Database::"Sales Header");
        SalesCrMemoHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type");
        SalesCrMemoHeader.SetRange("BET FN Source No", SalesHeader."No.");
        SalesCrMemoHeader.FindFirst();
        SalesCrMemoHeader.TestField("Location Code", SalesHeader."Location Code"); // Sales: location of sales order
        SalesCrMemoHeader.TestField("Sell-to Customer No.", Location."BET FN Sell To Customer No");
        SalesCrMemoHeader.TestField("Sell-to Customer No.", Location."BET FN Sell To Customer No");
        //SalesCrMemoHeader.TestField("Your Reference", SalesHeader."No.");
        SalesCrMemoHeader.TestField("Posting Date", SalesHeader."Posting Date");
        SalesCrMemoHeader.TestField("Shipment Date", SalesHeader."Shipment Date");
        SalesCrMemoHeader.TestField("Currency Code", SalesHeader."Currency Code");
        SalesCrMemoHeader.TestField("Location Code", SalesHeader."Location Code");
        SalesCrMemoHeader.TestField("Ship-to Code", '');
        SalesCrMemoHeader.TestField("Ship-to Name", SalesHeader."Ship-to Name");
        SalesCrMemoHeader.TestField("Ship-to Name 2", SalesHeader."Ship-to Name 2");
        SalesCrMemoHeader.TestField("Ship-to Address", SalesHeader."Ship-to Address");
        SalesCrMemoHeader.TestField("Ship-to Address 2", SalesHeader."Ship-to Address 2");
        SalesCrMemoHeader.TestField("Ship-to City", SalesHeader."Ship-to City");
        SalesCrMemoHeader.TestField("Ship-to Contact", SalesHeader."Ship-to Contact");
        SalesCrMemoHeader.TestField("Ship-to Post Code", SalesHeader."Ship-to Post Code");
        SalesCrMemoHeader.TestField("Ship-to County", SalesHeader."Ship-to County");
        SalesCrMemoHeader.TestField("Ship-to Country/Region Code", SalesHeader."Ship-to Country/Region Code");
    end;

    local procedure CheckPurchCrMemoHeader(SalesHeader: Record "Sales Header"; Location: Record Location)
    var
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
    begin
        PurchCrMemoHdr.Reset();
        PurchCrMemoHdr.SetRange("BET FN Source Type", Database::"Sales Header");
        PurchCrMemoHdr.SetRange("BET FN Source Subtype", SalesHeader."Document Type");
        PurchCrMemoHdr.SetRange("BET FN Source No", SalesHeader."No.");
        PurchCrMemoHdr.FindFirst();
        PurchCrMemoHdr.TestField("Location Code", Location.Code); // Purchase: transfer location
        PurchCrMemoHdr.TestField("Buy-from Vendor No.", Location."BET FN Buying From Vendor No");
        PurchCrMemoHdr.TestField("Buy-from Vendor No.", Location."BET FN Buying From Vendor No");
        //PurchCrMemoHdr.TestField("Your Reference", SalesHeader."No.");
        PurchCrMemoHdr.TestField("Posting Date", SalesHeader."Posting Date");
        PurchCrMemoHdr.TestField("Document Date", PurchCrMemoHdr."Posting Date");
        PurchCrMemoHdr.TestField("Expected Receipt Date", SalesHeader."Shipment Date");
        PurchCrMemoHdr.TestField("Currency Code", SalesHeader."Currency Code");
        PurchCrMemoHdr.TestField("Location Code", SalesHeader."BET FN Transfer Cust Loc Code");
    end;

    local procedure CheckSalesCrMemoLine(SalesLine: Record "Sales Line")
    var
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
    begin
        SalesCrMemoLine.SetRange("BET FN Source Type", Database::"Sales Line");
        SalesCrMemoLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        SalesCrMemoLine.SetRange("BET FN Source No", SalesLine."Document No.");
        SalesCrMemoLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        SalesCrMemoLine.FindFirst();
        SalesCrMemoLine.TestField("No.", SalesLine."No.");
        SalesCrMemoLine.TestField("Variant Code", SalesLine."Variant Code");
        SalesCrMemoLine.TestField(Quantity, SalesLine."Return Qty. Received");
        SalesCrMemoLine.TestField(Quantity, SalesLine."Quantity Invoiced");

        // Return receipt line from sales credit memo.
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("BET FN Source Type", Database::"Sales Line");
        ReturnReceiptLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        ReturnReceiptLine.SetRange("BET FN Source No", SalesLine."Document No.");
        ReturnReceiptLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        ReturnReceiptLine.FindFirst();
        ReturnReceiptLine.TestField("No.", SalesLine."No.");
        ReturnReceiptLine.TestField("Variant Code", SalesLine."Variant Code");
        ReturnReceiptLine.TestField(Quantity, SalesLine."Return Qty. Received");
        ReturnReceiptLine.TestField(Quantity, SalesLine."Quantity Invoiced");
    end;

    local procedure CheckPurchCrMemoLine(SalesLine: Record "Sales Line")
    var
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
    begin
        PurchCrMemoLine.Reset();
        PurchCrMemoLine.SetRange("BET FN Source Type", Database::"Sales Line");
        PurchCrMemoLine.SetRange("BET FN Source Subtype", SalesLine."Document Type");
        PurchCrMemoLine.SetRange("BET FN Source No", SalesLine."Document No.");
        PurchCrMemoLine.SetRange("BET FN Source Line No", SalesLine."Line No.");
        PurchCrMemoLine.FindFirst();
        PurchCrMemoLine.TestField("No.", SalesLine."No.");
        PurchCrMemoLine.TestField("Variant Code", SalesLine."Variant Code");
        PurchCrMemoLine.TestField(Quantity, SalesLine."Return Qty. Received");
        PurchCrMemoLine.TestField(Quantity, SalesLine."Quantity Invoiced");
    end;

    local procedure CheckILEForReturnReceiptLine(SalesHeader: Record "Sales Header"; ReturnReceiptLine: Record "Return Receipt Line"; QtyToCheck: Decimal)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // transfer-from
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", ReturnReceiptLine."Document No.");
        ItemLedgerEntry.SetRange("Item No.", ReturnReceiptLine."No.");
        ItemLedgerEntry.SetRange("Variant Code", ReturnReceiptLine."Variant Code");
        ItemLedgerEntry.SetRange("Location Code", SalesHeader."Location Code");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
        ItemLedgerEntry.CalcSums(Quantity);

        Assert.AreEqual(QtyToCheck, Abs(ItemLedgerEntry.Quantity), StrSubstNo(FieldErr, ReturnReceiptLine.TableCaption,
            ItemLedgerEntry.TableCaption));

        // transfer-to (receipt)
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.SetRange("Document No.", ReturnReceiptLine."Document No.");
        ItemLedgerEntry.SetRange("Item No.", ReturnReceiptLine."No.");
        ItemLedgerEntry.SetRange("Variant Code", ReturnReceiptLine."Variant Code");
        ItemLedgerEntry.SetRange("Location Code", SalesHeader."BET FN Transfer Cust Loc Code");
        ItemLedgerEntry.SetRange("Entry Type", ItemLedgerEntry."Entry Type"::Transfer);
        ItemLedgerEntry.SetRange("Order No.", SalesHeader."No.");
        ItemLedgerEntry.CalcSums(Quantity);

        Assert.AreEqual(QtyToCheck, ItemLedgerEntry.Quantity * (-1), StrSubstNo(FieldErr, ReturnReceiptLine.TableCaption,
            ItemLedgerEntry.TableCaption));
    end;

    local procedure CheckWhseEntryForReturnReceiptLine(ReturnReceiptLine: Record "Return Receipt Line")
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        WarehouseEntry.Reset();
        WarehouseEntry.SetRange("Reference No.", ReturnReceiptLine."Document No.");
        WarehouseEntry.SetRange("Source Document", WarehouseEntry."Source Document"::"S. Return Order");
        WarehouseEntry.SetRange("Source No.", ReturnReceiptLine."Return Order No.");
        WarehouseEntry.SetRange("Source Line No.", ReturnReceiptLine."Return Order Line No.");
        WarehouseEntry.SetRange("Bin Code", ReturnReceiptLine."Bin Code");
        WarehouseEntry.SetRange("Item No.", ReturnReceiptLine."No.");
        WarehouseEntry.SetRange("Variant Code", ReturnReceiptLine."Variant Code");
        // WarehouseEntry.SetRange(Quantity, ReceiptLine_PT.Quantity); #todo
        Assert.RecordIsNotEmpty(WarehouseEntry);
    end;

    local procedure CheckWhseReceiptHasBeenPosted(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        // WarehouseReceiptHeader.Reset();
        // WarehouseReceiptHeader.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Return Order");
        // WarehouseReceiptHeader.SetRange("BET FN Source No", SalesHeader."No.");
        // Assert.RecordIsEmpty(WarehouseReceiptHeader);
        //
        // PostedWhseReceiptHeader.Reset();
        // PostedWhseReceiptHeader.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Return Order");
        // PostedWhseReceiptHeader.SetRange("BET FN Source No", SalesHeader."No.");
        // Assert.RecordIsNotEmpty(PostedWhseReceiptHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            WarehouseReceiptLine.Reset();
            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Sales Return Order");
            WarehouseReceiptLine.SetRange("Source No.", SalesHeader."No.");
            WarehouseReceiptLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsEmpty(WarehouseReceiptLine);

            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Sales Return Order");
            PostedWhseReceiptLine.SetRange("Source No.", SalesHeader."No.");
            PostedWhseReceiptLine.SetRange("Source Line No.", SalesLine."Line No.");
            Assert.RecordIsNotEmpty(PostedWhseReceiptLine);
        until SalesLine.Next() = 0;
    end;

    local procedure SetFilterEmptyLines(FilterEmptyLines: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Filter empty lines (Sales)" := FilterEmptyLines;
        BETFNFashionSetup.Modify();
    end;

    local procedure MultiplyQtyInSalesDocument(var SalesHeader: Record "Sales Header"; Factor: Integer)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate(Quantity, SalesLine.Quantity * Factor);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    local procedure CheckIfSalesShipmentLineExists(SalesLine: Record "Sales Line")
    var
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        Assert.RecordIsNotEmpty(SalesShipmentLine);
    end;

    local procedure CheckIfSalesShipmentLineDoesNotExist(SalesLine: Record "Sales Line")
    var
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        Assert.RecordIsEmpty(SalesShipmentLine);
    end;

    #endregion helpers

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        SuppressSalesAddressNotifications();

        // use v16 price calculation
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Filter empty lines (Sales)" := false;
        BETFNFashionSetup.Modify();

        BETFNHelpersSetup.DisableCompleteWhseShipment();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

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
        isInitialized := true;
        Commit();
    end;

    local procedure SuppressSalesAddressNotifications()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());
    end;

}

