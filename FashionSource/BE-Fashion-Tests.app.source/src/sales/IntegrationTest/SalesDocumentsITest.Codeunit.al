namespace BeTerna.Fashion.Test.Sales;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Warehouse;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Archive;
using Microsoft.Sales.Setup;
using Microsoft.Sales.History;
using Microsoft.Warehouse.History;
using Microsoft.Foundation.NoSeries;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Ledger;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Request;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Journal;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;
using Microsoft.Sales.Pricing;
using BeTerna.Fashion.Test.Pricing;
using Microsoft.Purchases.Document;
using Microsoft.Pricing.Calculation;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Finance.GeneralLedger.Ledger;
using Microsoft.Foundation.Shipping;
using Microsoft.Sales.Receivables;
using Microsoft.Finance.VAT.Ledger;
using BeTerna.Fashion.Test.LazySetup;
// [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Archive] [transfer-customer] [edi] [FN WHS] [commission] [Substitute] [adv-text]
codeunit 92003 "Sales Documents ITest"
{
    Access = Internal;
    Subtype = Test;
    EventSubscriberInstance = Manual;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        EDIFactory: Codeunit "EDIFactory";
        LibraryInventory: Codeunit "Library - Inventory";
        InventoryScenario: Codeunit "InventoryScenario";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        SalesFactory: Codeunit "SalesFactory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        WhseShipmentScenario: Codeunit "WhseShipmentScenario";
        WarehouseHelper: Codeunit "WarehouseHelper";
        DefaultSimpleLocationCode: Code[10];
        DefaultShipmentLocationCode: Code[10];
        BeforeSalesScanCalls: Integer;
        AfterSalesScanCalls: Integer;
        LegacySalesScanCalls: Integer;
        isInitialized: Boolean;
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        UnexpectedWhseShipmentErrorErr: Label 'Unexpected error during warehouse shipment posting: %1', Comment = '%1 = last error text';

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// REQ 43221: The legacy order runner reports an unknown barcode without adding a line.
    /// </summary>
    [Test]
    procedure LegacySalesOrderScanReportsUnknownBarcode()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        Barcode: Code[20];
        ErrorText: Text;
    begin
        CreateSalesScanDocument(SalesHeader, SalesHeader."Document Type"::Order);
        Barcode := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(Barcode));
        Commit();

        Assert.IsFalse(SalesHeaderFunctions.HandleScanFieldValidate(Barcode, SalesHeader, false, false, ErrorText), 'An unknown barcode must fail.');
        Assert.IsTrue(StrPos(ErrorText, Barcode) > 0, ErrorText);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        Assert.IsTrue(SalesLine.IsEmpty(), 'The failed scan must not insert a sales line.');
    end;

    /// <summary>
    /// REQ 43221: An order scan roundtrips scan input only on success and preserves the existing quantity rules.
    /// </summary>
    [Test]
    procedure SalesOrderScanRoundTripsBuffer()
    var
        SalesHeader: Record "Sales Header";
        ManualSalesLine: Record "Sales Line";
        Item: Record Item;
        ManualItem: Record Item;
        ItemVariant: Record "Item Variant";
        ColoursAssigned: Record "BET FN Colours Assigned";
        TempSalesScanBuffer: Record "BET FN Scan Document Buffer";
        MDEItemFactory: Codeunit MDEItemFactory;
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        ScanProbe: Codeunit "Sales Documents ITest";
        Barcode: Code[20];
        UnknownBarcode: Code[20];
        ErrorText: Text;
    begin
        CreateSalesScanDocument(SalesHeader, SalesHeader."Document Type"::Order);
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        LibraryInventory.CreateItem(ManualItem);
        LibrarySales.CreateSalesLine(ManualSalesLine, SalesHeader, ManualSalesLine.Type::Item, ManualItem."No.", 3);
        TempSalesScanBuffer.Insert(false);
        BindSubscription(ScanProbe);

        RunSalesOrderScan(SalesHeader, Barcode, false, TempSalesScanBuffer);
        TempSalesScanBuffer.TestField("Scan Input", Barcode + '/BEFORE/AFTER');
        TempSalesScanBuffer.TestField("Last Item No.", Item."No.");
        TempSalesScanBuffer.TestField("Last Item Description", CopyStr(ItemVariant.Description, 1, MaxStrLen(TempSalesScanBuffer."Last Item Description")));
        TempSalesScanBuffer.TestField("Last Size", ItemVariant."BET FN Size");
        TempSalesScanBuffer.TestField("Last Colour", ItemVariant."BET FN Colour");
        Assert.IsTrue(ColoursAssigned.Get(Item."No.", ItemVariant."BET FN Colour"), 'The fixture must have an assigned colour.');
        TempSalesScanBuffer.TestField("Last Colour Text", ColoursAssigned."Colour Description");
        TempSalesScanBuffer.TestField("Last Barcode", Barcode);
        VerifySalesScanQuantities(SalesHeader, ItemVariant, TempSalesScanBuffer, 1, 4);

        UnknownBarcode := CopyStr(LibraryUtility.GenerateGUID(), 1, MaxStrLen(UnknownBarcode));
        TempSalesScanBuffer.Barcode := UnknownBarcode;
        Assert.IsFalse(RunSalesScanInSeparateTransaction(SalesHeader, TempSalesScanBuffer, ErrorText), 'An unknown barcode must fail.');
        Assert.IsTrue(StrPos(ErrorText, UnknownBarcode) > 0, ErrorText);
        SalesHeaderFunctions.GetLastScanInformation(SalesHeader, UnknownBarcode, TempSalesScanBuffer);
        TempSalesScanBuffer.TestField("Scan Input", Barcode + '/BEFORE/AFTER');
        TempSalesScanBuffer.TestField("Last Barcode", Barcode);
        VerifySalesScanQuantities(SalesHeader, ItemVariant, TempSalesScanBuffer, 1, 4);
        ScanProbe.VerifySalesScanCalls(2, 1);

        RunSalesOrderScan(SalesHeader, Barcode, false, TempSalesScanBuffer);
        VerifySalesScanQuantities(SalesHeader, ItemVariant, TempSalesScanBuffer, 2, 5);
        RunSalesOrderScan(SalesHeader, Barcode, true, TempSalesScanBuffer);
        VerifySalesScanQuantities(SalesHeader, ItemVariant, TempSalesScanBuffer, 1, 4);
        RunSalesOrderScan(SalesHeader, Barcode, true, TempSalesScanBuffer);
        VerifySalesScanQuantities(SalesHeader, ItemVariant, TempSalesScanBuffer, 0, 3);

        Clear(TempSalesScanBuffer.Barcode);
        Assert.IsTrue(RunSalesScanInSeparateTransaction(SalesHeader, TempSalesScanBuffer, ErrorText), ErrorText);
        ScanProbe.VerifySalesScanCalls(6, 4);
        UnbindSubscription(ScanProbe);
    end;

    [Test]
    procedure SalesReturnOrderScanKeepsReturnReasonsSeparate()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ScannedSalesLine: Record "Sales Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ReturnReason: Record "Return Reason";
        OtherReturnReason: Record "Return Reason";
        TempSalesScanBuffer: Record "BET FN Scan Document Buffer";
        BarcodeScanMgt: Codeunit "BET FN Barcode Scan Mgt";
        LibraryERM: Codeunit "Library - ERM";
        MDEItemFactory: Codeunit MDEItemFactory;
        Barcode: Code[20];
    begin
        CreateSalesScanDocument(SalesHeader, SalesHeader."Document Type"::"Return Order");
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        LibraryERM.CreateReturnReasonCode(ReturnReason);
        LibraryERM.CreateReturnReasonCode(OtherReturnReason);

        TempSalesScanBuffer.Barcode := Barcode;
        TempSalesScanBuffer."Return Reason Code" := ReturnReason.Code;
        BarcodeScanMgt.ProcessSalesScan(SalesHeader, TempSalesScanBuffer, ScannedSalesLine);
        TempSalesScanBuffer.Barcode := Barcode;
        TempSalesScanBuffer."Return Reason Code" := OtherReturnReason.Code;
        BarcodeScanMgt.ProcessSalesScan(SalesHeader, TempSalesScanBuffer, ScannedSalesLine);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        Assert.AreEqual(2, SalesLine.Count(), 'A different return reason must create a separate line.');
        SalesLine.SetRange("Return Reason Code", OtherReturnReason.Code);
        Assert.IsTrue(SalesLine.FindFirst(), 'The second return reason must be on the second scan line.');
        SalesLine.TestField("No.", Item."No.");
        SalesLine.TestField("Variant Code", ItemVariant.Code);
        SalesLine.TestField(Quantity, 1);

        TempSalesScanBuffer.Barcode := Barcode;
        TempSalesScanBuffer."Return Reason Code" := ReturnReason.Code;
        BarcodeScanMgt.ProcessSalesScan(SalesHeader, TempSalesScanBuffer, ScannedSalesLine);
        Assert.IsTrue(ScannedSalesLine."Line No." < SalesLine."Line No.", 'The scan must return the earlier matching sales line.');
        ScannedSalesLine.TestField("Document No.", SalesHeader."No.");
        ScannedSalesLine.TestField("Return Reason Code", ReturnReason.Code);
        ScannedSalesLine.TestField(Quantity, 2);

        TempSalesScanBuffer.Barcode := Barcode;
        TempSalesScanBuffer.Cancel := true;
        TempSalesScanBuffer."Return Reason Code" := OtherReturnReason.Code;
        BarcodeScanMgt.ProcessSalesScan(SalesHeader, TempSalesScanBuffer, ScannedSalesLine);
        ScannedSalesLine.TestField("Line No.", SalesLine."Line No.");

        Assert.IsTrue(SalesLine.IsEmpty(), 'Cancelling must remove the selected return reason line.');
        SalesLine.SetRange("Return Reason Code", ReturnReason.Code);
        Assert.IsTrue(SalesLine.FindFirst(), 'The other return reason line must remain.');
        SalesLine.TestField("No.", Item."No.");
        SalesLine.TestField("Variant Code", ItemVariant.Code);
        SalesLine.TestField(Quantity, 2);

        BarcodeScanMgt.ProcessSalesScan(SalesHeader, TempSalesScanBuffer, ScannedSalesLine);
        ScannedSalesLine.TestField("Line No.", 0);
    end;

    [Test]
    procedure SalesCreditMemoScanKeepsReturnReceiptLineSeparate()
    var
        SalesHeader: Record "Sales Header";
        OtherSalesHeader: Record "Sales Header";
        LinkedSalesLine: Record "Sales Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        MDEItemFactory: Codeunit MDEItemFactory;
        SalesCreditMemo: TestPage "Sales Credit Memo";
        Barcode: Code[20];
    begin
        CreateSalesScanDocument(SalesHeader, SalesHeader."Document Type"::"Credit Memo");
        CreateSalesScanDocument(OtherSalesHeader, SalesHeader."Document Type");
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        CreateSalesScanLineWithPostedSource(SalesHeader, ItemVariant, LinkedSalesLine);

        SalesCreditMemo.OpenEdit();
        SalesCreditMemo.GoToRecord(SalesHeader);
        SalesCreditMemo."BET FN ScanField".SetValue(Barcode);
        Assert.AreEqual(Barcode, SalesCreditMemo."BET FN LastEAN".Value(), 'The credit memo must use the original barcode for its display.');
        Assert.AreEqual(Item."No.", SalesCreditMemo."BET FN LastScanItemNo".Value(), 'The display must stay populated after refreshing the credit memo.');
        Assert.AreEqual('', SalesCreditMemo."BET FN ScanField".Value(), 'The scan input must reset after processing.');

        SalesCreditMemo.GoToRecord(OtherSalesHeader);
        Assert.AreEqual('', SalesCreditMemo."BET FN LastEAN".Value(), 'The next credit memo must start with a blank scan display.');
        SalesCreditMemo.Close();

        VerifySalesScanKeptPostedSourceLine(LinkedSalesLine);
    end;

    /// <summary>
    /// REQ 43221: The invoice scan adds the line but leaves the display blank.
    /// </summary>
    [Test]
    procedure SalesInvoiceScanKeepsExistingBlankLookup()
    var
        SalesHeader: Record "Sales Header";
        LinkedSalesLine: Record "Sales Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        MDEItemFactory: Codeunit MDEItemFactory;
        SalesInvoice: TestPage "Sales Invoice";
        Barcode: Code[20];
    begin
        CreateSalesScanDocument(SalesHeader, SalesHeader."Document Type"::Invoice);
        Barcode := MDEItemFactory.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        CreateSalesScanLineWithPostedSource(SalesHeader, ItemVariant, LinkedSalesLine);

        SalesInvoice.OpenEdit();
        SalesInvoice.GoToRecord(SalesHeader);
        SalesInvoice."BET FN ScanField".SetValue(Barcode);
        Assert.AreEqual('', SalesInvoice."BET FN LastEAN".Value(), 'The invoice looks up the cleared work barcode.');
        Assert.AreEqual('', SalesInvoice."BET FN LastScanItemNo".Value(), 'The invoice must not derive an item display from the original scan.');
        Assert.AreEqual('', SalesInvoice."BET FN ScanField".Value(), 'The scan input must reset after processing.');
        SalesInvoice.Close();

        VerifySalesScanKeptPostedSourceLine(LinkedSalesLine);
    end;

    [Test]
    procedure SalesOrderCreation()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [WHEN] Create Sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
    procedure SalesAgentPropagatesFromCustomerThroughHeaderToLine()
    var
        Agent: Record "BET FN Agent";
        NewAgent: Record "BET FN Agent";
        Customer: Record Customer;
        Item: Record Item;
        OrderType: Record "BET FN Order Type";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        Initialize();
        Agent.Code := CopyStr(LibraryUtility.GenerateRandomCode(Agent.FieldNo(Code), Database::"BET FN Agent"), 1, MaxStrLen(Agent.Code));
        Agent.Insert(true);
        NewAgent.Code := CopyStr(LibraryUtility.GenerateRandomCode(NewAgent.FieldNo(Code), Database::"BET FN Agent"), 1, MaxStrLen(NewAgent.Code));
        NewAgent.Insert(true);
        LibrarySales.CreateCustomer(Customer);
        Customer.Validate("BET FN Agent No", Agent.Code);
        Customer.Modify(true);

        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, Customer."No.");
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader.TestField("BET FN Agent No", Agent.Code);
        SalesFactory.CreateOrderType(OrderType, false, false);
        SalesHeader.Validate("BET FN Order Type Variable", OrderType.Code);
        SalesHeader.Modify(true);
        LibraryInventory.CreateItem(Item);
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", 1);
        SalesLine.TestField("BET FN Agent No", Agent.Code);

        SalesHeader.Validate("BET FN Agent No", NewAgent.Code);
        SalesHeader.Modify(true);

        SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
        SalesLine.TestField("BET FN Agent No", NewAgent.Code);

        SalesHeader.Validate("BET FN Agent No", '');
        SalesHeader.Modify(true);

        SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
        SalesLine.TestField("BET FN Agent No", NewAgent.Code);
    end;

    [Test]
    procedure SalesOrderDeletion()
    var
        SalesHeaderArchive: Record "Sales Header Archive";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items and delete the sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Activate "Archive Orders in Sales & Receivables Setup.
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [WHEN] Delete Sales Order.
        SalesHeader.Delete(true);

        // [THEN] Verify that archived sales order is "Deleted manually".
        SalesHeaderArchive.Reset();
        SalesHeaderArchive.SetRange("Document Type", SalesHeader."Document Type");
        SalesHeaderArchive.SetRange("No.", SalesHeader."No.");
        SalesHeaderArchive.SetRange("Doc. No. Occurrence", SalesHeader."Doc. No. Occurrence");
        SalesHeaderArchive.SetRange("Version No.", 1);
        SalesHeaderArchive.FindFirst();
        SalesHeaderArchive.TestField("BET FN Deleted Manually", true);
    end;

    [Test]
    procedure SalesOrderCreationAndRelease()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Create and release sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create sales order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Ship sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Ship & invoice sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create location.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Post a sales order with warehouse location (using warehouse shipment) and check posted sales shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create location.
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment

        // [GIVEN] Create sales order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [WHEN] Release sales order, create & post warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Test if post a sales order with warehouse location and generate posted sales shipment entry.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create sales order and post warehouse shipment with sales invoice creation.
        Location.Get(GetDefaultShipmentLocationCode()); // Location with shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, true);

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
        // [FEATURE] [Return]
        // [SCENARIO] Create FN sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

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
        // [FEATURE] [Return]
        // [SCENARIO] Create and release FN sales return order.

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Sales Return Order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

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
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Post FN sales return order (ship & invoice).

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create Sales Return Order and post & invoice.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');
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
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false); // Simple Location w/o Shipment/Receive; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins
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
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag per Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins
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
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins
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
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesLineCount := SalesLine.Count();

        // 2nd Sales Order
        SalesHeader3.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type"::Order);
        SalesLineCount2 := SalesLine.Count();

        // 3rd Sales Order
        Clear(SalesScenario);
        SalesHeader3.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader3, Location.Code, true, ''); // Use Bins
        LibrarySales.ReleaseSalesDocument(SalesHeader3);
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader3."No.");
        SalesLine.SetRange("Document Type", SalesHeader3."Document Type"::Order);
        SalesLineCount3 := SalesLine.Count();

        WhseEntryCountBeforePosting := WarehouseEntry.Count();
        ILECountBeforePosting := ItemLedgerEntry.Count();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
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
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen und freigeben. Div. Felder auf Zeilen müssen gefüllt sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);
        BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment();

        // [WHEN] Create sales order and create/release warehouse shipment
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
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
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen für Debitor der für Lieferung gesperrt ist. Das darf nicht möglich sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Verkaufsauftrag Debitor mit Sperrgrund für erstellen.
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        Customer.Get(SalesScenario.CreateCustomerNo());
        SalesScenario.CreateCustomerBlockReason(BETFNCustomerBlockReason, false, false, true, 0);
        Customer."BET FN Customer Block Rsn Code" := BETFNCustomerBlockReason.Code;
        Customer.Modify();

        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");
        WhseShipmentScenario.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        WhseShipmentScenario.CreateWhseShipmentFromSO(SalesHeader);

        NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // [WHEN] WA freigeben/buchen
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        asserterror WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Fehlermeldung verhindert Freigabe
        Assert.IsTrue(
            ContainsTextIgnoreCase(GetLastErrorText(), ExpErrorMsgENLbl) or
            ContainsTextIgnoreCase(GetLastErrorText(), ExpErrorMsgDELbl),
            StrSubstNo(UnexpectedWhseShipmentErrorErr, GetLastErrorText()));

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
        // [FEATURE] [Sales] [edi]
        // [SCENARIO] Prüfen, ob OUT ORDRSP für WA erstellt wird bei WA-Freigabe

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Verkaufsauftrag & Warenausgang für Debitor mit EDI Partner und aktiver OUT ORDRSP Erstellung anlegen
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        Customer.Get(SalesScenario.CreateCustomerNo());
        EDIFactory.CreateEDIPartner(BETFNEDIPartner);
        Customer."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Customer.Modify();
        BETFNEDIPartner."Create OUT ORDRSP" := true;
        BETFNEDIPartner.Modify();

        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, Customer."No.");

        // [GIVEN] Create EDI Partner Assigned Order Type
        EDIFactory.CreateEDIPartnerOrderType(BETFNEDIPartnerOrderType, BETFNEDIPartner.Code, BETFNEDIPartnerOrderType."Order Type"::Sale, SalesHeader."BET FN Order Type Variable", 2, 0, 0); // Create on Whse Rls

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
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListFactory: Codeunit "PriceListFactory";
        CustomerNo: Code[20];
        BETFNOrderType: Record "BET FN Order Type";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Fashion Preisfindung prüfen

        // [GIVEN] Setup FN demonstration data..
        Initialize();

        // [GIVEN] Create Item. Sales Price has Suggested Retail Price.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        PriceListFactory.CreateSalesPriceListForItemIncludeVAT(
           PriceListHeader,
           PriceListLine,
           PriceListHeader."Source Type"::"Customer Price Group",
           CustomerPriceGroup.Code,
           Item."No.",
           '',
           '',
           ''
       );

        // [GIVEN] Create Customer with same Customer Price Group as Sales Price
        CustomerNo := SalesScenario.CreateCustomerNo();

        PriceListLine.Reset();
        PriceListLine.SetRange("Source No.", CustomerPriceGroup.Code);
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
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);
        SalesHeader.Validate("BET FN Order Type Variable", BETFNOrderType.Code);
        SalesHeader.Modify();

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
        // Bin und Bin
        LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID(), '', '');
        LibraryWarehouse.CreateBinContent(BinContent, Bin."Location Code", '', Bin.Code, ItemNo, '', UnitOfMeasure);
        BinContent.Validate(Default, IsDefault);
        BinContent.Modify(true);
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
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

        // [WHEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.ProcessSubstituteOrder(SalesLine, SalesHeader, true, false);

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
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete it

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.ProcessSubstituteOrder(SalesLine, SalesHeader, true, false);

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
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete source sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        BETFNSubstituteOrderMgt.ProcessSubstituteOrder(SalesLine, SalesHeader, true, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check gross sales price calculation.

        Initialize();

        // [GIVEN] Create location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Update Locaion with Retail Price Group.
        Location.Validate("BET FN Location Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        Location.Modify();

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize();

        // [GIVEN] Create Sales Order.
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and cancel all lines. Check if "canceled amount" equals former line amount.

        Initialize();

        // [GIVEN] Create Sales Order.
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and check "Realized Gross Sales Price (L." Calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Check if texts are copied to sales order.

        Initialize();

        // [GIVEN] Create sales order for items with adv text.
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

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
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Delete sales line and check if adv text gets deleted.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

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
        // [FEATURE] [Sales] [adv-text]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Update sales line with new item.

        // [GIVEN] Create sales order for items with adv text.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Create new item.
        InventoryScenario.CreateItemFN(Item, ItemVariant);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order for items with weights and check calculated weights on sales line.

        // [GIVEN] Create Sales Order.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order and check outstanding amount calculation.

        // [GIVEN] Create Sales Order.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales return order and get unit prices from last posted sales invoice instead of regular price finding

        // [GIVEN] Create sales order.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        SalesScenario.CreateSalesReturnOrderForSalesOrder_FN(SalesRetOrdHeader, SalesHeader);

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
        // [FEATURE] [Return]
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount is kept.

        // [GIVEN] Create sales return order.
        Initialize();
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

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
#pragma warning disable AA0214
            SalesLine.Modify(true);
#pragma warning restore AA0214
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
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is deleted after posting.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Set "Qty. to Ship" to "1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindFirst();

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", 1);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // [WHEN] Post warehouse shipment
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Test if warehouse shipment line with outstanding quantitiy is not deleted after posting.

        Initialize();

        // [GIVEN] Disable FashionSetup."Complete Whse. Shipment"
        BETFNHelpersSetup.DisableCompleteWhseShipment();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '', 2);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Set "Qty. to Ship" to "Quantity - 1" on warehouse shipment line (partial delivery).
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindFirst();

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", WarehouseShipmentLine.Quantity - 1);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // [WHEN] Post warehouse shipment
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment line.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Check if the FN fields are filled on a posted warehouse shipment header.

        Initialize();

        // [GIVEN] Create sales order with warehouse shipment
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse shipment
        // save warehouse shipment header before posting to compare values
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindFirst();

        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] FN fields on posted warehouse shipment header must be filled
        PostedWhseShipmentHeader.Reset();
        PostedWhseShipmentHeader.SetRange("BET FN Source Document", PostedWhseShipmentHeader."BET FN Source Document"::"Sales Order");
        PostedWhseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        PostedWhseShipmentHeader.FindFirst();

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
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        BETFNHelpersSetup.DisableFNWhseEntryPosting();

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment with FN Whse. Entry Posting and check the FN fields on the warehouse entries.

        // [GIVEN] Create sales order
        Initialize();
        BETFNHelpersSetup.EnableFNWhseEntryPosting();

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true); // Simple Location w Shipment; Bin Mandatory
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, ''); // Use Bins

        // [WHEN] Post Sales Order with Warehouse Shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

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
        // [FEATURE] [Sales] [Purchase] [Drop Shipment]
        // [SCENARIO] Create sales order with direct shipment. Post the purchase order and check the fn fields on sales shipment header and line.

        Initialize();

        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create drop shipment sales Order.
        SalesScenario.CreateSalesOrderWithShipToAddress(SalesHeader, Location.Code, '');

        SalesHeader."Invoice Discount Calculation" := SalesHeader."Invoice Discount Calculation"::Amount;
        SalesHeader."Invoice Discount Value" := 1.0;
        SalesHeader.Validate("Currency Code", SalesScenario.CreateCurrency());
        SalesHeader.Modify();

        SalesScenario.CreateDropShipmentSalesLines(SalesHeader);

        // [GIVEN] Create drop shipment purchase order.
        SalesScenario.CreateDropShipmentPurchaseOrder(PurchaseHeader, SalesHeader, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order and do not use calendar. Check if shipment date has been transfered from header to lines.

        // [GIVEN] Set "Use Calendar for Sale" = false in fashion setup.
        Initialize();
        BETFNHelpersSetup.DisableUseCalendarForSale();

        // [WHEN] Create sales order.
        Location.Get(GetDefaultSimpleLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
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
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        ShippingAgent: Record "Shipping Agent";
        NoSeries: Codeunit "No. Series";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        CustomerCode: Code[20];
        PostedSaleShipmentNo: Code[20];
        PostedSaleShipmentNo2: Code[20];
    begin
        // [FEATURE] [Sales] [Warehouse Shipment] [Get Source Documents]
        // [SCENARIO] Post 2 warehouse shipments. Add shipments to invoice and check if description line contains whse shipment
        // [SCENARIO] FN ticket 1532 bug #11197

        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create 1st sales order, create & post warehouse shipment.
        CustomerCode := SalesScenario.CreateCustomerNo();
        LibraryInventory.CreateShippingAgent(ShippingAgent);

        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSalesOrder_FN(SalesHeader, Location.Code, false, CustomerCode, 2);
        SalesHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        SalesHeader.Modify();
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        PostedSaleShipmentNo := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");
        // Post first warehouse shipment
        // BETFNHelpersSetup.EnableInitQtyToShipInWhseShipment(); // init with zero
        SalesScenario.ClearQtyToShipInWarehouseDocument(SalesHeader."No."); // init with zero
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 10000); //ship only first line
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 10000, false);

        // [GIVEN] Create 2nd sales order, create & post warehouse shipment.
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        PostedSaleShipmentNo2 := NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Post warehouse document as ship.
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0); //ship all other lines
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [WHEN] Create sales invoice and add all shipment lines.
        LibrarySales.CreateSalesHeader(SalesHeader2, SalesHeader2."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        SalesGetShipment.SetSalesHeader(SalesHeader2);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetFilter("Document No.", '%1|%2', PostedSaleShipmentNo, PostedSaleShipmentNo2);
        if not SalesShipmentLine.IsEmpty() then
            SalesGetShipment.CreateInvLines(SalesShipmentLine);


        // [THEN] Invoice contains lines for 1st posted sales shipment.
        AssertSalesInvoiceContainsShipmentLines(SalesHeader2, PostedSaleShipmentNo);

        // [THEN] Invoice contains lines for 2nd posted sales shipment.
        AssertSalesInvoiceContainsShipmentLines(SalesHeader2, PostedSaleShipmentNo2);

        // teardown
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();
    end;

    local procedure AssertSalesInvoiceContainsShipmentLines(SalesHeader: Record "Sales Header"; ShipmentNo: Code[20])
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("Shipment No.", ShipmentNo);
        Assert.RecordIsNotEmpty(SalesLine);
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
        // [FEATURE] [Sales]
        // [SCENARIO] Check "Realized Gross Sales Price (L." on ILE posted by a sales order. FN Ticket #1544 #13337.

        Initialize();

        // [GIVEN] Create sales order
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        // [FEATURE] [Sales]
        // [SCENARIO] Check "Realized Gross Sales Price (L." on ILE posted by a sales invoice. FN Ticket #1544 #13337.

        Initialize();

        // [GIVEN] Create sales invoice
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        SalesScenario.CreateSingleLineSalesInvoice(SalesHeader, Location.Code, '');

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
        // [FEATURE] [Return]
        // [SCENARIO] Check GetAverageUnitCostReturnOrders() --> avg unit cost is zero. 
        // [SCENARIO] Return Item with no existing avg unit cost and check that purchase price is used.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [WHEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');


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
        // [FEATURE] [Return]
        // [SCENARIO] Check GetAverageUnitCostReturnOrders() --> avg unit cost is zero. 
        // [SCENARIO] Return Item with no existing avg unit cost and check that purchase price is used.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();

        // [WHEN] Create sales return order.
        Location.Get(GetDefaultSimpleLocationCode()); // Simple Location w/o Shipment/Receive
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, Location.Code, '');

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
    [HandlerFunctions('ConfirmHandlerTrue')]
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
    begin
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Post two sales with different unit of measures. Check if Gross Sales Price LCY has been posted correctly to value entries.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);

        // CustomerPriceGroup.Validate("Price Includes VAT", true);
        // CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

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
        PriceListHeader.Modify();

        // create price list line for base unit of measure.
        // unit price: 49.95
        // Suggested Retail Price: 49.95
        NextLineNo := 0;
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine, // PriceListLine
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

        // create price list line for new unit of measure.
        // unit price: 129.95
        // Suggested Retail Price: 129.95
        Clear(PriceListLine);
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine, // PriceListLine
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
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("Customer Price Group", CustomerPriceGroup.Code);
        // Customer.Validate("Customer Posting Group", 'EU');
        // Customer."Prices Including VAT" := true;
        Customer.Modify();

        // [GIVEN] Create sales order for given item and location. One sales line for each unit of measure (base and qty = 3)
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);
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
    [HandlerFunctions('ConfirmHandlerTrue')]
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
        // [FEATURE] [price-calculation]
        // [SCENARIO] #29558 Create a sales order. Update the unit of measure code. Check if "BET FN Gross Sales Price LCY" has been updated.

        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create item and add unit of measure in addition to base unit of measure.
        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryInventory.CreateItemUnitOfMeasureCode(ItemUnitOfMeasureQty3, Item."No.", 3);

        // [GIVEN] Create location and add customer price group
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        // CustomerPriceGroup.Validate("Price Includes VAT", true);
        // CustomerPriceGroup.Modify();
        Location."BET FN Location Price Group" := CustomerPriceGroup.Code;
        Location.Modify();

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
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine, // PriceListLine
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
        BETFNHelpersPriceCalc.CreatePriceListLine(
            PriceListLine, // PriceListLine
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
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer.Validate("Customer Price Group", CustomerPriceGroup.Code);
        Customer.Validate("Customer Posting Group", 'INLAND');
        // Customer."Prices Including VAT" := true;
        Customer.Modify();

        // [GIVEN] Create sales order for given item and location. One sales line for each unit of measure (base and qty = 3)
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);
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
        Customer.Get(SalesScenario.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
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
        Customer.Get(SalesScenario.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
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
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items, post it and check quantities in sales order archive

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Activate "Archive Orders" in Sales & Receivables Setup
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup."Archive Orders" := true;
        SalesReceivablesSetup.Modify();

        // [GIVEN] Create Location
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Sales Order
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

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
        Location.Get(GetDefaultShipmentLocationCode());

        // [GIVEN] Create Sales Order
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Release sales order
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Post Sales Order (Whse Shipment + Invoice)
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Post warehouse document as ship and create invoice
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, true);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order with resource lines, ship it and check not complete in invoice flag is true

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);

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
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales order with resource lines, post (ship and invocie) it and check not complete in invoice flag is false

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Location
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);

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
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);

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
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Order Type
        SalesFactory.CreateOrderType(BETFNOrderType, false, false);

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

    local procedure ContainsTextIgnoreCase(SourceText: Text; SearchText: Text): Boolean
    begin
        exit(StrPos(UpperCase(SourceText), UpperCase(SearchText)) > 0);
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

    local procedure GetDefaultShipmentLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultShipmentLocationCode <> '' then
            exit(DefaultShipmentLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        DefaultShipmentLocationCode := Location.Code;
        exit(DefaultShipmentLocationCode);
    end;

    #endregion helpers

    #region handlers

    [MessageHandler]
    procedure MessageHandler(_Message: Text[1024])
    begin
        ;
    end;

    /// <summary>
    /// Returns true for confirm
    /// </summary>
    [ConfirmHandler]
    procedure ConfirmHandlerTrue(_Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    [ModalPageHandler]
    procedure SalesListPageHandler(var SalesList: TestPage "Sales List")
    begin
        SalesList.OK().Invoke();
    end;

    #endregion handlers

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Barcode Scan Mgt", OnBeforeProcessSalesScan, '', false, false)]
    local procedure CaptureBeforeSalesScan(SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        Assert.IsTrue(TempSalesScanBuffer.IsEmpty(), 'The runner must not share the temporary table with the caller.');
        BeforeSalesScanCalls += 1;
        TempSalesScanBuffer."Scan Input" := CopyStr(TempSalesScanBuffer."Scan Input" + '/BEFORE', 1, MaxStrLen(TempSalesScanBuffer."Scan Input"));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Barcode Scan Mgt", OnAfterProcessSalesScan, '', false, false)]
    local procedure CaptureAfterSalesScan(SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer")
    begin
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        AfterSalesScanCalls += 1;
        Assert.AreEqual(AfterSalesScanCalls, LegacySalesScanCalls, 'The legacy publisher must run exactly once before the new after event.');
        TempSalesScanBuffer.TestField(Barcode, '');
        TempSalesScanBuffer."Scan Input" := CopyStr(TempSalesScanBuffer."Scan Input" + '/AFTER', 1, MaxStrLen(TempSalesScanBuffer."Scan Input"));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Barcode Scan Mgt", OnAfterEANFromBarcodeToSalesLine, '', false, false)]
    local procedure CaptureLegacySalesScan(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var Barcode: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var ReturnReason: Code[10])
    begin
        SalesLine.TestField("Document No.", SalesHeader."No.");
        SalesLine.TestField("No.", ItemNo);
        SalesLine.TestField("Variant Code", VariantCode);
        SalesLine.TestField("Return Reason Code", ReturnReason);
        Assert.AreNotEqual('', Barcode, 'The legacy publisher must still receive a barcode.');
        LegacySalesScanCalls += 1;
    end;

    procedure VerifySalesScanCalls(ExpectedBeforeCalls: Integer; ExpectedAfterCalls: Integer)
    begin
        Assert.AreEqual(ExpectedBeforeCalls, BeforeSalesScanCalls, 'Unexpected number of before events.');
        Assert.AreEqual(ExpectedAfterCalls, AfterSalesScanCalls, 'Unexpected number of after events.');
        Assert.AreEqual(ExpectedAfterCalls, LegacySalesScanCalls, 'Unexpected number of legacy events.');
    end;

    local procedure RunSalesOrderScan(var SalesHeader: Record "Sales Header"; Barcode: Code[20]; Cancel: Boolean; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer")
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        ErrorText: Text;
    begin
        TempSalesScanBuffer."Scan Input" := Barcode;
        TempSalesScanBuffer.Barcode := Barcode;
        TempSalesScanBuffer.Cancel := Cancel;
        Assert.IsTrue(RunSalesScanInSeparateTransaction(SalesHeader, TempSalesScanBuffer, ErrorText), ErrorText);
        SalesHeaderFunctions.GetLastScanInformation(SalesHeader, Barcode, TempSalesScanBuffer);
    end;

    local procedure RunSalesScanInSeparateTransaction(var SalesHeader: Record "Sales Header"; var TempSalesScanBuffer: Record "BET FN Scan Document Buffer"; var ErrorText: Text): Boolean
    var
        SalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
    begin
        Commit();
        exit(SalesHeaderFunctions.HandleScanFieldValidate(SalesHeader, TempSalesScanBuffer, ErrorText));
    end;

    local procedure VerifySalesScanQuantities(SalesHeader: Record "Sales Header"; ItemVariant: Record "Item Variant"; TempSalesScanBuffer: Record "BET FN Scan Document Buffer"; VariantQuantity: Decimal; TotalQuantity: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", ItemVariant."Item No.");
        SalesLine.SetRange("Variant Code", ItemVariant.Code);
        SalesLine.CalcSums(Quantity);
        SalesLine.TestField(Quantity, VariantQuantity);
        if VariantQuantity = 0 then
            Assert.IsTrue(SalesLine.IsEmpty(), 'Cancelling the last unit must remove the scanned line.');

        SalesLine.SetRange("No.");
        SalesLine.SetRange("Variant Code");
        SalesLine.CalcSums(Quantity);
        SalesLine.TestField(Quantity, TotalQuantity);
        TempSalesScanBuffer.TestField("Last Variant Quantity", VariantQuantity);
        TempSalesScanBuffer.TestField("Total Quantity", TotalQuantity);
    end;

    local procedure CreateSalesScanDocument(var SalesHeader: Record "Sales Header"; DocumentType: Enum "Sales Document Type")
    var
        OrderType: Record "BET FN Order Type";
    begin
        Initialize();
        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, DocumentType, SalesScenario.CreateCustomerNo());
        SalesFactory.CreateOrderType(OrderType, false, false);
        SalesHeader.Validate("BET FN Order Type Variable", OrderType.Code);
        SalesHeader.Validate("Location Code", GetDefaultSimpleLocationCode());
        SalesHeader.Modify(true);
    end;

    local procedure CreateSalesScanLineWithPostedSource(SalesHeader: Record "Sales Header"; ItemVariant: Record "Item Variant"; var SalesLine: Record "Sales Line")
    begin
        LibrarySales.CreateSalesLine(SalesLine, SalesHeader, SalesLine.Type::Item, ItemVariant."Item No.", 0);
        SalesLine.Validate("Variant Code", ItemVariant.Code);
        SalesLine.Validate(Quantity, 2);

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Invoice:
                begin
                    SalesLine."Shipment No." := 'SCAN-TEST-SHIPMENT';
                    SalesLine."Shipment Line No." := 10000;
                end;
            SalesHeader."Document Type"::"Credit Memo":
                begin
                    SalesLine."Return Receipt No." := 'SCAN-TEST-RETURN';
                    SalesLine."Return Receipt Line No." := 10000;
                end;
        end;
        SalesLine.Modify(false);
    end;

    local procedure VerifySalesScanKeptPostedSourceLine(LinkedSalesLine: Record "Sales Line")
    var
        SalesLine: Record "Sales Line";
    begin
        Assert.IsTrue(SalesLine.Get(LinkedSalesLine."Document Type", LinkedSalesLine."Document No.", LinkedSalesLine."Line No."), 'The existing line must remain.');
        SalesLine.TestField(Quantity, LinkedSalesLine.Quantity);
        SalesLine.TestField("Shipment No.", LinkedSalesLine."Shipment No.");
        SalesLine.TestField("Return Receipt No.", LinkedSalesLine."Return Receipt No.");

        SalesLine.SetRange("Document Type", LinkedSalesLine."Document Type");
        SalesLine.SetRange("Document No.", LinkedSalesLine."Document No.");
        SalesLine.SetFilter("Line No.", '<>%1', LinkedSalesLine."Line No.");
        Assert.AreEqual(1, SalesLine.Count(), 'The scan must create one separate line.');
        Assert.IsTrue(SalesLine.FindFirst(), 'The scan line must exist.');
        SalesLine.TestField("No.", LinkedSalesLine."No.");
        SalesLine.TestField("Variant Code", LinkedSalesLine."Variant Code");
        SalesLine.TestField("Shipment No.", '');
        SalesLine.TestField("Return Receipt No.", '');
        SalesLine.TestField(Quantity, 1);
    end;

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        SuppressSalesAddressNotifications();

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // setup for EDI testing
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate(Allocations, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        WarehouseHelper.SetupCentralWarehouseWholeSale(false, false, false, false, false);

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



