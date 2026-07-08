namespace BeTerna.Fashion.Test.Sales;

using BeTerna.Fashion.Test.FnCore;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Sales.Setup;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Structure;
using System.TestLibraries.Utilities;

// [FEATURE] [Sales] [Return] [Shadow Stock]
codeunit 92019 "Shadow Stock Customer ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibrarySales: Codeunit "Library - Sales";
        LibraryResource: Codeunit "Library - Resource";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        InventoryScenario: Codeunit "InventoryScenario";
        SalesScenario: Codeunit "SalesScenario";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        WhseShipmentScenario: Codeunit "WhseShipmentScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        isInitialized: Boolean;
        DefaultSimpleLocationCode: Code[10];
    // (removed unused FieldErr label)

    trigger OnRun()
    begin
    end;

    // ========================
    // SALES ORDER TESTS
    // ========================

    [Test]
    procedure SalesOrderCreationForShadowStockCustomer()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Sales] [Shadow Stock]
        // [SCENARIO] Create Sales Order with Items and Resources for a Shadow Stock customer.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow and regular locations, customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        Location.Get(GetDefaultSimpleLocationCode());
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [WHEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", false);

        // [THEN] Sales order must have shadow location customer flag and code.
        CheckShadowStockDocument(SalesHeader, ShadowLocation);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderPostShipmentWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock]
        // [SCENARIO] Post Sales Order shipment without Bins for Shadow Stock customer (includes items and resources).
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, a simple location, and customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", false);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order as Ship.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Shipment created with all lines, Item Ledger Entries created for item lines.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderPostShipmentWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Order shipment with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, bin mandatory location with shipment, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", true);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Shipment created with all lines (items via warehouse, resources direct), ILEs and Warehouse Entries created.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderPostShipmentAndInvoiceWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock]
        // [SCENARIO] Post Sales Order as shipment and invoice without Bins for Shadow Stock customer (includes items and resources).
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, a simple location, and customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", false);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order as Ship and Invoice.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Sales Shipment and Invoice must be created with ILEs.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckSalesInvoiceCreatedForOrder(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderPostShipmentAndInvoiceWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Order as shipment and invoice with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, bin mandatory location with shipment, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", true);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment and Invoice.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales Shipment and Invoice must be created with ILEs and Warehouse Entries.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckSalesInvoiceCreatedForOrder(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderPostWhseShipmentWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock]
        // [SCENARIO] Post Sales Order via Warehouse Shipment without Bins for Shadow Stock customer (includes items and resources).
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, a location with shipment but without bins, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", false);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Shipment created with all lines (items via warehouse, resources direct), Item Ledger Entries created.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderPostWhseShipmentAndInvoiceWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock]
        // [SCENARIO] Post Sales Order via Warehouse Shipment and Invoice without Bins for Shadow Stock customer (includes items and resources).
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, a location with shipment but without bins, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", false);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment and Invoice.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales Shipment and Invoice must be created with all lines (items via warehouse, resources direct).
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckSalesInvoiceCreatedForOrder(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure SalesOrderPostWhseShipmentWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Order via Warehouse Shipment with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, bin mandatory location with shipment, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", true);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment with Bins.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Shipment created with all lines (items via warehouse, resources direct), ILEs and Warehouse Entries created.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesOrderPostWhseShipmentAndInvoiceWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        NoSeries: Codeunit "No. Series";
        PostedSaleShipmentNo: Code[20];
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Sales] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Order via Warehouse Shipment and Invoice with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Shadow Location, bin mandatory location with shipment, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Order with item and resource lines.
        CreateShadowStockSalesOrder(SalesHeader, Location.Code, Customer."No.", true);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Order via Warehouse Shipment and Invoice with Bins.
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales Shipment and Invoice created with all lines (items via warehouse, resources direct), ILEs and Warehouse Entries.
        CheckSalesShipmentLineCount(PostedSaleShipmentNo, TotalSalesLineCount);
        CheckSalesInvoiceCreatedForOrder(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    // ========================
    // SALES RETURN ORDER TESTS
    // ========================

    [Test]
    procedure SalesReturnOrderCreationForShadowStockCustomer()
    var
        Customer: Record Customer;
        Location: Record Location;
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Return] [Shadow Stock]
        // [SCENARIO] Create Sales Return Order with Items and Resources for a Shadow Stock customer.
        Initialize();

        // [GIVEN] Create Shadow and regular locations, customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        Location.Get(GetDefaultSimpleLocationCode());
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [WHEN] Create Sales Return Order with item and resource lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");

        // [THEN] Sales Return Order must have shadow location customer flag and code.
        CheckShadowStockDocument(SalesHeader, ShadowLocation);
    end;

    [Test]
    procedure SalesReturnOrderPostReturnReceiptWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock]
        // [SCENARIO] Post Sales Return Order receipt without Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, a simple location, and customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order as Receive.
        SalesScenario.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Return Receipt created with all lines, ILEs created for item lines.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckReturnReceiptLineCountEqual(ReturnReceiptHeader, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
    end;

    [Test]
    procedure SalesReturnOrderPostReturnReceiptWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ReturnReceiptLine: Record "Return Receipt Line";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Return Order receipt with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Create Shadow Location, bin mandatory location (no warehouse receipt required), and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines, bin code set on item lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        SetBinCodeOnItemLines(SalesHeader, Location.Code);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order as Receive.
        SalesScenario.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] Return Receipt created and ILEs created for item lines.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        ReturnReceiptLine.SetRange("Document No.", ReturnReceiptHeader."No.");
        Assert.AreEqual(TotalSalesLineCount, ReturnReceiptLine.Count(), 'Return Receipt ' + ReturnReceiptHeader."No." + ': line count mismatch');

        // [THEN] Item Ledger Entries created.
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);

        // [THEN] Warehouse Entries created for item lines.
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesReturnOrderPostReturnReceiptAndInvoiceWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock]
        // [SCENARIO] Post Sales Return Order receipt and credit memo without Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, a simple location, and customer with shadow location.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order as Receive and Invoice.
        SalesScenario.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Return Receipt and Credit Memo must be created with ILEs.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckCreditMemoCreated(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
    end;

    [Test]
    procedure SalesReturnOrderPostReturnReceiptAndInvoiceWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Return Order receipt and credit memo with Bins for Shadow Stock customer using FN warehouse entry posting (includes items and resources).
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Create Shadow Location, bin mandatory location (no warehouse receipt required), and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines, bin code set on item lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        SetBinCodeOnItemLines(SalesHeader, Location.Code);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order as Receive and Invoice.
        SalesScenario.InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Return Receipt and Credit Memo created with ILEs and Warehouse Entries.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckCreditMemoCreated(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryCount(WhseEntryCountBeforePosting, ItemSalesLineCount);

        // Tear Down
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure SalesReturnOrderPostWhseReceiptWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock]
        // [SCENARIO] Post Sales Return Order via Warehouse Receipt without Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, a location with warehouse receipt but no bins, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order via Warehouse Receipt.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Return Receipt created with all lines (items via warehouse, resources direct), ILEs created.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckReturnReceiptLineCountEqual(ReturnReceiptHeader, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
    end;

    [Test]
    procedure SalesReturnOrderPostWhseReceiptAndInvoiceWithoutBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ILECountBeforePosting: Integer;
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock]
        // [SCENARIO] Post Sales Return Order via Warehouse Receipt and credit memo without Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, a location with warehouse receipt but no bins, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order via Warehouse Receipt, then post the credit memo directly.
        // The warehouse receipt's own "Create Invoice" flag only creates Purchase Invoices (for
        // Purchase Order receipts) - it has no equivalent for Sales Return Orders, so the credit
        // memo must be posted as a separate, direct invoice-only post.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Return Receipt with all lines (items via warehouse, resources direct) and Credit Memo created with ILEs.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckReturnReceiptLineCountEqual(ReturnReceiptHeader, TotalSalesLineCount);
        CheckCreditMemoCreated(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
    end;

    [Test]
    procedure SalesReturnOrderPostWhseReceiptWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Return Order via Warehouse Receipt with Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, bin mandatory location with warehouse receipt, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines, bin code set on item lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        SetBinCodeOnItemLines(SalesHeader, Location.Code);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order via Warehouse Receipt.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Return Receipt with all lines (items via warehouse, resources direct), ILEs and Warehouse Entries created.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckReturnReceiptLineCountEqual(ReturnReceiptHeader, TotalSalesLineCount);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryIncreased(WhseEntryCountBeforePosting);
    end;

    [Test]
    procedure SalesReturnOrderPostWhseReceiptAndInvoiceWithBins()
    var
        Customer: Record Customer;
        Location: Record Location;
        ReturnReceiptHeader: Record "Return Receipt Header";
        ShadowLocation: Record Location;
        SalesHeader: Record "Sales Header";
        ItemSalesLineCount: Integer;
        TotalSalesLineCount: Integer;
        ILECountBeforePosting: Integer;
        WhseEntryCountBeforePosting: Integer;
    begin
        // [FEATURE] [Return] [Shadow Stock] [FN WHS]
        // [SCENARIO] Post Sales Return Order via Warehouse Receipt and credit memo with Bins for Shadow Stock customer (includes items and resources).
        Initialize();

        // [GIVEN] Create Shadow Location, bin mandatory location with warehouse receipt, and customer.
        CreateShadowLocation(ShadowLocation);
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, true, false);
        CreateCustomerWithShadowLocation(Customer, ShadowLocation);

        // [GIVEN] Create Sales Return Order with item and resource lines, bin code set on item lines.
        CreateShadowStockSalesReturnOrder(SalesHeader, Location.Code, Customer."No.");
        SetBinCodeOnItemLines(SalesHeader, Location.Code);
        GetSalesLineCounts(SalesHeader, TotalSalesLineCount, ItemSalesLineCount);
        WhseEntryCountBeforePosting := GetWarehouseEntryCount();
        ILECountBeforePosting := GetItemLedgerEntryCount();

        // [WHEN] Post Sales Return Order via Warehouse Receipt, then post the credit memo directly.
        // The warehouse receipt's own "Create Invoice" flag only creates Purchase Invoices (for
        // Purchase Order receipts) - it has no equivalent for Sales Return Orders, so the credit
        // memo must be posted as a separate, direct invoice-only post.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseReceiptFromSalesReturnOrder(SalesHeader);
        ReceiveWarehouseDocument(SalesHeader."No.", 0, false);
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Return Receipt with all lines (items via warehouse, resources direct) and Credit Memo created with ILEs and Warehouse Entries.
        ReturnReceiptHeader := CheckReturnReceiptCreated(SalesHeader);
        CheckReturnReceiptLineCountEqual(ReturnReceiptHeader, TotalSalesLineCount);
        CheckCreditMemoCreated(SalesHeader);
        CheckItemLedgerEntryCount(ILECountBeforePosting, ItemSalesLineCount);
        CheckWarehouseEntryIncreased(WhseEntryCountBeforePosting);
    end;

    #region helpers

    local procedure CreateShadowLocation(var ShadowLocation: Record Location)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        InventoryScenario.CreateLocation(ShadowLocation, LibraryUtility.GenerateRandomCode(ShadowLocation.FieldNo(Code), Database::Location), 'Shadow Location', false, false, false, false, false);
        ShadowLocation."BET FN Shadow Location" := true;
        ShadowLocation.Modify();
        // Shadow stock posting creates adjustments to the shadow location, which requires inventory posting setup.

        BETFNFashionSetup.Get();
        InventoryScenario.CreateInvtPostingSetup(InventoryPostingSetup, ShadowLocation.Code, BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp", '1101', '1102', '1085', '5032', '5033', '5034', '5035', '5036');
    end;

    local procedure CreateCustomerWithShadowLocation(var Customer: Record Customer; ShadowLocation: Record Location)
    var
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
        BETFNPostingGroupHelper: Codeunit PostingGroupHelperHelper;
    begin
        Customer.Get(LibrarySales.CreateCustomerWithVATBusPostingGroup(BETFNPostingGroupHelper.GetDefaultCustomerVATBusPostingGroup()));
        Customer."BET FN Shadow Loc Customer" := true;
        Customer."BET FN Shadow Location Code" := ShadowLocation.Code;

        // Invoices and credit memos created from a posted warehouse shipment/receipt are only auto-posted
        // if the customer's "Type Of Send Invoice"/"Type Of Send Cr Memo" is flagged "In Package".
        // The customer fields each require a record of the matching Type (table relation), but "In
        // Package" can only be set via Validate on a Type = Sales Invoice record (table restriction) -
        // so for the Cr.Memo record, "In Package" is set by direct field assignment instead.
        BETFNTypeOfSendDocument.Init();
        BETFNTypeOfSendDocument.Code := LibraryUtility.GenerateRandomCode(BETFNTypeOfSendDocument.FieldNo(Code), Database::"BET FN Type Of Send Document");
        BETFNTypeOfSendDocument.Validate(Type, BETFNTypeOfSendDocument.Type::"Sales Invoice");
        BETFNTypeOfSendDocument.Validate("In Package", true);
        BETFNTypeOfSendDocument.Insert();
        Customer.Validate("BET FN Type Of Send Invoice", BETFNTypeOfSendDocument.Code);

        BETFNTypeOfSendDocument.Init();
        BETFNTypeOfSendDocument.Code := LibraryUtility.GenerateRandomCode(BETFNTypeOfSendDocument.FieldNo(Code), Database::"BET FN Type Of Send Document");
        BETFNTypeOfSendDocument.Validate(Type, BETFNTypeOfSendDocument.Type::"Sales Cr.Memo");
        BETFNTypeOfSendDocument."In Package" := true;
        BETFNTypeOfSendDocument.Insert();
        Customer.Validate("BET FN Type Of Send Cr Memo", BETFNTypeOfSendDocument.Code);

        Customer.Modify();
    end;

    local procedure CreateShadowStockSalesOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerNo: Code[20]; UseBins: Boolean)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, LocationCode, UseBins, CustomerNo);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);
    end;

    local procedure CreateShadowStockSalesReturnOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerNo: Code[20])
    var
        SalesLine: Record "Sales Line";
    begin
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, LocationCode, CustomerNo);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Resource, LibraryResource.CreateResourceNo(), 1);
    end;

    local procedure SetBinCodeOnItemLines(SalesHeader: Record "Sales Header"; LocationCode: Code[10])
    var
        Bin: Record Bin;
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        Assert.IsTrue(SalesLine.FindSet(), 'No item sales lines found for document ' + SalesHeader."No.");
        repeat
            LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID(), '', '');
            SalesLine."Bin Code" := Bin.Code;
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    local procedure GetSalesLineCounts(SalesHeader: Record "Sales Header"; var TotalCount: Integer; var ItemCount: Integer)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        TotalCount := SalesLine.Count();
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        ItemCount := SalesLine.Count();
    end;

    local procedure GetItemLedgerEntryCount(): Integer
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        exit(ItemLedgerEntry.Count());
    end;

    local procedure GetWarehouseEntryCount(): Integer
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        exit(WarehouseEntry.Count());
    end;

    local procedure CheckShadowStockDocument(SalesHeader: Record "Sales Header"; ShadowLocation: Record Location)
    begin
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("BET FN Shadow Loc Customer", true);
        Assert.AreEqual(ShadowLocation.Code, SalesHeader."BET FN Shadow Location Code", 'Shadow Location Code must match');
    end;

    local procedure CheckSalesShipmentLineCount(PostedSaleShipmentNo: Code[20]; ExpectedLineCount: Integer)
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
    begin
        SalesShipmentHeader.Get(PostedSaleShipmentNo);
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        Assert.AreEqual(ExpectedLineCount, SalesShipmentLine.Count(), 'Sales Shipment ' + PostedSaleShipmentNo + ': line count mismatch');
    end;

    local procedure CheckItemLedgerEntryCount(ILECountBeforePosting: Integer; ItemSalesLineCount: Integer)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        // Shadow stock posting adds one extra adjustment entry to the shadow location per item line.
        Assert.AreEqual(ILECountBeforePosting + (ItemSalesLineCount * 2), ItemLedgerEntry.Count(), 'Item Ledger Entry count mismatch');
    end;

    local procedure CheckWarehouseEntryCount(WhseEntryCountBeforePosting: Integer; ItemSalesLineCount: Integer)
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        Assert.AreEqual(WhseEntryCountBeforePosting + ItemSalesLineCount, WarehouseEntry.Count(), 'Warehouse Entry count mismatch');
    end;

    local procedure CheckWarehouseEntryIncreased(WhseEntryCountBeforePosting: Integer)
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        Assert.IsTrue(WarehouseEntry.Count() > WhseEntryCountBeforePosting, 'Warehouse Entries must be created');
    end;

    local procedure CheckSalesInvoiceCreatedForOrder(SalesHeader: Record "Sales Header")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        // Invoices created via warehouse-shipment posting are created through a separate "Get Shipment
        // Lines" flow with its own No. Series, so they must be looked up by originating order.
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.IsFalse(SalesInvoiceHeader.IsEmpty(), 'Sales Invoice not found for order ' + SalesHeader."No.");
    end;

    local procedure CheckReturnReceiptCreated(SalesHeader: Record "Sales Header") ReturnReceiptHeader: Record "Return Receipt Header"
    begin
        ReturnReceiptHeader.SetRange("Return Order No.", SalesHeader."No.");
        Assert.IsTrue(ReturnReceiptHeader.FindFirst(), 'Return Receipt not found for return order ' + SalesHeader."No.");
    end;

    local procedure CheckReturnReceiptLineCountEqual(ReturnReceiptHeader: Record "Return Receipt Header"; ExpectedLineCount: Integer)
    var
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        ReturnReceiptLine.SetRange("Document No.", ReturnReceiptHeader."No.");
        Assert.AreEqual(ExpectedLineCount, ReturnReceiptLine.Count(), 'Return Receipt ' + ReturnReceiptHeader."No." + ': line count mismatch');
    end;

    local procedure CheckCreditMemoCreated(SalesHeader: Record "Sales Header")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        SalesCrMemoHeader.SetRange("Return Order No.", SalesHeader."No.");
        Assert.IsFalse(SalesCrMemoHeader.IsEmpty(), 'Credit Memo not found for return order ' + SalesHeader."No.");
    end;

    local procedure ReceiveWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        WarehouseReceiptLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseReceiptLine.SetRange("Source Line No.", LineNo_P);
        Assert.IsTrue(WarehouseReceiptLine.FindFirst(), 'Warehouse Receipt Line not found for source document ' + DocumentNo);

        BETFNWarehousePostRcptEx.SetCreateInvoice_FN(CreateInvoice_P);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode <> '' then
            exit(DefaultSimpleLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        DefaultSimpleLocationCode := Location.Code;
        exit(DefaultSimpleLocationCode);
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
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        SuppressSalesAddressNotifications();

        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        BETFNLazySetup.Run();
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
        BETFNHelpersSetup.EnableCompleteWhseShipment();
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DeleteItemJournalLines();

        SetShadowPostingGroups();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"BET FN Fashion Setup");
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

    local procedure SetShadowPostingGroups()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        InventoryPostingGroup: Record "Inventory Posting Group";
        GenBusPostingGroup: Record "Gen. Business Posting Group";
        GenPostingSetup: Record "General Posting Setup";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryERM: Codeunit "Library - ERM";
    begin
        // Shadow stock posting requires an inventory posting group and gen. bus. posting group for adjustments to the shadow location.
        LibraryInventory.CreateInventoryPostingGroup(InventoryPostingGroup);
        LibraryERM.CreateGenBusPostingGroup(GenBusPostingGroup);

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" := InventoryPostingGroup.Code;
        BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp" := InventoryPostingGroup.Code;
        BETFNFashionSetup."Transfer Shadow Inv.PostingGrp" := InventoryPostingGroup.Code;
        BETFNFashionSetup."Pos.Adj.Shadow Posting Group" := GenBusPostingGroup.Code;
        BETFNFashionSetup."Neg.Adj.Shadow Posting Group" := GenBusPostingGroup.Code;
        BETFNFashionSetup."Transfer Shadow Posting Group" := GenBusPostingGroup.Code;
        BETFNFashionSetup.Modify();

        if not GenPostingSetup.Get(GenBusPostingGroup.Code, 'HANDEL') then begin
            GenPostingSetup.Init();
            GenPostingSetup.Validate("Gen. Bus. Posting Group", GenBusPostingGroup.Code);
            GenPostingSetup.Validate("Gen. Prod. Posting Group", 'HANDEL');
            GenPostingSetup.Validate("Inventory Adjmt. Account", '5021');
            GenPostingSetup.Validate("COGS Account", '5021');
            GenPostingSetup.Validate("Direct Cost Applied Account", '1102');
            GenPostingSetup.Insert();
        end
    end;
}