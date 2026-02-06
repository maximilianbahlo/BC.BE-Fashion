namespace BeTerna.Fashion.Test.FnCore;

using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.History;
using Microsoft.Sales.History;
using Microsoft.Sales.Document;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Pricing.Calculation;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
/// <summary>
/// Codeunit contains tests for [invoiced-qty].
/// </summary>
codeunit 92039 "BET FN Invoiced Quantity"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySales: Codeunit "Library - Sales";
        isInitialized: Boolean;

    trigger OnRun()
    begin
    end;

    [Test]
    procedure PurchaseCrMemoQuantityInCrMemo()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        ReturnShipmentLine: Record "Return Shipment Line";
        PostedPurchCrMemoCode: Code[20];
    begin
        // [FEATURE] [Purchase] [invoiced-qty]
        // [SCENARIO] Post purchase invoice with ship & invoice. Check if purchase receipt lines have the "BET FN Complete in Invoice"-flag.

        Initialize();

        // [GIVEN] Create purchase invoice
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Allow PurchCrM ItemShpt" := true;
        Location.Modify();

        BETFNLibraryPurchase.UpdateRetShpmtOnCrMemoPurchSetup(true);

        BETFNLibraryPurchase.CreatePurchaseCreditMemo(PurchaseHeader, Location.Code, '');

        // [WHEN] Post purchase invoice
        PostedPurchCrMemoCode := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Verify that return shipment lines have "BET FN Quantity in Invoice" = "Quantity Invoiced"
        PurchCrMemoLine.Reset();
        PurchCrMemoLine.SetRange("Document No.", PostedPurchCrMemoCode);
        PurchCrMemoLine.FindSet();
        repeat
            ReturnShipmentLine.Reset();
            ReturnShipmentLine.SetRange("No.", PurchCrMemoLine."No.");
            ReturnShipmentLine.SetRange(Quantity, PurchCrMemoLine.Quantity);
            // ReturnShipmentLine.SetRange("Unit Cost (LCY)", PurchCrMemoLine."Unit Cost (LCY)");
            ReturnShipmentLine.FindFirst(); // es gibt keinen direkten Bezug
            ReturnShipmentLine.TestField("BET FN Complete in Cr Memo", true);
            ReturnShipmentLine.TestField("BET FN Quantity in Cr Memo", ReturnShipmentLine."Quantity Invoiced");
        until PurchCrMemoLine.Next() = 0;

        // teardown
        BETFNLibraryPurchase.UpdateRetShpmtOnCrMemoPurchSetup(false);
    end;

    [Test]
    procedure PurchaseInvoiceQuantityInInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchInvLine: Record "Purch. Inv. Line";
        PostedPurchInvoiceCode: Code[20];
    begin
        // [FEATURE] [Purchase] [invoiced-qty]
        // [SCENARIO] Post purchase invoice with ship & invoice. Check if purchase receipt lines have the "BET FN Complete in Invoice"-flag.

        Initialize();

        // [GIVEN] Create purchase invoice
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Allow PurchInv ItemShpt" := true;
        Location.Modify();

        BETFNLibraryPurchase.CreatePurchaseInvoice(PurchaseHeader, Location.Code, '');

        // [WHEN] Post purchase invoice
        PostedPurchInvoiceCode := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Verify that purchase receipt lines have "BET FN Quantity in Invoice" = "Quantity Invoiced"
        PurchInvLine.Reset();
        PurchInvLine.SetRange("Document No.", PostedPurchInvoiceCode);
        PurchInvLine.FindSet();
        repeat
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("No.", PurchInvLine."No.");
            PurchRcptLine.SetRange(Quantity, PurchInvLine.Quantity);
            PurchRcptLine.SetRange("Unit Cost (LCY)", PurchInvLine."Unit Cost (LCY)");
            PurchRcptLine.FindFirst(); // es gibt keinen direkten Bezug
            PurchRcptLine.TestField("BET FN Complete in Invoice", true);
            PurchRcptLine.TestField("BET FN Quantity in Invoice", PurchRcptLine."Quantity Invoiced");
        until PurchInvLine.Next() = 0;
    end;

    [Test]
    procedure PurchaseOrderAsInvoiceQuantityInInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
    begin
        // [FEATURE] [Purchase] [invoiced-qty]
        // [SCENARIO] Receive & invoice purchase order. Check if purchase receipt has "BET FN Received Not Invoiced" = false.

        Initialize();

        // [GIVEN] Create purchase order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Post purchase order (receive & invoice)
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Verify that purchase receipt lines have "BET FN Quantity in Invoice" = "Quantity Invoiced"
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.FindSet();
        repeat
            PurchRcptLine.TestField("BET FN Complete in Invoice", true);
            PurchRcptLine.TestField("BET FN Quantity in Invoice", PurchRcptLine."Quantity Invoiced");
        until PurchRcptLine.Next() = 0;

        // [THEN] Verify that purchase receipt has "BET FN Received Not Invoiced" = false.
        PurchRcptHeader.Get(PurchRcptLine."Document No.");
        PurchRcptHeader.TestField("BET FN Received Not Invoiced", false);
    end;

    [Test]
    procedure PurchaseReturnOrderAsInvoiceQuantityInCrMemo()
    var
        PurchaseHeader: Record "Purchase Header";
        Location: Record Location;
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        // [FEATURE] [Purchase] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Post purchase return order (ship & invoice). Check if return shipment lines have the "Complete in Cr. Memo-flag.

        Initialize();

        // [GIVEN] Create purchase return order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, '');

        // [WHEN] Post purchase order (ship & invoice)
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Verify that purchase receipt lines have "BET FN Quantity in Invoice" = "Quantity Invoiced"
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentLine.FindFirst();
        repeat
            ReturnShipmentLine.TestField("BET FN Complete in Cr Memo", true);
            ReturnShipmentLine.TestField("BET FN Quantity in Cr Memo", ReturnShipmentLine."Quantity Invoiced");
        until ReturnShipmentLine.Next() = 0;
    end;

    [Test]
    procedure SalesCreditMemoQuantityInCrMemo()
    var
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        SalesHeader: Record "Sales Header";
        PostedSalesCrMemoCode: Code[20];
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Post sales credit memo with ship & invoice. Check if return receipt lines have the "BET FN Complete in Cr Memo"-flag.

        Initialize();

        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create sales credit memo
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        Location."BET FN Allow SalesCrM ItemShpt" := true;
        Location.Modify();

        BETFNLibrarySales.CreateSalesCreditMemo(SalesHeader, Location.Code, '');

        // [WHEN] Post sales credit memo
        PostedSalesCrMemoCode := LibrarySales.PostSalesDocument(SalesHeader, true, true); // Ship, Invoice

        // [THEN] Verify that return receipt lines have "BET FN Quantity in Cr Memo" = "Quantity Invoiced"
        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", PostedSalesCrMemoCode);
        SalesCrMemoLine.FindSet();
        repeat
            ReturnReceiptLine.Reset();
            ReturnReceiptLine.SetRange("No.", SalesCrMemoLine."No.");
            ReturnReceiptLine.SetRange(Quantity, SalesCrMemoLine.Quantity);
            ReturnReceiptLine.SetRange("Unit Price", SalesCrMemoLine."Unit Price");
            ReturnReceiptLine.FindFirst(); // es gibt keinen direkten Bezug zwischen Credit Memo Line und Return Receipt Line
            ReturnReceiptLine.TestField("BET FN Complete in Cr Memo", true);
            ReturnReceiptLine.TestField("BET FN Quantity in Cr Memo", ReturnReceiptLine."Quantity Invoiced");
        until SalesCrMemoLine.Next() = 0;

        // teardown
        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SalesInvoiceQuantityInInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        PostedSalesInvoiceCode: Code[20];
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Post sales invoice with ship & ínvoice. Check if sales shipment lines have the "BET FN Complete in Invoice"-flag.

        Initialize();

        // [GIVEN] Create sales invoice
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        BETFNLibrarySales.CreateSalesInvoice(SalesHeader, Location.Code, '');

        // [WHEN] Post sales invoice
        PostedSalesInvoiceCode := LibrarySales.PostSalesDocument(SalesHeader, true, true); // Ship, Invoice

        // [THEN] Verify that return receipt lines have "BET FN Quantity in Cr Memo" = "Quantity Invoiced"
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", PostedSalesInvoiceCode);
        SalesInvoiceLine.FindSet();
        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("No.", SalesInvoiceLine."No.");
            SalesShipmentLine.SetRange(Quantity, SalesInvoiceLine.Quantity);
            SalesShipmentLine.SetRange("Unit Price", SalesInvoiceLine."Unit Price");
            SalesShipmentLine.FindFirst(); // es gibt keinen direkten Bezug zwischen Sales Shipment Line und Return Receipt Line
            SalesShipmentLine.TestField("BET FN Complete in Invoice", true);
            SalesShipmentLine.TestField("BET FN Quantity in Invoice", SalesShipmentLine."Quantity Invoiced");
        until SalesInvoiceLine.Next() = 0;

        // [THEN] Verify that sales shipment has "BET FN Shipped Not Invoiced" = false
        SalesShipmentHeader.Get(SalesShipmentLine."Document No.");
        SalesShipmentHeader.TestField("BET FN Shipped Not Invoiced", false);
    end;

    [Test]
    procedure SalesOrderAsInvoiceQuantityInInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        // [FEATURE] [Sales] [invoiced-qty]
        // [SCENARIO] Ship & invoice sales order. Check if sales shipment has "BET FN Shipped Not Invoiced" = false.

        Initialize();

        // [GIVEN] Create location.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Post sales order as ship and invoice.
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Verify that sales shipment lines have "BET FN Quantity in Invoice" = "Quantity Invoiced"
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
            SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
            SalesShipmentLine.FindFirst();
            SalesShipmentLine.TestField("BET FN Complete in Invoice", true);
            SalesShipmentLine.TestField("BET FN Quantity in Invoice", SalesShipmentLine."Quantity Invoiced");
        until SalesLine.Next() = 0;

        // [THEN] Verify that sales shipment has "BET FN Shipped Not Invoiced" = false
        SalesShipmentHeader.Get(SalesShipmentLine."Document No.");
        SalesShipmentHeader.TestField("BET FN Shipped Not Invoiced", false);
    end;

    [Test]
    procedure SalesReturnOrderAsInvoiceQuantityInCrMemo()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Post FN sales return order (ship & invoice). Check if return receipt lines have the "BET FN Complete in Cr Memo"-flag.

        Initialize();

        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [WHEN] Create Sales Return Order and post & invoice.
        LibraryWarehouse.CreateLocationWMS(Location_LT, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader_LT, true, true); // Ship, Invoice

        // [THEN] Verify that return receipt lines have "BET FN Quantity in Cr Memo" = "Quantity Invoiced"
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet();
        repeat
            ReturnReceiptLine_LT.Reset();
            ReturnReceiptLine_LT.SetRange("Return Order No.", SalesLine_LT."Document No.");
            ReturnReceiptLine_LT.SetRange("Return Order Line No.", SalesLine_LT."Line No.");
            ReturnReceiptLine_LT.FindFirst();
            ReturnReceiptLine_LT.TestField("BET FN Complete in Cr Memo", true);
            ReturnReceiptLine_LT.TestField("BET FN Quantity in Cr Memo", ReturnReceiptLine_LT."Quantity Invoiced");
        until SalesLine_LT.Next() = 0;

        // teardown
        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SetPurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        // [FEATURE] [Purchase] [Invoice] [invoiced-qty]
        // [SCENARIO] Create purchase invoice for purchase receipt and check "BET FN Quantity In Invoice"

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Create new purchase invoice and add all purchase receipt lines
        BETFNLibraryPurchase.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] Purchase receipt lines are complete in purchase invoice
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            PurchRcptLine.Reset();
            PurchRcptLine.SetRange("Order No.", PurchaseLine."Document No.");
            PurchRcptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            PurchRcptLine.FindFirst();
            PurchRcptLine.TestField("BET FN Complete In Invoice", true);
            PurchRcptLine.TestField("BET FN Quantity In Invoice", PurchaseLine.Quantity);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure SetReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Create sales credit memo for return receipt and check "BET FN Quantity In Cr Memo".

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader, true, false); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales.CreateSalesHeader(SalesHeader2,SalesHeader2."Document Type"::"Credit Memo",SalesHeader."Sell-to Customer No.");
        // SalesGetReturnReceipts.SetSalesHeader(SalesHeader2);
        // ReturnReceiptLine.Reset();
        // ReturnReceiptLine.SetRange("Return Order No.",SalesHeader."No.");
        // SalesGetReturnReceipts.CreateInvLines(ReturnReceiptLine);

        // [THEN] Return receipt line is complete in sales cr. memo.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            ReturnReceiptLine.Reset();
            ReturnReceiptLine.SetRange("Return Order No.", SalesLine."Document No.");
            ReturnReceiptLine.SetRange("Return Order Line No.", SalesLine."Line No.");
            ReturnReceiptLine.FindFirst();
            ReturnReceiptLine.TestField("BET FN Complete In Cr Memo", true);
            ReturnReceiptLine.TestField("BET FN Quantity In Cr Memo", SalesLine.Quantity);
        until SalesLine.Next() = 0;

        // teardown
        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure SetReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        // [FEATURE] [Purchase] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Create purchase credit memo for return shipment and check "BET FN Quantity In Cr Memo"

        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [GIVEN] Create new purchase credit memo and add all return shipment lines
        BETFNLibraryPurchase.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [WHEN] Delete first purchase line (credit memo)
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentLine.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Return Shipment No.", ReturnShipmentLine."Document No.");
        PurchaseLine.SetRange("Return Shipment Line No.", ReturnShipmentLine."Line No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Delete(true);

        // [THEN] Purchase receipt line is not complete in purchase invoice "BET FN Quantity In Invoice" is zero.
        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Return Order No.", PurchaseHeader."No.");
        ReturnShipmentLine.SetRange("Return Order Line No.", 10000);
        ReturnShipmentLine.FindFirst();
        ReturnShipmentLine.TestField("BET FN Complete In Cr Memo", false);
        ReturnShipmentLine.TestField("BET FN Quantity In Cr Memo", 0);
    end;

    [Test]
    procedure SetSalesShipmentQtyInInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [Sales] [Invoice] [invoiced-qty]
        // [SCENARIO] Create sales invoice for sales shipment and check "BET FN Quantity In Invoice".

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [WHEN] Create sales invoice and add all shipment lines.
        SalesHeader2.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader2, SalesHeader2."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        SalesGetShipment.SetSalesHeader(SalesHeader2);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        if not SalesShipmentLine.IsEmpty() then
            SalesGetShipment.CreateInvLines(SalesShipmentLine);

        // [THEN] Sales shipment line is complete in invoice.
        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.FindSet();
        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
            SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
            SalesShipmentLine.FindFirst();
            SalesShipmentLine.TestField("BET FN Complete In Invoice", true);
            SalesShipmentLine.TestField("BET FN Quantity In Invoice", SalesLine.Quantity);
        until SalesLine.Next() = 0;
    end;

    [Test]
    procedure UpdatePurchRcptLineQtyInInvoice_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        // [FEATURE] [Purchase] [Invoice] [invoiced-qty]
        // [SCENARIO] Create purchase invoice for purchase receipt. Delete sales line and check "BET FN Quantity In Invoice" on sales shipment line.

        Initialize();

        // [GIVEN] Create purchase order and receive
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [GIVEN] Create new purchase invoice and add all purchase receipt lines
        BETFNLibraryPurchase.InvoicePostedPurchaseOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [WHEN] Delete first purchase line (invoice)
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.SetRange("Order Line No.", 10000);
        PurchRcptLine.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader2."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader2."No.");
        PurchaseLine.SetRange("Receipt No.", PurchRcptLine."Document No.");
        PurchaseLine.SetRange("Receipt Line No.", PurchRcptLine."Line No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Delete(true);

        // [THEN] Purchase receipt line is not complete in purchase invoice "BET FN Quantity In Invoice" is zero.
        PurchRcptLine.Reset();
        PurchRcptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchRcptLine.SetRange("Order Line No.", 10000);
        PurchRcptLine.FindFirst();
        PurchRcptLine.TestField("BET FN Complete In Invoice", false);
        PurchRcptLine.TestField("BET FN Quantity In Invoice", 0);
    end;

    [Test]
    procedure UpdateReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "BET FN Quantity In Cr Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader, true, false); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales.CreateSalesHeader(SalesHeader2,SalesHeader2."Document Type"::"Credit Memo",SalesHeader."Sell-to Customer No.");
        // SalesGetReturnReceipts.SetSalesHeader(SalesHeader2);
        // ReturnReceiptLine.Reset();
        // ReturnReceiptLine.SetRange("Return Order No.",SalesHeader."No.");
        // SalesGetReturnReceipts.CreateInvLines(ReturnReceiptLine);

        // [WHEN] Delete first cr. memo line (invoice).
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
        SalesLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
        SalesLine.FindFirst();
        SalesLine.Delete(true);

        // [THEN] Return receipt line is not "BET FN Complete in Cr Memo" and "BET FN Quantity in Cr Memo" is zero.
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine.FindFirst();
        ReturnReceiptLine.TestField("BET FN Complete In Cr Memo", false);
        ReturnReceiptLine.TestField("BET FN Quantity In Cr Memo", 0);

        // teardown
        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure UpdateReturnShipmentLineQtyInCrMemo_FN()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseHeader2: Record "Purchase Header";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        ReturnShipmentLine: Record "Return Shipment Line";
    begin
        // [FEATURE] [Purchase] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Create purchase credit memo for return shipment and check "BET FN Quantity In Cr Memo"

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create purchase return order and ship
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibraryPurchase.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Create new purchase credit memo and add all return shipment lines
        BETFNLibraryPurchase.InvoicePostedPurchaseReturnOrder_FN(PurchaseHeader2, PurchaseHeader);

        // [THEN] Return receipt lines are complete in purchase credit memo
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            ReturnShipmentLine.Reset();
            ReturnShipmentLine.SetRange("Return Order No.", PurchaseLine."Document No.");
            ReturnShipmentLine.SetRange("Return Order Line No.", PurchaseLine."Line No.");
            ReturnShipmentLine.FindFirst();
            ReturnShipmentLine.TestField("BET FN Complete In Cr Memo", true);
            ReturnShipmentLine.TestField("BET FN Quantity In Cr Memo", PurchaseLine.Quantity);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure UpdateSalesCrMemoQtyAndCheckReturnReceiptLineQtyInCrMemo()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
        ReturnReceiptLine: Record "Return Receipt Line";
    begin
        // [FEATURE] [Return] [Credit Memo] [invoiced-qty]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "BET FN Quantity In Cr Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(true);

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Simple Location w/o Shipment/Receive
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');
        LibrarySales.PostSalesDocument(SalesHeader, true, false); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales.CreateSalesHeader(SalesHeader2,SalesHeader2."Document Type"::"Credit Memo",SalesHeader."Sell-to Customer No.");
        // SalesGetReturnReceipts.SetSalesHeader(SalesHeader2);
        // ReturnReceiptLine.Reset();
        // ReturnReceiptLine.SetRange("Return Order No.",SalesHeader."No.");
        // SalesGetReturnReceipts.CreateInvLines(ReturnReceiptLine);

        // [WHEN] Update qty in first cr. memo line (invoice).
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Return Receipt No.", ReturnReceiptLine."Document No.");
        SalesLine.SetRange("Return Receipt Line No.", ReturnReceiptLine."Line No.");
        SalesLine.FindFirst();
        SalesLine.Validate(Quantity, SalesLine.Quantity - 1);
        SalesLine.Modify(true);

        // [THEN] Return receipt line "BET FN Quantity in Cr Memo" is updated to sales line quantity.
        ReturnReceiptLine.Reset();
        ReturnReceiptLine.SetRange("Return Order No.", SalesHeader."No.");
        ReturnReceiptLine.SetRange("Return Order Line No.", 10000);
        ReturnReceiptLine.FindFirst();
        ReturnReceiptLine.TestField("BET FN Complete In Cr Memo", false);
        ReturnReceiptLine.TestField("BET FN Quantity In Cr Memo", SalesLine.Quantity);

        // teardown
        BETFNLibrarySales.UpdateReturnReceiptOnCrMemoSalesSetup(false);
    end;

    [Test]
    procedure UpdateSalesInvoiceQtyAndCheckSalesShipQtyInInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [Sales] [Invoice] [invoiced-qty]
        // [SCENARIO] Create sales invoice for sales shipment. Update qty in sales line and check "BET FN Quantity In Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [GIVEN] Create sales invoice and add all shipment lines.
        SalesHeader2.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader2, SalesHeader2."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        SalesGetShipment.SetSalesHeader(SalesHeader2);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesGetShipment.CreateInvLines(SalesShipmentLine);

        // [WHEN] Update quantity in sales line (invoice).
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange("Order Line No.", 10000);
        SalesShipmentLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.SetRange("Shipment No.", SalesShipmentLine."Document No.");
        SalesLine.SetRange("Shipment Line No.", SalesShipmentLine."Line No.");
        SalesLine.FindFirst();
        SalesLine.Validate(Quantity, SalesLine.Quantity - 1);
        SalesLine.Modify(true);

        // [THEN] Sales shipment line quantity is updated.
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange("Order Line No.", 10000);
        SalesShipmentLine.FindFirst();
        SalesShipmentLine.TestField("BET FN Complete In Invoice", false);
        SalesShipmentLine.TestField("BET FN Quantity In Invoice", SalesLine.Quantity);
    end;

    [Test]
    procedure UpdateSalesShipmentQtyInInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        PostedSaleShipmentNo: Code[20];
    begin
        // [FEATURE] [Sales] [Invoice] [invoiced-qty]
        // [SCENARIO] Create sales invoice for sales shipment. Delete sales line and check "BET FN Quantity In Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        PostedSaleShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [GIVEN] Create sales invoice and add all shipment lines.
        SalesHeader2.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader2, SalesHeader2."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        SalesGetShipment.SetSalesHeader(SalesHeader2);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Document No.", PostedSaleShipmentNo);
        SalesGetShipment.CreateInvLines(SalesShipmentLine);

        // [WHEN] Delete first sales line (invoice).
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange("Order Line No.", 10000);
        SalesShipmentLine.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document No.", SalesHeader2."No.");
        SalesLine.SetRange("Document Type", SalesHeader2."Document Type");
        SalesLine.SetRange("Shipment No.", SalesShipmentLine."Document No.");
        SalesLine.SetRange("Shipment Line No.", SalesShipmentLine."Line No.");
        SalesLine.FindFirst();
        SalesLine.Delete(true);

        // [THEN] Sales shipment line is not "BET FN Complete in Invoice" and "BET FN Quantity in Invoice" is zero.
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange("Order Line No.", 10000);
        SalesShipmentLine.FindFirst();
        SalesShipmentLine.TestField("BET FN Complete In Invoice", false);
        SalesShipmentLine.TestField("BET FN Quantity In Invoice", 0);
    end;

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        isInitialized := true;
        Commit();
    end;
}

