namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.VAT.Setup;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Inventory.Location;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

#pragma warning disable AL0432

// [FEATURE] [Commission] [Entry Poster] [Integration]
codeunit 91031 "Commission Entry Poster ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibrarySales: Codeunit "Library - Sales";
        LibraryPurchase: Codeunit "Library - Purchase";
        SalesScenario: Codeunit "SalesScenario";
        PurchaseScenario: Codeunit "PurchaseScenario";
        CommissionScenario: Codeunit "Commission Scenario";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        IsInitialized: Boolean;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure PostSalesInvoiceCreatesCommissionEntry()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-01: A real sales invoice produces exact positive amounts.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Fixed rate 5 and a deterministic net 100 / gross 119 order line.
        CreateFixedPostingAgent(BETFNAgent);

        // [GIVEN] Sales order with agent
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, BETFNAgent.Code);

        // [WHEN] Post sales order as ship and invoice
        PostedInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesInvoiceHeader.SetLoadFields("Posting Date");

        // [THEN] The posted item line and its commission are exact and unique.
        if not SalesInvoiceHeader.Get(PostedInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceHeader.TableCaption(), PostedInvoiceNo);
        SalesInvoiceHeader.TestField("Posting Date", 20260115D);
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", PostedInvoiceNo);
        SalesInvoiceLine.SetRange(Type, SalesInvoiceLine.Type::Item);
        Assert.AreEqual(1, SalesInvoiceLine.Count(), 'Exactly one posted item line is expected.');
        SalesInvoiceLine.SetLoadFields(Amount, "Amount Including VAT", "BET FN Agent No", Quantity, Type);
        Assert.IsTrue(SalesInvoiceLine.FindFirst(), 'The posted sales invoice line must exist.');
        SalesInvoiceLine.TestField(Quantity, 1);
        SalesInvoiceLine.TestField(Amount, 100);
        SalesInvoiceLine.TestField("Amount Including VAT", 119);
        SalesInvoiceLine.TestField("BET FN Agent No", BETFNAgent.Code);
        SalesInvoiceLine.CalcFields("BETFN No. of Commission Lines");
        SalesInvoiceLine.TestField("BETFN No. of Commission Lines", 1);
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Sales Invoice");
        BETFNCommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'The invoice must not create entries for unexpected agents.');
        BETFNCommissionEntry.SetRange("Agent No.", BETFNAgent.Code);
        VerifyExactPostedEntry(BETFNCommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 1, 100, 5);
    end;

    /// <summary>
    /// POST-02: Shipment alone creates no commission; later invoicing commissions the shipped quantity once.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SalesShipmentThenInvoiceCreatesCommissionOnlyOnce()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PostedShipmentNo: Code[20];
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02: Shipping ten units creates no commission until the later invoice creates exactly 50.

        // [GIVEN] Ten units at price 100 and an existing main-agent commission line at rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Validate("Qty. to Ship", 10);
        SalesLine.Validate("Qty. to Invoice", 0);
        SalesLine.Modify(true);
        SalesLine.TestField(Amount, 1000);
        SalesLine.TestField("Amount Including VAT", 1190);
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The shipment fixture must have one commission-bearing source line.');
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source commission line must exist before shipment.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);

        // [WHEN] All ten units are shipped without invoicing.
        PostedShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [THEN] A real shipment exists, the order is not invoiced, and no commission entry exists yet.
        SalesShipmentLine.SetLoadFields(Quantity, "Quantity Invoiced", "Order No.", "Order Line No.");
        Assert.IsTrue(SalesShipmentLine.Get(PostedShipmentNo, SalesLine."Line No."), 'The posted sales shipment line must exist.');
        SalesShipmentLine.TestField(Quantity, 10);
        SalesShipmentLine.TestField("Quantity Invoiced", 0);
        SalesShipmentLine.TestField("Order No.", SalesLine."Document No.");
        SalesShipmentLine.TestField("Order Line No.", SalesLine."Line No.");
        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'The shipped sales order line must remain for invoicing.');
        SalesLine.TestField(Quantity, 10);
        SalesLine.TestField("Quantity Shipped", 10);
        SalesLine.TestField("Quantity Invoiced", 0);
        SalesLine.TestField("Qty. Shipped Not Invoiced", 10);
        SalesLine.TestField("Outstanding Quantity", 0);
        CommissionEntry.SetRange("Source Document No.", SalesLine."Document No.");
        Assert.AreEqual(0, CommissionEntry.Count(), 'Shipment without invoicing must not create commission entries.');
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Shipment must preserve the source commission line for later invoicing.');
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source commission line must survive shipment.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);

        // [WHEN] The already shipped quantity is invoiced without another shipment.
        Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No."), 'The shipped sales order must remain for invoicing.');
        SalesLine.Validate("Qty. to Ship", 0);
        SalesLine.Validate("Qty. to Invoice", 10);
        SalesLine.Modify(true);
        PostedInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, false, true);

        // [THEN] The invoice and commission contain ten units exactly once, with no second shipment.
        SalesInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.");
        Assert.IsTrue(SalesInvoiceLine.Get(PostedInvoiceNo, SalesLine."Line No."), 'The invoice for the existing sales shipment must exist.');
        SalesInvoiceLine.TestField(Quantity, 10);
        SalesInvoiceLine.TestField(Amount, 1000);
        SalesInvoiceLine.TestField("Amount Including VAT", 1190);
        SalesInvoiceLine.TestField("Order No.", SalesLine."Document No.");
        SalesInvoiceLine.TestField("Order Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, CommissionEntry.Count(), 'The source order must produce only one commission entry across both posting stages.');
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 10, 1000, 50);
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, SalesShipmentLine.Count(), 'Invoice-only posting must not create a second shipment line.');
        Assert.IsTrue(SalesShipmentLine.Get(PostedShipmentNo, SalesLine."Line No."), 'The original sales shipment must remain.');
        SalesShipmentLine.TestField(Quantity, 10);
        SalesShipmentLine.TestField("Quantity Invoiced", 10);
    end;

    /// <summary>
    /// POST-02-GET-SALES: Invoicing a shipment preserves commission across different order and invoice line numbers.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure GetSalesShipmentLinesPreservesCommissionSource()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        InvoiceHeader: Record "Sales Header";
        InvoiceLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesGetShipmentFunctions: Codeunit "BET FN Sales Get Shpt Funcs";
        PostedShipmentNo: Code[20];
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-GET-SALES: Get Shipment Lines transfers rate 5 and invoices ten units exactly once.

        // [GIVEN] Ten shipped, uninvoiced units at price 100 and a source main agent with rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Validate("Qty. to Ship", 10);
        SalesLine.Validate("Qty. to Invoice", 0);
        SalesLine.Modify(true);
        PostedShipmentNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);
        CommissionEntry.SetRange("Source Document No.", SalesLine."Document No.");
        Assert.AreEqual(0, CommissionEntry.Count(), 'The shipment must not create commission before invoicing.');

        // [GIVEN] A separate invoice without a header agent and with a preceding blank line.
        LibrarySales.CreateSalesHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        InvoiceHeader.SetHideValidationDialog(true);
        Assert.IsTrue(SalesShipmentHeader.Get(PostedShipmentNo), 'The source shipment header must exist for compatible invoice preparation.');
        SalesGetShipmentFunctions.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(InvoiceHeader, SalesShipmentHeader);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Modify(true);
        LibrarySales.CreateSalesLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);

        // [WHEN] The real shipment is retrieved through the standard invoice-line creation path.
        SalesShipmentLine.SetRange("Document No.", PostedShipmentNo);
        SalesShipmentLine.SetRange("Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, SalesShipmentLine.Count(), 'Exactly one source shipment line must be selected.');
        Assert.IsTrue(SalesShipmentLine.FindFirst(), 'The source shipment line must exist before retrieval.');
        SalesShipmentLine.TestField("Qty. Shipped Not Invoiced", 10);
        RetrieveSalesShipmentLines(InvoiceHeader, SalesShipmentLine);

        // [THEN] The new invoice line retains the source link and its copied commission, despite renumbering.
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Shipment No.", "Shipment Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(1, InvoiceLine.Count(), 'Get Shipment Lines must create exactly one item invoice line.');
        Assert.IsTrue(InvoiceLine.FindFirst(), 'The retrieved shipment invoice line must exist.');
        Assert.AreNotEqual(SalesLine."Line No.", InvoiceLine."Line No.", 'The fixture must exercise different source and target line numbers.');
        InvoiceLine.TestField(Quantity, 10);
        InvoiceLine.TestField(Amount, 1000);
        InvoiceLine.TestField("Amount Including VAT", 1190);
        InvoiceLine.TestField("Shipment No.", PostedShipmentNo);
        InvoiceLine.TestField("Shipment Line No.", SalesLine."Line No.");
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", InvoiceLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The retrieved invoice line must have exactly one copied commission assignment.');
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source agent must be copied to the separate invoice line.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Original Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving shipment lines must not post commission entries.');

        // [WHEN] The separate invoice is posted without another shipment.
        PostedInvoiceNo := LibrarySales.PostSalesDocument(InvoiceHeader, false, true);

        // [THEN] Posted amounts, both source identities, and commission 50 are exact and unique.
        SalesInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Shipment No.", "Shipment Line No.");
        Assert.IsTrue(SalesInvoiceLine.Get(PostedInvoiceNo, InvoiceLine."Line No."), 'The posted invoice line for the retrieved shipment must exist.');
        SalesInvoiceLine.TestField(Quantity, 10);
        SalesInvoiceLine.TestField(Amount, 1000);
        SalesInvoiceLine.TestField("Amount Including VAT", 1190);
        SalesInvoiceLine.TestField("Order No.", SalesLine."Document No.");
        SalesInvoiceLine.TestField("Order Line No.", SalesLine."Line No.");
        SalesInvoiceLine.TestField("Shipment No.", PostedShipmentNo);
        SalesInvoiceLine.TestField("Shipment Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, CommissionEntry.Count(), 'The original order must produce only one commission entry.');
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", InvoiceLine."Line No.", 10, 1000, 50, InvoiceLine."Document No.", InvoiceLine."Line No.");
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetLoadFields(Quantity, "Quantity Invoiced");
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, SalesShipmentLine.Count(), 'Posting the separate invoice must not create a second shipment.');
        Assert.IsTrue(SalesShipmentLine.Get(PostedShipmentNo, SalesLine."Line No."), 'The original shipment line must remain.');
        SalesShipmentLine.TestField(Quantity, 10);
        SalesShipmentLine.TestField("Quantity Invoiced", 10);
    end;

    /// <summary>
    /// POST-02-COMBINE-SALES: One invoice commissions two partial shipments separately and exactly once.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure CombinedSalesShipmentsCommissionEachQuantityOnce()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        InvoiceHeader: Record "Sales Header";
        InvoiceLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesGetShipmentFunctions: Codeunit "BET FN Sales Get Shpt Funcs";
        PostedShipmentNos: array[2] of Code[20];
        InvoiceLineNos: array[2] of Integer;
        ExpectedQuantities: array[2] of Decimal;
        ExpectedNetAmounts: array[2] of Decimal;
        ExpectedCommissionAmounts: array[2] of Decimal;
        PostedInvoiceNo: Code[20];
        ShipmentIndex: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-COMBINE-SALES: Shipments of four and six units produce one invoice and commissions 20/30.

        // [GIVEN] Ten units at price 100 and one source main agent with rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Modify(true);
        ExpectedQuantities[1] := 4;
        ExpectedQuantities[2] := 6;
        ExpectedNetAmounts[1] := 400;
        ExpectedNetAmounts[2] := 600;
        ExpectedCommissionAmounts[1] := 20;
        ExpectedCommissionAmounts[2] := 30;
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", SalesLine."Line No.");
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The source order line must have exactly one commission assignment.');
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source main-agent commission must exist.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);
        CommissionEntry.SetRange("Source Document No.", SalesLine."Document No.");

        // [WHEN] Four and then six units are shipped without invoicing.
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do begin
            Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'The source order line must remain before each shipment.');
            SalesLine.Validate("Qty. to Ship", ExpectedQuantities[ShipmentIndex]);
            SalesLine.Validate("Qty. to Invoice", 0);
            SalesLine.Modify(true);
            Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No."), 'The source order must remain before each shipment.');
            PostedShipmentNos[ShipmentIndex] := LibrarySales.PostSalesDocument(SalesHeader, true, false);
            Assert.AreEqual(0, CommissionEntry.Count(), 'Neither partial shipment may post commission before invoicing.');
        end;
        Assert.AreNotEqual(PostedShipmentNos[1], PostedShipmentNos[2], 'The fixture must create two different shipments.');
        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'The shipped source order line must remain for invoicing.');
        SalesLine.TestField("Quantity Shipped", 10);
        SalesLine.TestField("Quantity Invoiced", 0);
        SalesLine.TestField("Qty. Shipped Not Invoiced", 10);
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Both shipments must preserve the single source commission assignment.');

        // [GIVEN] A separate invoice without a header agent and with different target line numbers.
        LibrarySales.CreateSalesHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        InvoiceHeader.SetHideValidationDialog(true);
        Assert.IsTrue(SalesShipmentHeader.Get(PostedShipmentNos[1]), 'The first shipment header must exist for compatible invoice preparation.');
        SalesGetShipmentFunctions.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(InvoiceHeader, SalesShipmentHeader);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Modify(true);
        LibrarySales.CreateSalesLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        Assert.AreEqual(2, SalesShipmentLine.Count(), 'Exactly the two uninvoiced partial shipment lines must be selected.');

        // [WHEN] Both real shipments are retrieved in one standard Get Shipment Lines call.
        RetrieveSalesShipmentLines(InvoiceHeader, SalesShipmentLine);

        // [THEN] Each shipment has its own invoice line and exactly one copied commission assignment.
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Shipment No.", "Shipment Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(2, InvoiceLine.Count(), 'The combined invoice must contain exactly two item lines.');
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do begin
            InvoiceLine.SetRange("Shipment No.", PostedShipmentNos[ShipmentIndex]);
            Assert.AreEqual(1, InvoiceLine.Count(), 'Each partial shipment must occur exactly once on the invoice.');
            Assert.IsTrue(InvoiceLine.FindFirst(), 'The invoice line for each partial shipment must exist.');
            InvoiceLineNos[ShipmentIndex] := InvoiceLine."Line No.";
            Assert.AreNotEqual(SalesLine."Line No.", InvoiceLine."Line No.", 'The invoice line must not reuse the original order line number.');
            InvoiceLine.TestField("Shipment Line No.", SalesLine."Line No.");
            InvoiceLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex]);
            InvoiceLine.TestField(Amount, ExpectedNetAmounts[ShipmentIndex]);
            InvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ShipmentIndex] * 1.19);
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
            DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
            DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
            DocumentCommissionLine.SetRange("Source Document No.", InvoiceHeader."No.");
            DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
            Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Each retrieved line must have exactly one copied commission assignment.');
            DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
            Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The original agent must be copied to each retrieved line.');
            DocumentCommissionLine.TestField("Commission Rate", 5);
            DocumentCommissionLine.TestField("Original Commission Rate", 5);
            DocumentCommissionLine.TestField("Main Agent", true);
        end;
        Assert.AreNotEqual(InvoiceLineNos[1], InvoiceLineNos[2], 'The two partial shipments must use different invoice lines.');
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving both shipments must not post commission entries.');

        // [WHEN] The combined invoice is posted without another shipment.
        PostedInvoiceNo := LibrarySales.PostSalesDocument(InvoiceHeader, false, true);

        // [THEN] Both quantities and sources remain separate and the total commission is exactly 50.
        CommissionEntry.Reset();
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(2, CommissionEntry.Count(), 'The combined invoice must create exactly two commission entries before agent filtering.');
        CommissionEntry.SetRange("Source Document No.", SalesLine."Document No.");
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        Assert.AreEqual(2, CommissionEntry.Count(), 'Both entries must belong to the original order and agent.');
        SalesInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Shipment No.", "Shipment Line No.");
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do begin
            Assert.IsTrue(SalesInvoiceLine.Get(PostedInvoiceNo, InvoiceLineNos[ShipmentIndex]), 'Each posted combined invoice line must exist.');
            SalesInvoiceLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex]);
            SalesInvoiceLine.TestField(Amount, ExpectedNetAmounts[ShipmentIndex]);
            SalesInvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ShipmentIndex] * 1.19);
            SalesInvoiceLine.TestField("Order No.", SalesLine."Document No.");
            SalesInvoiceLine.TestField("Order Line No.", SalesLine."Line No.");
            SalesInvoiceLine.TestField("Shipment No.", PostedShipmentNos[ShipmentIndex]);
            SalesInvoiceLine.TestField("Shipment Line No.", SalesLine."Line No.");
            CommissionEntry.SetRange("Document Line No.", InvoiceLineNos[ShipmentIndex]);
            VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", InvoiceLineNos[ShipmentIndex], ExpectedQuantities[ShipmentIndex], ExpectedNetAmounts[ShipmentIndex], ExpectedCommissionAmounts[ShipmentIndex], InvoiceHeader."No.", InvoiceLineNos[ShipmentIndex]);
        end;
        CommissionEntry.SetRange("Document Line No.");
        CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
        CommissionEntry.TestField(Quantity, 10);
        CommissionEntry.TestField(Amount, 1000);
        CommissionEntry.TestField("Amount (LCY)", 1000);
        CommissionEntry.TestField("Amount Including VAT", 1190);
        CommissionEntry.TestField("Amount Including VAT (LCY)", 1190);
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetLoadFields(Quantity, "Quantity Invoiced", "Qty. Shipped Not Invoiced");
        SalesShipmentLine.SetRange("Order No.", SalesLine."Document No.");
        SalesShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
        Assert.AreEqual(2, SalesShipmentLine.Count(), 'Posting the combined invoice must not create another shipment.');
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do begin
            Assert.IsTrue(SalesShipmentLine.Get(PostedShipmentNos[ShipmentIndex], SalesLine."Line No."), 'Each original partial shipment must remain.');
            SalesShipmentLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex]);
            SalesShipmentLine.TestField("Quantity Invoiced", ExpectedQuantities[ShipmentIndex]);
            SalesShipmentLine.TestField("Qty. Shipped Not Invoiced", 0);
        end;
    end;

    /// <summary>
    /// POST-02-MULTI-SALES: Combined partial shipments preserve two source lines and both agent commissions.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure CombinedSalesLinesKeepMainAndSubAgentCommission()
    var
        Agents: array[2] of Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLines: array[2] of Record "Sales Line";
        InvoiceHeader: Record "Sales Header";
        InvoiceLine: Record "Sales Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesGetShipmentFunctions: Codeunit "BET FN Sales Get Shpt Funcs";
        PostedShipmentNos: array[2] of Code[20];
        InvoiceLineNos: array[2, 2] of Integer;
        ExpectedQuantities: array[2, 2] of Decimal;
        ExpectedNetAmounts: array[2, 2] of Decimal;
        ExpectedCommissionAmounts: array[2, 2, 2] of Decimal;
        ExpectedRates: array[2] of Decimal;
        PostedInvoiceNo: Code[20];
        ShipmentIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-MULTI-SALES: Four retrieved item lines retain main rate 5 and assigned subagent rate 2.

        // [GIVEN] Two distinct source lines, one main agent, and a subagent whose assignment overrides its own rate.
        Initialize();
        CreateFixedPostingAgents(Agents[1], Agents[2]);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLines[1], Agents[1].Code);
        SalesLines[1].Validate(Quantity, 10);
        SalesLines[1].Validate("Unit Price", 100);
        SalesLines[1].Modify(true);
        LibrarySales.CreateSalesLine(SalesLines[2], SalesHeader, SalesLines[2].Type::Item, SalesLines[1]."No.", 8);
        SalesLines[2].Validate("Location Code", SalesLines[1]."Location Code");
        SalesLines[2].Validate("Variant Code", SalesLines[1]."Variant Code");
        SalesLines[2].Validate("VAT Prod. Posting Group", SalesLines[1]."VAT Prod. Posting Group");
        SalesLines[2].Validate("Unit Price", 50);
        SalesLines[2].Validate("Line Discount %", 0);
        SalesLines[2].Validate("Inv. Discount Amount", 0);
        SalesLines[2].Validate("Allow Invoice Disc.", false);
        SalesLines[2].Validate("BET FN Agent No", Agents[1].Code);
        SalesLines[2].Modify(true);
        Assert.AreNotEqual(SalesLines[1]."Line No.", SalesLines[2]."Line No.", 'The fixture must contain two different original order lines.');
        SalesLines[1].TestField(Amount, 1000);
        SalesLines[2].TestField(Amount, 400);
        ExpectedQuantities[1, 1] := 4;
        ExpectedQuantities[2, 1] := 6;
        ExpectedQuantities[1, 2] := 3;
        ExpectedQuantities[2, 2] := 5;
        ExpectedNetAmounts[1, 1] := 400;
        ExpectedNetAmounts[2, 1] := 600;
        ExpectedNetAmounts[1, 2] := 150;
        ExpectedNetAmounts[2, 2] := 250;
        ExpectedRates[1] := 5;
        ExpectedRates[2] := 2;
        ExpectedCommissionAmounts[1, 1, 1] := 20;
        ExpectedCommissionAmounts[2, 1, 1] := 30;
        ExpectedCommissionAmounts[1, 2, 1] := 7.5;
        ExpectedCommissionAmounts[2, 2, 1] := 12.5;
        ExpectedCommissionAmounts[1, 1, 2] := 8;
        ExpectedCommissionAmounts[2, 1, 2] := 12;
        ExpectedCommissionAmounts[1, 2, 2] := 3;
        ExpectedCommissionAmounts[2, 2, 2] := 5;
        for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
            DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
            DocumentCommissionLine.SetRange("Source Document Type", SalesHeader."Document Type");
            DocumentCommissionLine.SetRange("Source Document No.", SalesHeader."No.");
            DocumentCommissionLine.SetRange("Source Document Line No.", SalesLines[SourceLineIndex]."Line No.");
            Assert.AreEqual(2, DocumentCommissionLine.Count(), 'Each original order line must have exactly the main and subagent assignments.');
            for AgentIndex := 1 to ArrayLen(Agents) do begin
                DocumentCommissionLine.SetRange("Agent No.", Agents[AgentIndex].Code);
                Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'Each source agent assignment must exist.');
                DocumentCommissionLine.TestField("Commission Rate", ExpectedRates[AgentIndex]);
                DocumentCommissionLine.TestField("Original Commission Rate", ExpectedRates[AgentIndex]);
                DocumentCommissionLine.TestField("Main Agent", AgentIndex = 1);
            end;
        end;
        CommissionEntry.SetRange("Source Document No.", SalesHeader."No.");

        // [WHEN] Both source lines are shipped in two unequal parts, without invoicing.
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do begin
            for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
                Assert.IsTrue(SalesLines[SourceLineIndex].Get(SalesHeader."Document Type", SalesHeader."No.", SalesLines[SourceLineIndex]."Line No."), 'Each original sales line must remain before shipment.');
                SalesLines[SourceLineIndex].Validate("Qty. to Ship", ExpectedQuantities[ShipmentIndex, SourceLineIndex]);
                SalesLines[SourceLineIndex].Validate("Qty. to Invoice", 0);
                SalesLines[SourceLineIndex].Modify(true);
            end;
            Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No."), 'The source order must remain before each partial shipment.');
            PostedShipmentNos[ShipmentIndex] := LibrarySales.PostSalesDocument(SalesHeader, true, false);
            Assert.AreEqual(0, CommissionEntry.Count(), 'Shipping either source line must not post commission before invoicing.');
        end;
        Assert.AreNotEqual(PostedShipmentNos[1], PostedShipmentNos[2], 'The two partial shipment numbers must differ.');
        for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
            Assert.IsTrue(SalesLines[SourceLineIndex].Get(SalesHeader."Document Type", SalesHeader."No.", SalesLines[SourceLineIndex]."Line No."), 'Each shipped source line must remain for invoice retrieval.');
            SalesLines[SourceLineIndex].TestField("Quantity Shipped", SalesLines[SourceLineIndex].Quantity);
            SalesLines[SourceLineIndex].TestField("Quantity Invoiced", 0);
            SalesLines[SourceLineIndex].TestField("Qty. Shipped Not Invoiced", SalesLines[SourceLineIndex].Quantity);
        end;
        LibrarySales.CreateSalesHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, SalesHeader."Sell-to Customer No.");
        InvoiceHeader.SetHideValidationDialog(true);
        Assert.IsTrue(SalesShipmentHeader.Get(PostedShipmentNos[1]), 'The first shipment header must exist for compatible invoice preparation.');
        SalesGetShipmentFunctions.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(InvoiceHeader, SalesShipmentHeader);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Modify(true);
        LibrarySales.CreateSalesLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        Assert.AreEqual(4, SalesShipmentLine.Count(), 'Both shipments must contain both original item lines.');
        RetrieveSalesShipmentLines(InvoiceHeader, SalesShipmentLine);

        // [THEN] Each physical source line is retrieved once, with exactly its two correctly classified agents.
        VerifyRetrievedCombinedSalesLines(InvoiceHeader, SalesLines, Agents, PostedShipmentNos, InvoiceLineNos, ExpectedQuantities, ExpectedNetAmounts, ExpectedRates);
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving all four shipment lines must not post commission.');

        // [WHEN] The separate combined invoice is posted without another shipment.
        PostedInvoiceNo := LibrarySales.PostSalesDocument(InvoiceHeader, false, true);

        // [THEN] All eight entries retain their exact source, role, rate, quantity, and commission amount.
        VerifyPostedCombinedSalesLines(SalesHeader, InvoiceHeader, PostedInvoiceNo, SalesLines, Agents, PostedShipmentNos, InvoiceLineNos, ExpectedQuantities, ExpectedNetAmounts, ExpectedCommissionAmounts, ExpectedRates);
    end;

    local procedure VerifyRetrievedCombinedSalesLines(InvoiceHeader: Record "Sales Header"; SalesLines: array[2] of Record "Sales Line"; Agents: array[2] of Record "BET FN Agent"; PostedShipmentNos: array[2] of Code[20]; var InvoiceLineNos: array[2, 2] of Integer; ExpectedQuantities: array[2, 2] of Decimal; ExpectedNetAmounts: array[2, 2] of Decimal; ExpectedRates: array[2] of Decimal)
    var
        InvoiceLine: Record "Sales Line";
        DocumentCommissionLine: Record DocumentCommissionLine;
        ShipmentIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Shipment No.", "Shipment Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(4, InvoiceLine.Count(), 'The combined invoice must contain exactly four item lines.');
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do
            for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
                InvoiceLine.SetRange("Shipment No.", PostedShipmentNos[ShipmentIndex]);
                InvoiceLine.SetRange("Shipment Line No.", SalesLines[SourceLineIndex]."Line No.");
                Assert.AreEqual(1, InvoiceLine.Count(), 'Each distinct shipment and source line must occur once on the invoice.');
                Assert.IsTrue(InvoiceLine.FindFirst(), 'Each retrieved partial shipment line must exist.');
                InvoiceLineNos[ShipmentIndex, SourceLineIndex] := InvoiceLine."Line No.";
                Assert.AreNotEqual(SalesLines[SourceLineIndex]."Line No.", InvoiceLine."Line No.", 'Each invoice line must use a different number from its original source.');
                InvoiceLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex, SourceLineIndex]);
                InvoiceLine.TestField(Amount, ExpectedNetAmounts[ShipmentIndex, SourceLineIndex]);
                InvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ShipmentIndex, SourceLineIndex] * 1.19);
                DocumentCommissionLine.Reset();
                DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
                DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
                DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
                DocumentCommissionLine.SetRange("Source Document No.", InvoiceHeader."No.");
                DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
                Assert.AreEqual(2, DocumentCommissionLine.Count(), 'Each retrieved item line must retain exactly two commission assignments before agent filtering.');
                for AgentIndex := 1 to ArrayLen(Agents) do begin
                    DocumentCommissionLine.SetRange("Agent No.", Agents[AgentIndex].Code);
                    Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'Both original agents must survive shipment retrieval.');
                    DocumentCommissionLine.TestField("Commission Rate", ExpectedRates[AgentIndex]);
                    DocumentCommissionLine.TestField("Original Commission Rate", ExpectedRates[AgentIndex]);
                    DocumentCommissionLine.TestField("Main Agent", AgentIndex = 1);
                end;
            end;
    end;

    local procedure VerifyPostedCombinedSalesLines(SalesHeader: Record "Sales Header"; InvoiceHeader: Record "Sales Header"; PostedInvoiceNo: Code[20]; SalesLines: array[2] of Record "Sales Line"; Agents: array[2] of Record "BET FN Agent"; PostedShipmentNos: array[2] of Code[20]; InvoiceLineNos: array[2, 2] of Integer; ExpectedQuantities: array[2, 2] of Decimal; ExpectedNetAmounts: array[2, 2] of Decimal; ExpectedCommissionAmounts: array[2, 2, 2] of Decimal; ExpectedRates: array[2] of Decimal)
    var
        CommissionEntry: Record CommissionEntry;
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesShipmentLine: Record "Sales Shipment Line";
        ShipmentIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        CommissionEntry.Reset();
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(8, CommissionEntry.Count(), 'The combined invoice must create exactly eight entries before source or agent filtering.');
        CommissionEntry.SetRange("Source Document No.", SalesHeader."No.");
        Assert.AreEqual(8, CommissionEntry.Count(), 'Every entry must refer to the original order.');
        SalesInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Shipment No.", "Shipment Line No.");
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do
            for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
                Assert.IsTrue(SalesInvoiceLine.Get(PostedInvoiceNo, InvoiceLineNos[ShipmentIndex, SourceLineIndex]), 'Each posted combined invoice line must exist.');
                SalesInvoiceLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex, SourceLineIndex]);
                SalesInvoiceLine.TestField(Amount, ExpectedNetAmounts[ShipmentIndex, SourceLineIndex]);
                SalesInvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ShipmentIndex, SourceLineIndex] * 1.19);
                SalesInvoiceLine.TestField("Order No.", SalesHeader."No.");
                SalesInvoiceLine.TestField("Order Line No.", SalesLines[SourceLineIndex]."Line No.");
                SalesInvoiceLine.TestField("Shipment No.", PostedShipmentNos[ShipmentIndex]);
                SalesInvoiceLine.TestField("Shipment Line No.", SalesLines[SourceLineIndex]."Line No.");
                CommissionEntry.SetRange("Document Line No.", InvoiceLineNos[ShipmentIndex, SourceLineIndex]);
                for AgentIndex := 1 to ArrayLen(Agents) do begin
                    CommissionEntry.SetRange("Agent No.", Agents[AgentIndex].Code);
                    VerifyExactPostedEntry(CommissionEntry, SalesHeader."No.", InvoiceLineNos[ShipmentIndex, SourceLineIndex], ExpectedQuantities[ShipmentIndex, SourceLineIndex], ExpectedNetAmounts[ShipmentIndex, SourceLineIndex], ExpectedCommissionAmounts[ShipmentIndex, SourceLineIndex, AgentIndex], InvoiceHeader."No.", InvoiceLineNos[ShipmentIndex, SourceLineIndex], ExpectedRates[AgentIndex], AgentIndex = 1);
                end;
            end;
        CommissionEntry.SetRange("Document Line No.");
        for AgentIndex := 1 to ArrayLen(Agents) do begin
            CommissionEntry.SetRange("Agent No.", Agents[AgentIndex].Code);
            Assert.AreEqual(4, CommissionEntry.Count(), 'Each agent must have exactly one entry per physical source line.');
            CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
            CommissionEntry.TestField(Quantity, 18);
            CommissionEntry.TestField(Amount, 1400);
            CommissionEntry.TestField("Amount (LCY)", 1400);
            CommissionEntry.TestField("Amount Including VAT", 1666);
            CommissionEntry.TestField("Amount Including VAT (LCY)", 1666);
        end;
        SalesShipmentLine.Reset();
        SalesShipmentLine.SetLoadFields(Quantity, "Quantity Invoiced", "Qty. Shipped Not Invoiced");
        SalesShipmentLine.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        Assert.AreEqual(4, SalesShipmentLine.Count(), 'Invoice-only posting must preserve exactly the four original shipment lines.');
        for ShipmentIndex := 1 to ArrayLen(PostedShipmentNos) do
            for SourceLineIndex := 1 to ArrayLen(SalesLines) do begin
                Assert.IsTrue(SalesShipmentLine.Get(PostedShipmentNos[ShipmentIndex], SalesLines[SourceLineIndex]."Line No."), 'Each original physical shipment line must remain.');
                SalesShipmentLine.TestField(Quantity, ExpectedQuantities[ShipmentIndex, SourceLineIndex]);
                SalesShipmentLine.TestField("Quantity Invoiced", ExpectedQuantities[ShipmentIndex, SourceLineIndex]);
                SalesShipmentLine.TestField("Qty. Shipped Not Invoiced", 0);
            end;
    end;

    /// <summary>
    /// POST-02: Two partial sales invoices commission only their posted quantities.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure PartialSalesInvoicesCommissionOnlyPostedQuantity()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesInvoiceLine: Record "Sales Invoice Line";
        FirstInvoiceNo: Code[20];
        SecondInvoiceNo: Code[20];
        FirstEntryNo: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02: Posting 4 and then 6 of 10 units produces bases 400/600 and commissions 20/30.

        // [GIVEN] Ten units at price 100 and a fixed commission rate of 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        SalesLine.Validate(Quantity, 10);
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Validate("Qty. to Ship", 4);
        SalesLine.Validate("Qty. to Invoice", 4);
        SalesLine.Modify(true);
        SalesLine.TestField(Amount, 1000);
        SalesLine.TestField("Amount Including VAT", 1190);

        // [WHEN] Four units are shipped and invoiced through the normal posting path.
        FirstInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Only four units are provisioned and six units remain on the order.
        SalesInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT");
        Assert.IsTrue(SalesInvoiceLine.Get(FirstInvoiceNo, SalesLine."Line No."), 'The first partial sales invoice line must exist.');
        SalesInvoiceLine.TestField(Quantity, 4);
        SalesInvoiceLine.TestField(Amount, 400);
        SalesInvoiceLine.TestField("Amount Including VAT", 476);
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.SetRange("Document No.", FirstInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 4, 400, 20);
        CommissionEntry.TestField("Agent No.", Agent.Code);
        FirstEntryNo := CommissionEntry."Entry No.";
        Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No."), 'The partially invoiced sales order line must remain.');
        SalesLine.TestField(Quantity, 10);
        SalesLine.TestField("Quantity Shipped", 4);
        SalesLine.TestField("Quantity Invoiced", 4);
        SalesLine.TestField("Outstanding Quantity", 6);

        // [WHEN] The remaining six units are shipped and invoiced.
        SalesLine.Validate("Qty. to Ship", 6);
        SalesLine.Validate("Qty. to Invoice", 6);
        SalesLine.Modify(true);
        Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No."), 'The partially invoiced sales order must remain.');
        SecondInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] The second invoice commissions only the remainder and preserves the first entry.
        Assert.AreNotEqual(FirstInvoiceNo, SecondInvoiceNo, 'Each partial posting must create its own invoice.');
        Assert.IsTrue(SalesInvoiceLine.Get(SecondInvoiceNo, SalesLine."Line No."), 'The second partial sales invoice line must exist.');
        SalesInvoiceLine.TestField(Quantity, 6);
        SalesInvoiceLine.TestField(Amount, 600);
        SalesInvoiceLine.TestField("Amount Including VAT", 714);
        CommissionEntry.SetRange("Document No.", SecondInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 6, 600, 30);
        CommissionEntry.TestField("Agent No.", Agent.Code);
        CommissionEntry.SetRange("Document No.", FirstInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 4, 400, 20);
        CommissionEntry.TestField("Entry No.", FirstEntryNo);
        CommissionEntry.SetRange("Document No.");
        CommissionEntry.SetRange("Source Document No.", SalesLine."Document No.");
        Assert.AreEqual(2, CommissionEntry.Count(), 'The order must produce exactly two partial invoice entries.');
        CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
        CommissionEntry.TestField(Quantity, 10);
        CommissionEntry.TestField(Amount, 1000);
        CommissionEntry.TestField("Amount (LCY)", 1000);
        CommissionEntry.TestField("Amount Including VAT", 1190);
        CommissionEntry.TestField("Amount Including VAT (LCY)", 1190);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure PostSalesCrMemoCreatesNegativeCommissionEntry()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PostedCrMemoNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-01: A real sales credit memo produces exact negative amounts.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Fixed rate 5 and a deterministic net 100 / gross 119 return line.
        CreateFixedPostingAgent(BETFNAgent);

        // [GIVEN] Sales return order with agent
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, BETFNAgent.Code);

        // [WHEN] Post sales return order
        PostedCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Exactly one entry contains the negative posted base and commission.
        BETFNCommissionEntry.Reset();
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Sales Credit Memo");
        BETFNCommissionEntry.SetRange("Document No.", PostedCrMemoNo);
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'The credit memo must not create entries for unexpected agents.');
        BETFNCommissionEntry.SetRange("Agent No.", BETFNAgent.Code);
        VerifyExactPostedEntry(BETFNCommissionEntry, SalesLine."Document No.", SalesLine."Line No.", 1, -100, -5);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure PostSalesCrMemoTransfersCommissionCodeToPostedLine()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommission: Record "Commission";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        PostedCrMemoNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] E2b: Post sales credit memo transfers commission code from Sales Line to the successor field
        //                 "BETFN Commission Code" on Sales Cr.Memo Line and produces at least one Posted Doc Commission Line
        //                 counted by the successor FlowField "BETFN No. of Commission Lines".

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Agent and dedicated Commission
        CommissionScenario.CreateAgent(BETFNAgent);
        CommissionScenario.CreateCommission(BETFNCommission);

        // [GIVEN] Sales return order with agent and commission code on the sales line
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, GetDefaultSimpleLocationCode(), '');
        SalesHeader.Validate("BET FN Agent No", BETFNAgent.Code);
        SalesHeader.Modify(false);

        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindFirst() then begin
            SalesLine.Validate("BET FN Agent No", BETFNAgent.Code);
            SalesLine.Validate("BETFN Commission Code", BETFNCommission.Code);
            SalesLine.Modify(false);
        end;

        // [WHEN] Post sales return order
        PostedCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Successor field on Sales Cr.Memo Line is populated from Sales Line
        VerifyCreditCodeResult(PostedCrMemoNo, BETFNCommission.Code);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure PostSalesCrMemoWithoutCommissionLinesLeavesSuccessorFieldsBlank()
    var
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        PostedCommissionLine: Record PostedDocCommissionLine;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PostedCrMemoNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] E2c: Post sales credit memo without commission lines leaves successor fields blank.

        // [GIVEN] Setup FN demonstration data and a sales return order without commission lines
        Initialize();
        SalesScenario.CreateSingleLineSalesReturnOrder(SalesHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, '');
        SalesHeader.TestField("BET FN Agent No", '');
        SalesLine.TestField("BET FN Agent No", '');
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Sale);
        DocumentCommissionLine.SetRange("Source Document No.", SalesLine."Document No.");
        Assert.RecordIsEmpty(DocumentCommissionLine);

        // [WHEN] Post sales return order
        PostedCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN] Successor fields on Sales Cr.Memo Line remain blank and count no commission lines
        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", PostedCrMemoNo);
        SalesCrMemoLine.SetRange(Type, SalesCrMemoLine.Type::Item);
        Assert.RecordIsNotEmpty(SalesCrMemoLine);
        if SalesCrMemoLine.FindFirst() then begin
            SalesCrMemoLine.TestField(Quantity, 1);
            SalesCrMemoLine.TestField(Amount, 100);
            SalesCrMemoLine.TestField("Amount Including VAT", 119);
            SalesCrMemoLine.TestField("BETFN Commission Code", '');
            SalesCrMemoLine.CalcFields("BETFN No. of Commission Lines");
            Assert.IsTrue(SalesCrMemoLine."BETFN No. of Commission Lines" = 0, 'Expected no Posted Doc Commission Lines for the posted sales credit memo line.');
        end;
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Sales Credit Memo");
        CommissionEntry.SetRange("Document No.", PostedCrMemoNo);
        Assert.RecordIsEmpty(CommissionEntry);
        PostedCommissionLine.SetRange(Type, PostedCommissionLine.Type::Sale);
        PostedCommissionLine.SetRange("Posted Document No.", PostedCrMemoNo);
        Assert.RecordIsEmpty(PostedCommissionLine);
    end;

    [Test]
    procedure PostPurchInvoiceCreatesCommissionEntry()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommissionEntry: Record CommissionEntry;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-01 / DOC-01: Real purchase posting needs no test-created commission lines.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Fixed rate 5 and a deterministic net 100 / gross 119 order line.
        CreateFixedPostingAgent(BETFNAgent);

        // [GIVEN] Purchase order with agent
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, BETFNAgent.Code);

        // [WHEN] Post purchase order
        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] The posted line and automatically created commission are exact.
        PurchInvoiceLine.SetRange("Document No.", PostedInvoiceNo);
        PurchInvoiceLine.SetRange(Type, PurchInvoiceLine.Type::Item);
        Assert.AreEqual(1, PurchInvoiceLine.Count(), 'Exactly one posted purchase item line is expected.');
        PurchInvoiceLine.SetLoadFields(Amount, "Amount Including VAT", "BET FN Agent No", Quantity, Type);
        Assert.IsTrue(PurchInvoiceLine.FindFirst(), 'The posted purchase invoice line must exist.');
        PurchInvoiceLine.TestField(Quantity, 1);
        PurchInvoiceLine.TestField(Amount, 100);
        PurchInvoiceLine.TestField("Amount Including VAT", 119);
        PurchInvoiceLine.TestField("BET FN Agent No", BETFNAgent.Code);
        PurchInvoiceLine.CalcFields("BETFN No. of Commission Lines");
        PurchInvoiceLine.TestField("BETFN No. of Commission Lines", 1);
        BETFNCommissionEntry.Reset();
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Purchase Invoice");
        BETFNCommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'The purchase invoice must not create entries for unexpected agents.');
        BETFNCommissionEntry.SetRange("Agent No.", BETFNAgent.Code);
        VerifyExactPostedEntry(BETFNCommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 1, 100, 5);
    end;

    /// <summary>
    /// POST-02: Receipt alone creates no commission; later invoicing commissions the received quantity once.
    /// </summary>
    [Test]
    procedure PurchReceiptThenInvoiceCreatesCommissionOnlyOnce()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        LibraryUtility: Codeunit "Library - Utility";
        PostedReceiptNo: Code[20];
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02: Receiving ten units creates no commission until the later invoice creates exactly 50.

        // [GIVEN] Ten units at cost 100 and an existing main-agent commission line at rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, Agent.Code);
        PurchaseLine.Validate(Quantity, 10);
        PurchaseLine.Validate("Direct Unit Cost", 100);
        PurchaseLine.Validate("Qty. to Receive", 10);
        PurchaseLine.Validate("Qty. to Invoice", 0);
        PurchaseLine.Modify(true);
        PurchaseLine.TestField(Amount, 1000);
        PurchaseLine.TestField("Amount Including VAT", 1190);
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseHeader."No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The receipt fixture must have one commission-bearing source line.');
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source commission line must exist before receipt.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);

        // [WHEN] All ten units are received without invoicing.
        PostedReceiptNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [THEN] A real receipt exists, the order is not invoiced, and no commission entry exists yet.
        PurchReceiptLine.SetLoadFields(Quantity, "Quantity Invoiced", "Order No.", "Order Line No.");
        Assert.IsTrue(PurchReceiptLine.Get(PostedReceiptNo, PurchaseLine."Line No."), 'The posted purchase receipt line must exist.');
        PurchReceiptLine.TestField(Quantity, 10);
        PurchReceiptLine.TestField("Quantity Invoiced", 0);
        PurchReceiptLine.TestField("Order No.", PurchaseLine."Document No.");
        PurchReceiptLine.TestField("Order Line No.", PurchaseLine."Line No.");
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'The received purchase order line must remain for invoicing.');
        PurchaseLine.TestField(Quantity, 10);
        PurchaseLine.TestField("Quantity Received", 10);
        PurchaseLine.TestField("Quantity Invoiced", 0);
        PurchaseLine.TestField("Qty. Rcd. Not Invoiced", 10);
        PurchaseLine.TestField("Outstanding Quantity", 0);
        CommissionEntry.SetRange("Source Document No.", PurchaseLine."Document No.");
        Assert.AreEqual(0, CommissionEntry.Count(), 'Receipt without invoicing must not create commission entries.');
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Receipt must preserve the source commission line for later invoicing.');
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source commission line must survive receipt.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);

        // [WHEN] The already received quantity is invoiced without another receipt.
        Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No."), 'The received purchase order must remain for invoicing.');
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify(true);
        PurchaseLine.Validate("Qty. to Receive", 0);
        PurchaseLine.Validate("Qty. to Invoice", 10);
        PurchaseLine.Modify(true);
        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, false, true);

        // [THEN] The invoice and commission contain ten units exactly once, with no second receipt.
        PurchInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.");
        Assert.IsTrue(PurchInvoiceLine.Get(PostedInvoiceNo, PurchaseLine."Line No."), 'The invoice for the existing purchase receipt must exist.');
        PurchInvoiceLine.TestField(Quantity, 10);
        PurchInvoiceLine.TestField(Amount, 1000);
        PurchInvoiceLine.TestField("Amount Including VAT", 1190);
        PurchInvoiceLine.TestField("Order No.", PurchaseLine."Document No.");
        PurchInvoiceLine.TestField("Order Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, CommissionEntry.Count(), 'The source order must produce only one commission entry across both posting stages.');
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 10, 1000, 50);
        PurchReceiptLine.SetRange("Order No.", PurchaseLine."Document No.");
        PurchReceiptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, PurchReceiptLine.Count(), 'Invoice-only posting must not create a second receipt line.');
        Assert.IsTrue(PurchReceiptLine.Get(PostedReceiptNo, PurchaseLine."Line No."), 'The original purchase receipt must remain.');
        PurchReceiptLine.TestField(Quantity, 10);
        PurchReceiptLine.TestField("Quantity Invoiced", 10);
    end;

    /// <summary>
    /// POST-02-GET-PURCH: Invoicing a receipt preserves commission across different order and invoice line numbers.
    /// </summary>
    [Test]
    procedure GetPurchReceiptLinesPreservesCommissionSource()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        InvoiceHeader: Record "Purchase Header";
        InvoiceLine: Record "Purchase Line";
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        LibraryUtility: Codeunit "Library - Utility";
        PostedReceiptNo: Code[20];
        PostedInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-GET-PURCH: Get Receipt Lines transfers rate 5 and invoices ten units exactly once.

        // [GIVEN] Ten received, uninvoiced units at cost 100 and a source main agent with rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, Agent.Code);
        PurchaseLine.Validate(Quantity, 10);
        PurchaseLine.Validate("Direct Unit Cost", 100);
        PurchaseLine.Validate("Qty. to Receive", 10);
        PurchaseLine.Validate("Qty. to Invoice", 0);
        PurchaseLine.Modify(true);
        PostedReceiptNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);
        CommissionEntry.SetRange("Source Document No.", PurchaseLine."Document No.");
        Assert.AreEqual(0, CommissionEntry.Count(), 'The receipt must not create commission before invoicing.');
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The received source order line must retain exactly one commission assignment.');
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The original commission assignment must exist before retrieving receipt lines.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Original Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);

        // [GIVEN] A separate invoice without a header agent and with a preceding blank line.
        LibraryPurchase.CreatePurchHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, PurchaseHeader."Buy-from Vendor No.");
        InvoiceHeader.SetHideValidationDialog(true);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(InvoiceHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        InvoiceHeader.Modify(true);
        LibraryPurchase.CreatePurchaseLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);

        // [WHEN] The real receipt is retrieved through the standard invoice-line creation path.
        PurchReceiptLine.SetRange("Document No.", PostedReceiptNo);
        PurchReceiptLine.SetRange("Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, PurchReceiptLine.Count(), 'Exactly one source receipt line must be selected.');
        Assert.IsTrue(PurchReceiptLine.FindFirst(), 'The source receipt line must exist before retrieval.');
        PurchReceiptLine.TestField("Qty. Rcd. Not Invoiced", 10);
        RetrievePurchaseReceiptLines(InvoiceHeader, PurchReceiptLine);

        // [THEN] The new invoice line retains the source link and its copied commission, despite renumbering.
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Receipt No.", "Receipt Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(1, InvoiceLine.Count(), 'Get Receipt Lines must create exactly one item invoice line.');
        Assert.IsTrue(InvoiceLine.FindFirst(), 'The retrieved receipt invoice line must exist.');
        Assert.AreNotEqual(PurchaseLine."Line No.", InvoiceLine."Line No.", 'The fixture must exercise different source and target line numbers.');
        InvoiceLine.TestField(Quantity, 10);
        InvoiceLine.TestField(Amount, 1000);
        InvoiceLine.TestField("Amount Including VAT", 1190);
        InvoiceLine.TestField("Receipt No.", PostedReceiptNo);
        InvoiceLine.TestField("Receipt Line No.", PurchaseLine."Line No.");
        DocumentCommissionLine.Reset();
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", InvoiceLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The retrieved invoice line must have exactly one copied commission assignment.');
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source agent must be copied to the separate invoice line.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Original Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving receipt lines must not post commission entries.');

        // [WHEN] The separate invoice is posted without another receipt.
        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(InvoiceHeader, false, true);

        // [THEN] Posted amounts, both source identities, and commission 50 are exact and unique.
        PurchInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Receipt No.", "Receipt Line No.");
        Assert.IsTrue(PurchInvoiceLine.Get(PostedInvoiceNo, InvoiceLine."Line No."), 'The posted invoice line for the retrieved receipt must exist.');
        PurchInvoiceLine.TestField(Quantity, 10);
        PurchInvoiceLine.TestField(Amount, 1000);
        PurchInvoiceLine.TestField("Amount Including VAT", 1190);
        PurchInvoiceLine.TestField("Order No.", PurchaseLine."Document No.");
        PurchInvoiceLine.TestField("Order Line No.", PurchaseLine."Line No.");
        PurchInvoiceLine.TestField("Receipt No.", PostedReceiptNo);
        PurchInvoiceLine.TestField("Receipt Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, CommissionEntry.Count(), 'The original order must produce only one commission entry.');
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", InvoiceLine."Line No.", 10, 1000, 50, InvoiceLine."Document No.", InvoiceLine."Line No.");
        PurchReceiptLine.Reset();
        PurchReceiptLine.SetLoadFields(Quantity, "Quantity Invoiced");
        PurchReceiptLine.SetRange("Order No.", PurchaseLine."Document No.");
        PurchReceiptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, PurchReceiptLine.Count(), 'Posting the separate invoice must not create a second receipt.');
        Assert.IsTrue(PurchReceiptLine.Get(PostedReceiptNo, PurchaseLine."Line No."), 'The original receipt line must remain.');
        PurchReceiptLine.TestField(Quantity, 10);
        PurchReceiptLine.TestField("Quantity Invoiced", 10);
    end;

    /// <summary>
    /// POST-02-COMBINE-PURCH: One invoice commissions two partial receipts separately and exactly once.
    /// </summary>
    [Test]
    procedure CombinedPurchReceiptsCommissionEachQuantityOnce()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        InvoiceHeader: Record "Purchase Header";
        InvoiceLine: Record "Purchase Line";
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        LibraryUtility: Codeunit "Library - Utility";
        PostedReceiptNos: array[2] of Code[20];
        InvoiceLineNos: array[2] of Integer;
        ExpectedQuantities: array[2] of Decimal;
        ExpectedNetAmounts: array[2] of Decimal;
        ExpectedCommissionAmounts: array[2] of Decimal;
        PostedInvoiceNo: Code[20];
        ReceiptIndex: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-COMBINE-PURCH: Receipts of four and six units produce one invoice and commissions 20/30.

        // [GIVEN] Ten units at cost 100 and one source main agent with rate 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, Agent.Code);
        PurchaseLine.Validate(Quantity, 10);
        PurchaseLine.Validate("Direct Unit Cost", 100);
        PurchaseLine.Modify(true);
        ExpectedQuantities[1] := 4;
        ExpectedQuantities[2] := 6;
        ExpectedNetAmounts[1] := 400;
        ExpectedNetAmounts[2] := 600;
        ExpectedCommissionAmounts[1] := 20;
        ExpectedCommissionAmounts[2] := 30;
        DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
        DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
        DocumentCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
        DocumentCommissionLine.SetRange("Source Document No.", PurchaseLine."Document No.");
        DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'The source order line must have exactly one commission assignment.');
        DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
        Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The source main-agent commission must exist.');
        DocumentCommissionLine.TestField("Commission Rate", 5);
        DocumentCommissionLine.TestField("Main Agent", true);
        CommissionEntry.SetRange("Source Document No.", PurchaseLine."Document No.");

        // [WHEN] Four and then six units are received without invoicing.
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do begin
            Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'The source order line must remain before each receipt.');
            PurchaseLine.Validate("Qty. to Receive", ExpectedQuantities[ReceiptIndex]);
            PurchaseLine.Validate("Qty. to Invoice", 0);
            PurchaseLine.Modify(true);
            Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No."), 'The source order must remain before each receipt.');
            PostedReceiptNos[ReceiptIndex] := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);
            Assert.AreEqual(0, CommissionEntry.Count(), 'Neither partial receipt may post commission before invoicing.');
        end;
        Assert.AreNotEqual(PostedReceiptNos[1], PostedReceiptNos[2], 'The fixture must create two different receipts.');
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'The received source order line must remain for invoicing.');
        PurchaseLine.TestField("Quantity Received", 10);
        PurchaseLine.TestField("Quantity Invoiced", 0);
        PurchaseLine.TestField("Qty. Rcd. Not Invoiced", 10);
        Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Both receipts must preserve the single source commission assignment.');

        // [GIVEN] A separate invoice without a header agent and with different target line numbers.
        LibraryPurchase.CreatePurchHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, PurchaseHeader."Buy-from Vendor No.");
        InvoiceHeader.SetHideValidationDialog(true);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(InvoiceHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        InvoiceHeader.Modify(true);
        LibraryPurchase.CreatePurchaseLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
        PurchReceiptLine.SetRange("Order No.", PurchaseLine."Document No.");
        PurchReceiptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
        PurchReceiptLine.SetRange(Type, PurchReceiptLine.Type::Item);
        Assert.AreEqual(2, PurchReceiptLine.Count(), 'Exactly the two uninvoiced partial receipt lines must be selected.');

        // [WHEN] Both real receipts are retrieved in one standard Get Receipt Lines call.
        RetrievePurchaseReceiptLines(InvoiceHeader, PurchReceiptLine);

        // [THEN] Each receipt has its own invoice line and exactly one copied commission assignment.
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Receipt No.", "Receipt Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(2, InvoiceLine.Count(), 'The combined invoice must contain exactly two item lines.');
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do begin
            InvoiceLine.SetRange("Receipt No.", PostedReceiptNos[ReceiptIndex]);
            Assert.AreEqual(1, InvoiceLine.Count(), 'Each partial receipt must occur exactly once on the invoice.');
            Assert.IsTrue(InvoiceLine.FindFirst(), 'The invoice line for each partial receipt must exist.');
            InvoiceLineNos[ReceiptIndex] := InvoiceLine."Line No.";
            Assert.AreNotEqual(PurchaseLine."Line No.", InvoiceLine."Line No.", 'The invoice line must not reuse the original order line number.');
            InvoiceLine.TestField("Receipt Line No.", PurchaseLine."Line No.");
            InvoiceLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex]);
            InvoiceLine.TestField(Amount, ExpectedNetAmounts[ReceiptIndex]);
            InvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ReceiptIndex] * 1.19);
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
            DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
            DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
            DocumentCommissionLine.SetRange("Source Document No.", InvoiceHeader."No.");
            DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
            Assert.AreEqual(1, DocumentCommissionLine.Count(), 'Each retrieved line must have exactly one copied commission assignment.');
            DocumentCommissionLine.SetRange("Agent No.", Agent.Code);
            Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'The original agent must be copied to each retrieved line.');
            DocumentCommissionLine.TestField("Commission Rate", 5);
            DocumentCommissionLine.TestField("Original Commission Rate", 5);
            DocumentCommissionLine.TestField("Main Agent", true);
        end;
        Assert.AreNotEqual(InvoiceLineNos[1], InvoiceLineNos[2], 'The two partial receipts must use different invoice lines.');
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving both receipts must not post commission entries.');

        // [WHEN] The combined invoice is posted without another receipt.
        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(InvoiceHeader, false, true);

        // [THEN] Both quantities and sources remain separate and the total commission is exactly 50.
        CommissionEntry.Reset();
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(2, CommissionEntry.Count(), 'The combined invoice must create exactly two commission entries before agent filtering.');
        CommissionEntry.SetRange("Source Document No.", PurchaseLine."Document No.");
        CommissionEntry.SetRange("Agent No.", Agent.Code);
        Assert.AreEqual(2, CommissionEntry.Count(), 'Both entries must belong to the original order and agent.');
        PurchInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Receipt No.", "Receipt Line No.");
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do begin
            Assert.IsTrue(PurchInvoiceLine.Get(PostedInvoiceNo, InvoiceLineNos[ReceiptIndex]), 'Each posted combined invoice line must exist.');
            PurchInvoiceLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex]);
            PurchInvoiceLine.TestField(Amount, ExpectedNetAmounts[ReceiptIndex]);
            PurchInvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ReceiptIndex] * 1.19);
            PurchInvoiceLine.TestField("Order No.", PurchaseLine."Document No.");
            PurchInvoiceLine.TestField("Order Line No.", PurchaseLine."Line No.");
            PurchInvoiceLine.TestField("Receipt No.", PostedReceiptNos[ReceiptIndex]);
            PurchInvoiceLine.TestField("Receipt Line No.", PurchaseLine."Line No.");
            CommissionEntry.SetRange("Document Line No.", InvoiceLineNos[ReceiptIndex]);
            VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", InvoiceLineNos[ReceiptIndex], ExpectedQuantities[ReceiptIndex], ExpectedNetAmounts[ReceiptIndex], ExpectedCommissionAmounts[ReceiptIndex], InvoiceHeader."No.", InvoiceLineNos[ReceiptIndex]);
        end;
        CommissionEntry.SetRange("Document Line No.");
        CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
        CommissionEntry.TestField(Quantity, 10);
        CommissionEntry.TestField(Amount, 1000);
        CommissionEntry.TestField("Amount (LCY)", 1000);
        CommissionEntry.TestField("Amount Including VAT", 1190);
        CommissionEntry.TestField("Amount Including VAT (LCY)", 1190);
        PurchReceiptLine.Reset();
        PurchReceiptLine.SetLoadFields(Quantity, "Quantity Invoiced", "Qty. Rcd. Not Invoiced");
        PurchReceiptLine.SetRange("Order No.", PurchaseLine."Document No.");
        PurchReceiptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
        Assert.AreEqual(2, PurchReceiptLine.Count(), 'Posting the combined invoice must not create another receipt.');
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do begin
            Assert.IsTrue(PurchReceiptLine.Get(PostedReceiptNos[ReceiptIndex], PurchaseLine."Line No."), 'Each original partial receipt must remain.');
            PurchReceiptLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex]);
            PurchReceiptLine.TestField("Quantity Invoiced", ExpectedQuantities[ReceiptIndex]);
            PurchReceiptLine.TestField("Qty. Rcd. Not Invoiced", 0);
        end;
    end;

    /// <summary>
    /// POST-02-MULTI-PURCH: Combined partial receipts preserve two source lines and both agent commissions.
    /// </summary>
    [Test]
    procedure CombinedPurchLinesKeepMainAndSubAgentCommission()
    var
        Agents: array[2] of Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLines: array[2] of Record "Purchase Line";
        InvoiceHeader: Record "Purchase Header";
        InvoiceLine: Record "Purchase Line";
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        LibraryUtility: Codeunit "Library - Utility";
        PostedReceiptNos: array[2] of Code[20];
        InvoiceLineNos: array[2, 2] of Integer;
        ExpectedQuantities: array[2, 2] of Decimal;
        ExpectedNetAmounts: array[2, 2] of Decimal;
        ExpectedCommissionAmounts: array[2, 2, 2] of Decimal;
        ExpectedRates: array[2] of Decimal;
        PostedInvoiceNo: Code[20];
        ReceiptIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02-MULTI-PURCH: Four retrieved item lines retain main rate 5 and assigned subagent rate 2.

        // [GIVEN] Two distinct source lines, one main agent, and a subagent whose assignment overrides its own rate.
        Initialize();
        CreateFixedPostingAgents(Agents[1], Agents[2]);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLines[1], Agents[1].Code);
        PurchaseLines[1].Validate(Quantity, 10);
        PurchaseLines[1].Validate("Direct Unit Cost", 100);
        PurchaseLines[1].Modify(true);
        LibraryPurchase.CreatePurchaseLine(PurchaseLines[2], PurchaseHeader, PurchaseLines[2].Type::Item, PurchaseLines[1]."No.", 8);
        PurchaseLines[2].Validate("Location Code", PurchaseLines[1]."Location Code");
        PurchaseLines[2].Validate("Variant Code", PurchaseLines[1]."Variant Code");
        PurchaseLines[2].Validate("VAT Prod. Posting Group", PurchaseLines[1]."VAT Prod. Posting Group");
        PurchaseLines[2].Validate("Direct Unit Cost", 50);
        PurchaseLines[2].Validate("Line Discount %", 0);
        PurchaseLines[2].Validate("Inv. Discount Amount", 0);
        PurchaseLines[2].Validate("Allow Invoice Disc.", false);
        PurchaseLines[2].Validate("BET FN Agent No", Agents[1].Code);
        PurchaseLines[2].Modify(true);
        Assert.AreNotEqual(PurchaseLines[1]."Line No.", PurchaseLines[2]."Line No.", 'The fixture must contain two different original purchase order lines.');
        PurchaseLines[1].TestField(Amount, 1000);
        PurchaseLines[2].TestField(Amount, 400);
        ExpectedQuantities[1, 1] := 4;
        ExpectedQuantities[2, 1] := 6;
        ExpectedQuantities[1, 2] := 3;
        ExpectedQuantities[2, 2] := 5;
        ExpectedNetAmounts[1, 1] := 400;
        ExpectedNetAmounts[2, 1] := 600;
        ExpectedNetAmounts[1, 2] := 150;
        ExpectedNetAmounts[2, 2] := 250;
        ExpectedRates[1] := 5;
        ExpectedRates[2] := 2;
        ExpectedCommissionAmounts[1, 1, 1] := 20;
        ExpectedCommissionAmounts[2, 1, 1] := 30;
        ExpectedCommissionAmounts[1, 2, 1] := 7.5;
        ExpectedCommissionAmounts[2, 2, 1] := 12.5;
        ExpectedCommissionAmounts[1, 1, 2] := 8;
        ExpectedCommissionAmounts[2, 1, 2] := 12;
        ExpectedCommissionAmounts[1, 2, 2] := 3;
        ExpectedCommissionAmounts[2, 2, 2] := 5;
        for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
            DocumentCommissionLine.Reset();
            DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
            DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
            DocumentCommissionLine.SetRange("Source Document Type", PurchaseHeader."Document Type");
            DocumentCommissionLine.SetRange("Source Document No.", PurchaseHeader."No.");
            DocumentCommissionLine.SetRange("Source Document Line No.", PurchaseLines[SourceLineIndex]."Line No.");
            Assert.AreEqual(2, DocumentCommissionLine.Count(), 'Each original purchase line must have exactly the main and subagent assignments.');
            for AgentIndex := 1 to ArrayLen(Agents) do begin
                DocumentCommissionLine.SetRange("Agent No.", Agents[AgentIndex].Code);
                Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'Each source agent assignment must exist.');
                DocumentCommissionLine.TestField("Commission Rate", ExpectedRates[AgentIndex]);
                DocumentCommissionLine.TestField("Original Commission Rate", ExpectedRates[AgentIndex]);
                DocumentCommissionLine.TestField("Main Agent", AgentIndex = 1);
            end;
        end;
        CommissionEntry.SetRange("Source Document No.", PurchaseHeader."No.");

        // [WHEN] Both source lines are received in two unequal parts, without invoicing.
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do begin
            for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
                Assert.IsTrue(PurchaseLines[SourceLineIndex].Get(PurchaseHeader."Document Type", PurchaseHeader."No.", PurchaseLines[SourceLineIndex]."Line No."), 'Each original purchase line must remain before receipt.');
                PurchaseLines[SourceLineIndex].Validate("Qty. to Receive", ExpectedQuantities[ReceiptIndex, SourceLineIndex]);
                PurchaseLines[SourceLineIndex].Validate("Qty. to Invoice", 0);
                PurchaseLines[SourceLineIndex].Modify(true);
            end;
            Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No."), 'The source order must remain before each partial receipt.');
            PostedReceiptNos[ReceiptIndex] := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);
            Assert.AreEqual(0, CommissionEntry.Count(), 'Receiving either source line must not post commission before invoicing.');
        end;
        Assert.AreNotEqual(PostedReceiptNos[1], PostedReceiptNos[2], 'The two partial receipt numbers must differ.');
        for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
            Assert.IsTrue(PurchaseLines[SourceLineIndex].Get(PurchaseHeader."Document Type", PurchaseHeader."No.", PurchaseLines[SourceLineIndex]."Line No."), 'Each received source line must remain for invoice retrieval.');
            PurchaseLines[SourceLineIndex].TestField("Quantity Received", PurchaseLines[SourceLineIndex].Quantity);
            PurchaseLines[SourceLineIndex].TestField("Quantity Invoiced", 0);
            PurchaseLines[SourceLineIndex].TestField("Qty. Rcd. Not Invoiced", PurchaseLines[SourceLineIndex].Quantity);
        end;
        LibraryPurchase.CreatePurchHeader(InvoiceHeader, InvoiceHeader."Document Type"::Invoice, PurchaseHeader."Buy-from Vendor No.");
        InvoiceHeader.SetHideValidationDialog(true);
        InvoiceHeader.Validate("Posting Date", 20260115D);
        InvoiceHeader.Validate("Prices Including VAT", false);
        InvoiceHeader.Validate("Currency Code", '');
        InvoiceHeader.Validate("BET FN Agent No", '');
        InvoiceHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(InvoiceHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        InvoiceHeader.Modify(true);
        LibraryPurchase.CreatePurchaseLine(InvoiceLine, InvoiceHeader, InvoiceLine.Type::" ", '', 0);
        PurchReceiptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchReceiptLine.SetRange(Type, PurchReceiptLine.Type::Item);
        Assert.AreEqual(4, PurchReceiptLine.Count(), 'Both receipts must contain both original item lines.');
        RetrievePurchaseReceiptLines(InvoiceHeader, PurchReceiptLine);

        // [THEN] Each physical source line is retrieved once, with exactly its two correctly classified agents.
        VerifyRetrievedCombinedPurchLines(InvoiceHeader, PurchaseLines, Agents, PostedReceiptNos, InvoiceLineNos, ExpectedQuantities, ExpectedNetAmounts, ExpectedRates);
        Assert.AreEqual(0, CommissionEntry.Count(), 'Retrieving all four receipt lines must not post commission.');

        // [WHEN] The separate combined invoice is posted without another receipt.
        PostedInvoiceNo := LibraryPurchase.PostPurchaseDocument(InvoiceHeader, false, true);

        // [THEN] All eight entries retain their exact source, role, rate, quantity, and commission amount.
        VerifyPostedCombinedPurchLines(PurchaseHeader, InvoiceHeader, PostedInvoiceNo, PurchaseLines, Agents, PostedReceiptNos, InvoiceLineNos, ExpectedQuantities, ExpectedNetAmounts, ExpectedCommissionAmounts, ExpectedRates);
    end;

    local procedure VerifyRetrievedCombinedPurchLines(InvoiceHeader: Record "Purchase Header"; PurchaseLines: array[2] of Record "Purchase Line"; Agents: array[2] of Record "BET FN Agent"; PostedReceiptNos: array[2] of Code[20]; var InvoiceLineNos: array[2, 2] of Integer; ExpectedQuantities: array[2, 2] of Decimal; ExpectedNetAmounts: array[2, 2] of Decimal; ExpectedRates: array[2] of Decimal)
    var
        InvoiceLine: Record "Purchase Line";
        DocumentCommissionLine: Record DocumentCommissionLine;
        ReceiptIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        InvoiceLine.Reset();
        InvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Receipt No.", "Receipt Line No.");
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(4, InvoiceLine.Count(), 'The combined invoice must contain exactly four item lines.');
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do
            for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
                InvoiceLine.SetRange("Receipt No.", PostedReceiptNos[ReceiptIndex]);
                InvoiceLine.SetRange("Receipt Line No.", PurchaseLines[SourceLineIndex]."Line No.");
                Assert.AreEqual(1, InvoiceLine.Count(), 'Each distinct receipt and source line must occur once on the invoice.');
                Assert.IsTrue(InvoiceLine.FindFirst(), 'Each retrieved partial receipt line must exist.');
                InvoiceLineNos[ReceiptIndex, SourceLineIndex] := InvoiceLine."Line No.";
                Assert.AreNotEqual(PurchaseLines[SourceLineIndex]."Line No.", InvoiceLine."Line No.", 'Each invoice line must use a different number from its original source.');
                InvoiceLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex, SourceLineIndex]);
                InvoiceLine.TestField(Amount, ExpectedNetAmounts[ReceiptIndex, SourceLineIndex]);
                InvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ReceiptIndex, SourceLineIndex] * 1.19);
                DocumentCommissionLine.Reset();
                DocumentCommissionLine.SetLoadFields("Commission Rate", "Original Commission Rate", "Main Agent");
                DocumentCommissionLine.SetRange(Type, DocumentCommissionLine.Type::Purchase);
                DocumentCommissionLine.SetRange("Source Document Type", InvoiceHeader."Document Type");
                DocumentCommissionLine.SetRange("Source Document No.", InvoiceHeader."No.");
                DocumentCommissionLine.SetRange("Source Document Line No.", InvoiceLine."Line No.");
                Assert.AreEqual(2, DocumentCommissionLine.Count(), 'Each retrieved item line must retain exactly two commission assignments before agent filtering.');
                for AgentIndex := 1 to ArrayLen(Agents) do begin
                    DocumentCommissionLine.SetRange("Agent No.", Agents[AgentIndex].Code);
                    Assert.IsTrue(DocumentCommissionLine.FindFirst(), 'Both original agents must survive receipt retrieval.');
                    DocumentCommissionLine.TestField("Commission Rate", ExpectedRates[AgentIndex]);
                    DocumentCommissionLine.TestField("Original Commission Rate", ExpectedRates[AgentIndex]);
                    DocumentCommissionLine.TestField("Main Agent", AgentIndex = 1);
                end;
            end;
    end;

    local procedure VerifyPostedCombinedPurchLines(PurchaseHeader: Record "Purchase Header"; InvoiceHeader: Record "Purchase Header"; PostedInvoiceNo: Code[20]; PurchaseLines: array[2] of Record "Purchase Line"; Agents: array[2] of Record "BET FN Agent"; PostedReceiptNos: array[2] of Code[20]; InvoiceLineNos: array[2, 2] of Integer; ExpectedQuantities: array[2, 2] of Decimal; ExpectedNetAmounts: array[2, 2] of Decimal; ExpectedCommissionAmounts: array[2, 2, 2] of Decimal; ExpectedRates: array[2] of Decimal)
    var
        CommissionEntry: Record CommissionEntry;
        PurchInvoiceLine: Record "Purch. Inv. Line";
        PurchReceiptLine: Record "Purch. Rcpt. Line";
        ReceiptIndex: Integer;
        SourceLineIndex: Integer;
        AgentIndex: Integer;
    begin
        CommissionEntry.Reset();
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(8, CommissionEntry.Count(), 'The combined invoice must create exactly eight entries before source or agent filtering.');
        CommissionEntry.SetRange("Source Document No.", PurchaseHeader."No.");
        Assert.AreEqual(8, CommissionEntry.Count(), 'Every entry must refer to the original purchase order.');
        PurchInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT", "Order No.", "Order Line No.", "Receipt No.", "Receipt Line No.");
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do
            for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
                Assert.IsTrue(PurchInvoiceLine.Get(PostedInvoiceNo, InvoiceLineNos[ReceiptIndex, SourceLineIndex]), 'Each posted combined invoice line must exist.');
                PurchInvoiceLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex, SourceLineIndex]);
                PurchInvoiceLine.TestField(Amount, ExpectedNetAmounts[ReceiptIndex, SourceLineIndex]);
                PurchInvoiceLine.TestField("Amount Including VAT", ExpectedNetAmounts[ReceiptIndex, SourceLineIndex] * 1.19);
                PurchInvoiceLine.TestField("Order No.", PurchaseHeader."No.");
                PurchInvoiceLine.TestField("Order Line No.", PurchaseLines[SourceLineIndex]."Line No.");
                PurchInvoiceLine.TestField("Receipt No.", PostedReceiptNos[ReceiptIndex]);
                PurchInvoiceLine.TestField("Receipt Line No.", PurchaseLines[SourceLineIndex]."Line No.");
                CommissionEntry.SetRange("Document Line No.", InvoiceLineNos[ReceiptIndex, SourceLineIndex]);
                for AgentIndex := 1 to ArrayLen(Agents) do begin
                    CommissionEntry.SetRange("Agent No.", Agents[AgentIndex].Code);
                    VerifyExactPostedEntry(CommissionEntry, PurchaseHeader."No.", InvoiceLineNos[ReceiptIndex, SourceLineIndex], ExpectedQuantities[ReceiptIndex, SourceLineIndex], ExpectedNetAmounts[ReceiptIndex, SourceLineIndex], ExpectedCommissionAmounts[ReceiptIndex, SourceLineIndex, AgentIndex], InvoiceHeader."No.", InvoiceLineNos[ReceiptIndex, SourceLineIndex], ExpectedRates[AgentIndex], AgentIndex = 1);
                end;
            end;
        CommissionEntry.SetRange("Document Line No.");
        for AgentIndex := 1 to ArrayLen(Agents) do begin
            CommissionEntry.SetRange("Agent No.", Agents[AgentIndex].Code);
            Assert.AreEqual(4, CommissionEntry.Count(), 'Each agent must have exactly one entry per physical source line.');
            CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
            CommissionEntry.TestField(Quantity, 18);
            CommissionEntry.TestField(Amount, 1400);
            CommissionEntry.TestField("Amount (LCY)", 1400);
            CommissionEntry.TestField("Amount Including VAT", 1666);
            CommissionEntry.TestField("Amount Including VAT (LCY)", 1666);
        end;
        PurchReceiptLine.Reset();
        PurchReceiptLine.SetLoadFields(Quantity, "Quantity Invoiced", "Qty. Rcd. Not Invoiced");
        PurchReceiptLine.SetRange("Order No.", PurchaseHeader."No.");
        PurchReceiptLine.SetRange(Type, PurchReceiptLine.Type::Item);
        Assert.AreEqual(4, PurchReceiptLine.Count(), 'Invoice-only posting must preserve exactly the four original receipt lines.');
        for ReceiptIndex := 1 to ArrayLen(PostedReceiptNos) do
            for SourceLineIndex := 1 to ArrayLen(PurchaseLines) do begin
                Assert.IsTrue(PurchReceiptLine.Get(PostedReceiptNos[ReceiptIndex], PurchaseLines[SourceLineIndex]."Line No."), 'Each original physical receipt line must remain.');
                PurchReceiptLine.TestField(Quantity, ExpectedQuantities[ReceiptIndex, SourceLineIndex]);
                PurchReceiptLine.TestField("Quantity Invoiced", ExpectedQuantities[ReceiptIndex, SourceLineIndex]);
                PurchReceiptLine.TestField("Qty. Rcd. Not Invoiced", 0);
            end;
    end;

    /// <summary>
    /// POST-02: Two partial purchase invoices commission only their posted quantities.
    /// </summary>
    [Test]
    procedure PartialPurchInvoicesCommissionOnlyPostedQuantity()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchInvoiceLine: Record "Purch. Inv. Line";
        LibraryUtility: Codeunit "Library - Utility";
        FirstInvoiceNo: Code[20];
        SecondInvoiceNo: Code[20];
        FirstEntryNo: Integer;
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-02: Receiving and invoicing 4 and then 6 units produces bases 400/600 and commissions 20/30.

        // [GIVEN] Ten units at cost 100 and a fixed commission rate of 5.
        Initialize();
        CreateFixedPostingAgent(Agent);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, Agent.Code);
        PurchaseLine.Validate(Quantity, 10);
        PurchaseLine.Validate("Direct Unit Cost", 100);
        PurchaseLine.Validate("Qty. to Receive", 4);
        PurchaseLine.Validate("Qty. to Invoice", 4);
        PurchaseLine.Modify(true);
        PurchaseLine.TestField(Amount, 1000);
        PurchaseLine.TestField("Amount Including VAT", 1190);

        // [WHEN] Four units are received and invoiced through the normal posting path.
        FirstInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] Only four units are provisioned and six units remain on the order.
        PurchInvoiceLine.SetLoadFields(Quantity, Amount, "Amount Including VAT");
        Assert.IsTrue(PurchInvoiceLine.Get(FirstInvoiceNo, PurchaseLine."Line No."), 'The first partial purchase invoice line must exist.');
        PurchInvoiceLine.TestField(Quantity, 4);
        PurchInvoiceLine.TestField(Amount, 400);
        PurchInvoiceLine.TestField("Amount Including VAT", 476);
        CommissionEntry.SetRange("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CommissionEntry.SetRange("Document No.", FirstInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 4, 400, 20);
        CommissionEntry.TestField("Agent No.", Agent.Code);
        FirstEntryNo := CommissionEntry."Entry No.";
        Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No."), 'The partially invoiced purchase order line must remain.');
        PurchaseLine.TestField(Quantity, 10);
        PurchaseLine.TestField("Quantity Received", 4);
        PurchaseLine.TestField("Quantity Invoiced", 4);
        PurchaseLine.TestField("Outstanding Quantity", 6);

        // [WHEN] The remaining six units are received and invoiced with a new vendor invoice number.
        PurchaseLine.Validate("Qty. to Receive", 6);
        PurchaseLine.Validate("Qty. to Invoice", 6);
        PurchaseLine.Modify(true);
        Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No."), 'The partially invoiced purchase order must remain.');
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify(true);
        SecondInvoiceNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] The second invoice commissions only the remainder and preserves the first entry.
        Assert.AreNotEqual(FirstInvoiceNo, SecondInvoiceNo, 'Each partial posting must create its own purchase invoice.');
        Assert.IsTrue(PurchInvoiceLine.Get(SecondInvoiceNo, PurchaseLine."Line No."), 'The second partial purchase invoice line must exist.');
        PurchInvoiceLine.TestField(Quantity, 6);
        PurchInvoiceLine.TestField(Amount, 600);
        PurchInvoiceLine.TestField("Amount Including VAT", 714);
        CommissionEntry.SetRange("Document No.", SecondInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 6, 600, 30);
        CommissionEntry.TestField("Agent No.", Agent.Code);
        CommissionEntry.SetRange("Document No.", FirstInvoiceNo);
        VerifyExactPostedEntry(CommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 4, 400, 20);
        CommissionEntry.TestField("Entry No.", FirstEntryNo);
        CommissionEntry.SetRange("Document No.");
        CommissionEntry.SetRange("Source Document No.", PurchaseLine."Document No.");
        Assert.AreEqual(2, CommissionEntry.Count(), 'The order must produce exactly two partial purchase invoice entries.');
        CommissionEntry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
        CommissionEntry.TestField(Quantity, 10);
        CommissionEntry.TestField(Amount, 1000);
        CommissionEntry.TestField("Amount (LCY)", 1000);
        CommissionEntry.TestField("Amount Including VAT", 1190);
        CommissionEntry.TestField("Amount Including VAT (LCY)", 1190);
    end;

    [Test]
    procedure PostPurchCrMemoCreatesNegativeCommissionEntry()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommissionEntry: Record CommissionEntry;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchCrMemoLine: Record "Purch. Cr. Memo Line";
        PostedCrMemoNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] POST-01 / DOC-01: A real purchase credit memo produces exact negative amounts.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Fixed rate 5 and a deterministic net 100 / gross 119 return line.
        CreateFixedPostingAgent(BETFNAgent);

        // [GIVEN] Purchase return order with agent
        PurchaseScenario.CreateSingleLinePurchaseReturnOrder(PurchaseHeader, GetDefaultSimpleLocationCode(), '');
        PrepareFixedPurchaseLine(PurchaseHeader, PurchaseLine, BETFNAgent.Code);

        // [WHEN] Post purchase return order
        PostedCrMemoNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [THEN] The negative entry and the posted commission link are exact.
        PurchCrMemoLine.SetRange("Document No.", PostedCrMemoNo);
        PurchCrMemoLine.SetRange(Type, PurchCrMemoLine.Type::Item);
        Assert.AreEqual(1, PurchCrMemoLine.Count(), 'Exactly one posted purchase return item line is expected.');
        PurchCrMemoLine.SetLoadFields(Amount, "Amount Including VAT", "BET FN Agent No", Quantity, Type);
        Assert.IsTrue(PurchCrMemoLine.FindFirst(), 'The posted purchase credit memo line must exist.');
        PurchCrMemoLine.TestField(Quantity, 1);
        PurchCrMemoLine.TestField(Amount, 100);
        PurchCrMemoLine.TestField("Amount Including VAT", 119);
        PurchCrMemoLine.TestField("BET FN Agent No", BETFNAgent.Code);
        PurchCrMemoLine.CalcFields("BETFN No. of Commission Lines");
        PurchCrMemoLine.TestField("BETFN No. of Commission Lines", 1);
        BETFNCommissionEntry.Reset();
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Purchase Credit Memo");
        BETFNCommissionEntry.SetRange("Document No.", PostedCrMemoNo);
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'The purchase credit memo must not create entries for unexpected agents.');
        BETFNCommissionEntry.SetRange("Agent No.", BETFNAgent.Code);
        VerifyExactPostedEntry(BETFNCommissionEntry, PurchaseLine."Document No.", PurchaseLine."Line No.", 1, -100, -5);
    end;

    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure SetSalesInvoiceBlockedTogglesNoCommission()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommissionEntry: Record CommissionEntry;
        ForeignCommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ForeignSalesHeader: Record "Sales Header";
        ForeignSalesLine: Record "Sales Line";
        ForeignInvoiceHeader: Record "Sales Invoice Header";
        CommDocumentMgrResolver: Codeunit CommDocumentMgrResolver;
        SalesInvoiceHeaderRef: RecordRef;
        PostedInvoiceNo: Code[20];
        ForeignInvoiceNo: Code[20];
    begin
        // [FEATURE] [Commission] [Entry Poster]
        // [SCENARIO] SET-13: Blocking a nonempty invoice leaves a foreign invoice unchanged.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Two posted invoices for the same fixed-rate agent with one entry each.
        CreateFixedPostingAgent(BETFNAgent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, BETFNAgent.Code);
        PostedInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        if not SalesInvoiceHeader.Get(PostedInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceHeader.TableCaption(), PostedInvoiceNo);
        SalesScenario.CreateSingleLineSalesOrder(ForeignSalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(ForeignSalesHeader, ForeignSalesLine, BETFNAgent.Code);
        ForeignInvoiceNo := LibrarySales.PostSalesDocument(ForeignSalesHeader, true, true);
        ForeignCommissionEntry.SetRange("Document Type", ForeignCommissionEntry."Document Type"::"Sales Invoice");
        ForeignCommissionEntry.SetRange("Document No.", ForeignInvoiceNo);
        Assert.AreEqual(1, ForeignCommissionEntry.Count(), 'The foreign control invoice must have a commission entry.');
        ForeignCommissionEntry.SetLoadFields("Document Comm. Blocked", "Document Type");
        Assert.IsTrue(ForeignCommissionEntry.FindFirst(), 'The foreign control entry must exist.');
        ForeignCommissionEntry.TestField("Document Comm. Blocked", false);
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Sales Invoice");
        BETFNCommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'Blocking requires a nonempty positive entry set.');
        Assert.IsTrue(BETFNCommissionEntry.FindFirst(), 'The invoice entry must exist before blocking.');
        BETFNCommissionEntry.TestField("Document Comm. Blocked", false);

        // [WHEN] Block commission on the posted invoice
        SalesInvoiceHeaderRef.GetTable(SalesInvoiceHeader);
        CommDocumentMgrResolver.GetSalesDocumentMgr().SetDocumentCommissionBlocked(SalesInvoiceHeaderRef, true);

        // [THEN] "BET FN No Commission" is set on the invoice header
        if not SalesInvoiceHeader.Get(PostedInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceHeader.TableCaption(), PostedInvoiceNo);
        SalesInvoiceHeader.TestField("BET FN No Commission", true);
        ForeignInvoiceHeader.SetLoadFields("BET FN No Commission");
        if not ForeignInvoiceHeader.Get(ForeignInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ForeignInvoiceHeader.TableCaption(), ForeignInvoiceNo);
        ForeignInvoiceHeader.TestField("BET FN No Commission", false);
        ForeignCommissionEntry.SetLoadFields("Document Comm. Blocked", "Document Type");
        Assert.IsTrue(ForeignCommissionEntry.FindFirst(), 'The foreign entry must remain after blocking.');
        ForeignCommissionEntry.TestField("Document Comm. Blocked", false);

        // [THEN] All Commission Entries for this document are blocked
        BETFNCommissionEntry.Reset();
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Sales Invoice");
        BETFNCommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        BETFNCommissionEntry.SetFilter("Document Comm. Blocked", '%1', false);
        Assert.RecordIsEmpty(BETFNCommissionEntry); // No unblocked entries remain
        BETFNCommissionEntry.SetRange("Document Comm. Blocked");
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'Blocking must not delete or duplicate the invoice entry.');

        // [WHEN] Unblock commission
        SalesInvoiceHeaderRef.GetTable(SalesInvoiceHeader);
        CommDocumentMgrResolver.GetSalesDocumentMgr().SetDocumentCommissionBlocked(SalesInvoiceHeaderRef, false);

        // [THEN] "BET FN No Commission" is cleared
        if not SalesInvoiceHeader.Get(PostedInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(SalesInvoiceHeader.TableCaption(), PostedInvoiceNo);
        SalesInvoiceHeader.TestField("BET FN No Commission", false);
        ForeignInvoiceHeader.SetLoadFields("BET FN No Commission");
        if not ForeignInvoiceHeader.Get(ForeignInvoiceNo) then
            CommissionErrorHelper.ThrowErrorRecordNotFound(ForeignInvoiceHeader.TableCaption(), ForeignInvoiceNo);
        ForeignInvoiceHeader.TestField("BET FN No Commission", false);
        ForeignCommissionEntry.SetLoadFields("Document Comm. Blocked", "Document Type");
        Assert.IsTrue(ForeignCommissionEntry.FindFirst(), 'The foreign entry must remain after unblocking.');
        ForeignCommissionEntry.TestField("Document Comm. Blocked", false);

        // [THEN] All Commission Entries for this document are unblocked
        BETFNCommissionEntry.Reset();
        BETFNCommissionEntry.SetRange("Document Type", BETFNCommissionEntry."Document Type"::"Sales Invoice");
        BETFNCommissionEntry.SetRange("Document No.", PostedInvoiceNo);
        BETFNCommissionEntry.SetFilter("Document Comm. Blocked", '%1', true);
        Assert.RecordIsEmpty(BETFNCommissionEntry); // No blocked entries remain
        BETFNCommissionEntry.SetRange("Document Comm. Blocked");
        Assert.AreEqual(1, BETFNCommissionEntry.Count(), 'Unblocking must not delete or duplicate the invoice entry.');
    end;

    /// <summary>
    /// RU-010: A private VAT-20 fixture fails the fixed VAT-19 precondition without changing existing setup.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure FixedPostingFixtureRejectsWrongVAT()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        OriginalVATSetup: Record "VAT Posting Setup";
        TestVATSetup: Record "VAT Posting Setup";
        VATProductPostingGroup: Record "VAT Product Posting Group";
        LibraryUtility: Codeunit "Library - Utility";
        EntryCountBefore: Integer;
    begin
        Initialize();
        EntryCountBefore := CommissionEntry.Count();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        Assert.IsTrue(OriginalVATSetup.Get(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group"), 'The valid baseline VAT matrix must exist.');
        OriginalVATSetup.TestField("VAT %", 19);
        VATProductPostingGroup.Init();
        VATProductPostingGroup.Validate(Code, LibraryUtility.GenerateRandomCode(VATProductPostingGroup.FieldNo(Code), Database::"VAT Product Posting Group"));
        VATProductPostingGroup.Insert(true);
        TestVATSetup := OriginalVATSetup;
        TestVATSetup.Validate("VAT Prod. Posting Group", VATProductPostingGroup.Code);
        TestVATSetup.Validate("VAT Identifier", VATProductPostingGroup.Code);
        TestVATSetup.Validate("VAT %", 20);
        TestVATSetup.Insert(true);
        SalesLine.Validate("VAT Prod. Posting Group", VATProductPostingGroup.Code);
        SalesLine.Modify(true);
        asserterror PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        Assert.ExpectedError(OriginalVATSetup.FieldCaption("VAT %"));
        Assert.ExpectedError('19');
        Assert.IsTrue(OriginalVATSetup.Get(OriginalVATSetup."VAT Bus. Posting Group", OriginalVATSetup."VAT Prod. Posting Group"), 'Existing VAT setup must survive the rejected fixture.');
        OriginalVATSetup.TestField("VAT %", 19);
        Assert.AreEqual(EntryCountBefore, CommissionEntry.Count(), 'A rejected VAT fixture must not create commission entries.');
    end;

    /// <summary>
    /// RU-010: A private product group without a matrix fails before posting or setup repair.
    /// </summary>
    [Test]
    [HandlerFunctions('ConfirmHandlerYes')]
    procedure FixedPostingFixtureRejectsMissingVATMatrix()
    var
        Agent: Record "BET FN Agent";
        CommissionEntry: Record CommissionEntry;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        OriginalVATSetup: Record "VAT Posting Setup";
        VATProductPostingGroup: Record "VAT Product Posting Group";
        LibraryUtility: Codeunit "Library - Utility";
        EntryCountBefore: Integer;
    begin
        Initialize();
        EntryCountBefore := CommissionEntry.Count();
        CreateFixedPostingAgent(Agent);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, GetDefaultSimpleLocationCode(), false, '');
        PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        OriginalVATSetup.SetLoadFields("VAT %");
        Assert.IsTrue(OriginalVATSetup.Get(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group"), 'The valid baseline VAT matrix must exist.');
        VATProductPostingGroup.Init();
        VATProductPostingGroup.Validate(Code, LibraryUtility.GenerateRandomCode(VATProductPostingGroup.FieldNo(Code), Database::"VAT Product Posting Group"));
        VATProductPostingGroup.Insert(true);
#pragma warning disable PC0037
        SalesLine."VAT Prod. Posting Group" := VATProductPostingGroup.Code;
#pragma warning restore PC0037
        SalesLine.Modify(false);
        asserterror PrepareFixedSalesLine(SalesHeader, SalesLine, Agent.Code);
        Assert.ExpectedError('The posting fixture requires VAT setup.');
        OriginalVATSetup.SetLoadFields("VAT %");
        Assert.IsTrue(OriginalVATSetup.Get(OriginalVATSetup."VAT Bus. Posting Group", OriginalVATSetup."VAT Prod. Posting Group"), 'Existing VAT setup must survive the missing matrix.');
        OriginalVATSetup.TestField("VAT %", 19);
        Assert.AreEqual(EntryCountBefore, CommissionEntry.Count(), 'A missing VAT matrix must not create commission entries.');
    end;

    #region Helpers
    local procedure CreateFixedPostingAgent(var Agent: Record "BET FN Agent")
    begin
        CommissionScenario.CreateAgentWithoutCommission(Agent);
        Agent.Validate("BETFN Commission Rate", 5);
        Agent.Modify(true);
    end;

    local procedure CreateFixedPostingAgents(var MainAgent: Record "BET FN Agent"; var SubAgent: Record "BET FN Agent")
    var
        AgentsAssigned: Record "BET FN Agents Assigned";
    begin
        CreateFixedPostingAgent(MainAgent);
        CommissionScenario.CreateAgentWithoutCommission(SubAgent);
        SubAgent.Validate("BETFN Commission Rate", 9);
        SubAgent.Modify(true);
        AgentsAssigned.Init();
        AgentsAssigned.Validate("Main Agent No.", MainAgent.Code);
        AgentsAssigned.Validate("Sub Agent No.", SubAgent.Code);
        AgentsAssigned.Validate("BETFN Comm Rate (Sub Agent)", 2);
        AgentsAssigned.Insert(true);
    end;

    local procedure PrepareFixedSalesLine(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; AgentCode: Code[20])
    var
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader.Validate("Posting Date", 20260115D);
        SalesHeader.Validate("Prices Including VAT", false);
        SalesHeader.Validate("Currency Code", '');
        SalesHeader.Validate("BET FN Agent No", AgentCode);
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        Assert.AreEqual(1, SalesLine.Count(), 'The posting fixture requires exactly one item line.');
        Assert.IsTrue(SalesLine.FindFirst(), 'The source item line must exist.');
        VATPostingSetup.SetLoadFields("VAT %");
        Assert.IsTrue(VATPostingSetup.Get(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group"), 'The posting fixture requires VAT setup.');
        VATPostingSetup.TestField("VAT %", 19);
        SalesLine.Validate(Quantity, 1);
        SalesLine.Validate("Unit Price", 100);
        SalesLine.Validate("Line Discount %", 0);
        SalesLine.Validate("Inv. Discount Amount", 0);
        SalesLine.Validate("Allow Invoice Disc.", false);
        SalesLine.Validate("BET FN Agent No", AgentCode);
        SalesLine.Modify(true);
        SalesLine.TestField(Amount, 100);
        SalesLine.TestField("Amount Including VAT", 119);
    end;

    local procedure PrepareFixedPurchaseLine(var PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; AgentCode: Code[20])
    var
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        PurchaseHeader.SetHideValidationDialog(true);
        PurchaseHeader.Validate("Posting Date", 20260115D);
        PurchaseHeader.Validate("Prices Including VAT", false);
        PurchaseHeader.Validate("Currency Code", '');
        PurchaseHeader.Validate("BET FN Agent No", AgentCode);
        PurchaseHeader.Modify(true);
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        Assert.AreEqual(1, PurchaseLine.Count(), 'The posting fixture requires exactly one purchase item line.');
        Assert.IsTrue(PurchaseLine.FindFirst(), 'The source purchase item line must exist.');
        VATPostingSetup.SetLoadFields("VAT %");
        Assert.IsTrue(VATPostingSetup.Get(PurchaseLine."VAT Bus. Posting Group", PurchaseLine."VAT Prod. Posting Group"), 'The posting fixture requires VAT setup.');
        VATPostingSetup.TestField("VAT %", 19);
        PurchaseLine.Validate(Quantity, 1);
        PurchaseLine.Validate("Direct Unit Cost", 100);
        PurchaseLine.Validate("Line Discount %", 0);
        PurchaseLine.Validate("Inv. Discount Amount", 0);
        PurchaseLine.Validate("Allow Invoice Disc.", false);
        PurchaseLine.Validate("BET FN Agent No", AgentCode);
        PurchaseLine.Modify(true);
        PurchaseLine.TestField(Amount, 100);
        PurchaseLine.TestField("Amount Including VAT", 119);
    end;

    local procedure VerifyExactPostedEntry(var CommissionEntry: Record CommissionEntry; ExpectedSourceNo: Code[20]; ExpectedLineNo: Integer; ExpectedQuantity: Decimal; ExpectedNetAmount: Decimal; ExpectedCommissionAmount: Decimal)
    begin
        VerifyExactPostedEntry(CommissionEntry, ExpectedSourceNo, ExpectedLineNo, ExpectedQuantity, ExpectedNetAmount, ExpectedCommissionAmount, ExpectedSourceNo, ExpectedLineNo);
    end;

    local procedure VerifyExactPostedEntry(var CommissionEntry: Record CommissionEntry; ExpectedSourceNo: Code[20]; ExpectedLineNo: Integer; ExpectedQuantity: Decimal; ExpectedNetAmount: Decimal; ExpectedCommissionAmount: Decimal; ExpectedCommissionSourceNo: Code[20]; ExpectedCommissionSourceLineNo: Integer)
    begin
        VerifyExactPostedEntry(CommissionEntry, ExpectedSourceNo, ExpectedLineNo, ExpectedQuantity, ExpectedNetAmount, ExpectedCommissionAmount, ExpectedCommissionSourceNo, ExpectedCommissionSourceLineNo, 5, true);
    end;

    local procedure VerifyExactPostedEntry(var CommissionEntry: Record CommissionEntry; ExpectedSourceNo: Code[20]; ExpectedLineNo: Integer; ExpectedQuantity: Decimal; ExpectedNetAmount: Decimal; ExpectedCommissionAmount: Decimal; ExpectedCommissionSourceNo: Code[20]; ExpectedCommissionSourceLineNo: Integer; ExpectedCommissionRate: Decimal; ExpectedMainAgent: Boolean)
    var
        CalculationHeader: Record CommissionCalculationHeader;
        CalculationLine: Record CommissionCalculationLine;
        PostedCommissionLine: Record PostedDocCommissionLine;
        TempExpectedEntry: Record CommissionEntry temporary;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        LibraryUtility: Codeunit "Library - Utility";
        Calculator: Interface ICommissionCalculator;
    begin
        Assert.AreEqual(1, CommissionEntry.Count(), 'Exactly one commission entry is expected for the source line and agent.');
        Assert.IsTrue(CommissionEntry.FindFirst(), 'The posted commission entry must exist.');
#pragma warning disable PC0037
        TempExpectedEntry."Source Document No." := ExpectedSourceNo;
        TempExpectedEntry."Document Line No." := ExpectedLineNo;
        TempExpectedEntry."Posting Date" := 20260115D;
        TempExpectedEntry.Quantity := ExpectedQuantity;
        TempExpectedEntry."Commission Rate" := ExpectedCommissionRate;
        TempExpectedEntry."Original Commission Rate" := ExpectedCommissionRate;
        TempExpectedEntry.Amount := ExpectedNetAmount;
        TempExpectedEntry."Amount (LCY)" := ExpectedNetAmount;
        TempExpectedEntry."Amount Including VAT" := ExpectedNetAmount * 1.19;
        TempExpectedEntry."Amount Including VAT (LCY)" := ExpectedNetAmount * 1.19;
#pragma warning restore PC0037
        VerifyPostedEntryState(CommissionEntry, TempExpectedEntry);
        PostedCommissionLine.SetRange("Posted Document No.", CommissionEntry."Document No.");
        PostedCommissionLine.SetRange("Posted Document Line No.", ExpectedLineNo);
        PostedCommissionLine.SetRange("Agent No.", CommissionEntry."Agent No.");
        Assert.AreEqual(1, PostedCommissionLine.Count(), 'Exactly one posted commission line must link the source agent.');
        PostedCommissionLine.SetLoadFields("Commission Rate", "Main Agent", "Original Commission Rate", "Source Document Line No.", "Source Document No.");
        Assert.IsTrue(PostedCommissionLine.FindFirst(), 'The posted commission line must exist.');
        VerifyPostedSourceLink(PostedCommissionLine, ExpectedCommissionSourceNo, ExpectedCommissionSourceLineNo, ExpectedCommissionRate, ExpectedCommissionRate, ExpectedMainAgent);
        CalculationHeader.Init();
        CalculationHeader.Validate("No.", LibraryUtility.GenerateRandomCode(CalculationHeader.FieldNo("No."), Database::CommissionCalculationHeader));
        CalculationHeader.Insert(false);
        CalculationLine.Init();
        CalculationLine.Validate("Document No.", CalculationHeader."No.");
        CalculationLine.Validate("Source Document Type", CommissionEntry."Document Type");
        CalculationLine.Validate("Source Doc. Posting Date", CommissionEntry."Posting Date");
        CalculationLine.Validate("Currency Code (Document)", '');
        Calculator := CommissionCalculatorResolver.GetCalculator();
        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, CommissionEntry."Amount Including VAT (LCY)", CommissionEntry."Amount (LCY)");
        CalculationLine.TestField("Base Amount", ExpectedNetAmount);
        CalculationLine.TestField("Base Amount (LCY)", ExpectedNetAmount);
        CalculationLine.TestField("Original Base Amount", ExpectedNetAmount);
        CalculationLine.TestField("Original Base Amount (LCY)", ExpectedNetAmount);
        CalculationLine.TestField("Commission (Document)", ExpectedCommissionAmount);
        CalculationLine.TestField("Commission (LCY)", ExpectedCommissionAmount);
        CalculationLine.TestField("Commission (Agent)", ExpectedCommissionAmount);
        CalculationLine.TestField("No Commission Rate found", false);
        CommissionSetupCache.InvalidateCache();
    end;

    internal procedure VerifyPostedEntryState(ActualEntry: Record CommissionEntry; ExpectedEntry: Record CommissionEntry)
    begin
        ActualEntry.TestField("Source Document No.", ExpectedEntry."Source Document No.");
        ActualEntry.TestField("Document Line No.", ExpectedEntry."Document Line No.");
        ActualEntry.TestField("Posting Date", ExpectedEntry."Posting Date");
        ActualEntry.TestField(Quantity, ExpectedEntry.Quantity);
        ActualEntry.TestField("Commission Code", ExpectedEntry."Commission Code");
        ActualEntry.TestField("Commission Rate", ExpectedEntry."Commission Rate");
        ActualEntry.TestField("Original Commission Rate", ExpectedEntry."Original Commission Rate");
        ActualEntry.TestField(Amount, ExpectedEntry.Amount);
        ActualEntry.TestField("Amount (LCY)", ExpectedEntry."Amount (LCY)");
        ActualEntry.TestField("Amount Including VAT", ExpectedEntry."Amount Including VAT");
        ActualEntry.TestField("Amount Including VAT (LCY)", ExpectedEntry."Amount Including VAT (LCY)");
        ActualEntry.TestField("Currency Code (Document)", ExpectedEntry."Currency Code (Document)");
        ActualEntry.TestField("Discount Rate", ExpectedEntry."Discount Rate");
        ActualEntry.TestField("Discount Amount", ExpectedEntry."Discount Amount");
        ActualEntry.TestField("Manual Commission", ExpectedEntry."Manual Commission");
    end;

    internal procedure VerifyCreditCodeResult(PostedNo: Code[20]; ExpectedCode: Code[20])
    var
        CreditLine: Record "Sales Cr.Memo Line";
    begin
        CreditLine.SetRange("Document No.", PostedNo);
        CreditLine.SetRange(Type, CreditLine.Type::Item);
        CreditLine.SetLoadFields("BETFN Commission Code");
        Assert.IsTrue(CreditLine.FindFirst(), 'The real posted credit item line must exist.');
        CreditLine.TestField("BETFN Commission Code", ExpectedCode);
        CreditLine.CalcFields("BETFN No. of Commission Lines");
        Assert.IsTrue(CreditLine."BETFN No. of Commission Lines" > 0, 'Expected at least one Posted Doc Commission Line for the posted sales credit memo line.');
    end;

    internal procedure VerifyInvoiceBlockedState(InvoiceNo: Code[20]; ExpectedBlocked: Boolean)
    var
        InvoiceHeader: Record "Sales Invoice Header";
        Entry: Record CommissionEntry;
    begin
        InvoiceHeader.SetLoadFields("BET FN No Commission");
        Assert.IsTrue(InvoiceHeader.Get(InvoiceNo), 'The real invoice must remain after the block action.');
        InvoiceHeader.TestField("BET FN No Commission", ExpectedBlocked);
        Entry.SetRange("Document Type", Entry."Document Type"::"Sales Invoice");
        Entry.SetRange("Document No.", InvoiceNo);
        Assert.AreEqual(1, Entry.Count(), 'Blocking must preserve the nonempty single-agent entry set.');
        Entry.SetLoadFields("Document Comm. Blocked");
        Assert.IsTrue(Entry.FindFirst(), 'The invoice commission entry must remain.');
        Entry.TestField("Document Comm. Blocked", ExpectedBlocked);
    end;

    internal procedure VerifyPostedSourceLink(ActualLine: Record PostedDocCommissionLine; SourceNo: Code[20]; SourceLineNo: Integer; SourceRate: Decimal; OriginalSourceRate: Decimal; MainAgent: Boolean)
    begin
        ActualLine.TestField("Source Document No.", SourceNo);
        ActualLine.TestField("Source Document Line No.", SourceLineNo);
        ActualLine.TestField("Commission Rate", SourceRate);
        ActualLine.TestField("Original Commission Rate", OriginalSourceRate);
        ActualLine.TestField("Main Agent", MainAgent);
    end;

    internal procedure RetrieveSalesShipmentLines(var InvoiceHeader: Record "Sales Header"; var ShipmentLines: Record "Sales Shipment Line")
    var
        GetShipment: Codeunit "Sales-Get Shipment";
    begin
        GetShipment.SetSalesHeader(InvoiceHeader);
        GetShipment.CreateInvLines(ShipmentLines);
    end;

    internal procedure RetrievePurchaseReceiptLines(var InvoiceHeader: Record "Purchase Header"; var ReceiptLines: Record "Purch. Rcpt. Line")
    var
        GetReceipt: Codeunit "Purch.-Get Receipt";
    begin
        GetReceipt.SetPurchHeader(InvoiceHeader);
        GetReceipt.CreateInvLines(ReceiptLines);
    end;

    internal procedure ShipPreparedSalesSources(var SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2, 2] of Decimal; StageCount: Integer; var ShipmentNos: array[2] of Code[20])
    var
        SalesLine: Record "Sales Line";
        ShipmentLine: Record "Sales Shipment Line";
        Entry: Record CommissionEntry;
        Assignment: Record DocumentCommissionLine;
        SourceNo: Code[20];
        SourceCount: Integer;
        AssignmentCount: Integer;
        SourceIndex: Integer;
        Stage: Integer;
        TotalQuantity: Decimal;
    begin
        Assert.IsTrue(StageCount in [1, 2], 'Only the existing one/two physical posting stages are supported.');
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.TestField("Currency Code", '');
        SourceNo := SalesHeader."No.";
        SalesHeader.Validate("BET FN Agent No", Agent.Code);
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SourceNo);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SourceCount := SalesLine.Count();
        Assert.IsTrue(SourceCount in [1, 2], 'The shared physical posting frame contains one or two source item lines.');
        Assignment.SetRange(Type, Assignment.Type::Sale);
        Assignment.SetRange("Source Document Type", SalesHeader."Document Type");
        Assignment.SetRange("Source Document No.", SourceNo);
        AssignmentCount := Assignment.Count();
        Assert.IsTrue(AssignmentCount >= SourceCount, 'Every prepared source requires real commission assignments before shipment.');
        for Stage := 1 to StageCount do begin
            Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", SourceNo), 'The source order must remain through physical posting.');
            Assert.IsTrue(SalesLine.FindSet(), 'The real source lines must exist before every shipment.');
            SourceIndex := 0;
            repeat
                SourceIndex += 1;
                TotalQuantity := PartQuantities[SourceIndex, 1];
                if StageCount = 2 then
                    TotalQuantity += PartQuantities[SourceIndex, 2];
                SalesLine.TestField(Quantity, TotalQuantity);
                Assert.IsTrue(PartQuantities[SourceIndex, Stage] > 0, 'Each original positive physical stage needs a positive quantity.');
                SalesLine.Validate("Qty. to Ship", PartQuantities[SourceIndex, Stage]);
                SalesLine.Validate("Qty. to Invoice", 0);
                SalesLine.Modify(true);
            until SalesLine.Next() = 0;
            ShipmentNos[Stage] := LibrarySales.PostSalesDocument(SalesHeader, true, false);
            Entry.SetRange("Source Document No.", SourceNo);
            Assert.AreEqual(0, Entry.Count(), 'No commission entries may exist after any shipment-only stage.');
            Assert.AreEqual(AssignmentCount, Assignment.Count(), 'Every source assignment must survive shipment for later retrieval.');
            Assert.IsTrue(SalesLine.FindSet(), 'Shipped order lines must remain uninvoiced.');
            SourceIndex := 0;
            repeat
                SourceIndex += 1;
                Assert.IsTrue(ShipmentLine.Get(ShipmentNos[Stage], SalesLine."Line No."), 'Every real partial shipment line must exist.');
                ShipmentLine.TestField("Order No.", SourceNo);
                ShipmentLine.TestField("Order Line No.", SalesLine."Line No.");
                ShipmentLine.TestField(Quantity, PartQuantities[SourceIndex, Stage]);
                ShipmentLine.TestField("Quantity Invoiced", 0);
                SalesLine.TestField("Quantity Invoiced", 0);
                TotalQuantity := PartQuantities[SourceIndex, 1];
                if Stage = 2 then
                    TotalQuantity += PartQuantities[SourceIndex, 2];
                SalesLine.TestField("Quantity Shipped", TotalQuantity);
                SalesLine.TestField("Qty. Shipped Not Invoiced", TotalQuantity);
            until SalesLine.Next() = 0;
        end;
    end;

    internal procedure ReceivePreparedPurchaseSources(var PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2, 2] of Decimal; StageCount: Integer; var ReceiptNos: array[2] of Code[20])
    var
        PurchaseLine: Record "Purchase Line";
        ReceiptLine: Record "Purch. Rcpt. Line";
        Entry: Record CommissionEntry;
        Assignment: Record DocumentCommissionLine;
        SourceNo: Code[20];
        SourceCount: Integer;
        AssignmentCount: Integer;
        SourceIndex: Integer;
        Stage: Integer;
        TotalQuantity: Decimal;
    begin
        Assert.IsTrue(StageCount in [1, 2], 'Only the existing one/two purchase receipt stages are supported.');
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("Currency Code", '');
        SourceNo := PurchaseHeader."No.";
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(true);
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", SourceNo);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        SourceCount := PurchaseLine.Count();
        Assert.IsTrue(SourceCount in [1, 2], 'The shared purchase frame contains one or two source item lines.');
        Assignment.SetRange(Type, Assignment.Type::Purchase);
        Assignment.SetRange("Source Document Type", PurchaseHeader."Document Type");
        Assignment.SetRange("Source Document No.", SourceNo);
        AssignmentCount := Assignment.Count();
        Assert.IsTrue(AssignmentCount >= SourceCount, 'Every prepared purchase source needs real commission assignments.');
        for Stage := 1 to StageCount do begin
            Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", SourceNo), 'The purchase order must remain through receipt posting.');
            Assert.IsTrue(PurchaseLine.FindSet(), 'Every source purchase line must exist before receipt posting.');
            SourceIndex := 0;
            repeat
                SourceIndex += 1;
                TotalQuantity := PartQuantities[SourceIndex, 1];
                if StageCount = 2 then
                    TotalQuantity += PartQuantities[SourceIndex, 2];
                PurchaseLine.TestField(Quantity, TotalQuantity);
                Assert.IsTrue(PartQuantities[SourceIndex, Stage] > 0, 'Each original positive receipt stage needs a positive quantity.');
                PurchaseLine.Validate("Qty. to Receive", PartQuantities[SourceIndex, Stage]);
                PurchaseLine.Validate("Qty. to Invoice", 0);
                PurchaseLine.Modify(true);
            until PurchaseLine.Next() = 0;
            ReceiptNos[Stage] := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);
            Entry.SetRange("Source Document No.", SourceNo);
            Assert.AreEqual(0, Entry.Count(), 'No commission entries may exist after any receipt-only stage.');
            Assert.AreEqual(AssignmentCount, Assignment.Count(), 'Source purchase assignments must survive every receipt.');
            Assert.IsTrue(PurchaseLine.FindSet(), 'Received purchase lines must remain uninvoiced.');
            SourceIndex := 0;
            repeat
                SourceIndex += 1;
                Assert.IsTrue(ReceiptLine.Get(ReceiptNos[Stage], PurchaseLine."Line No."), 'Every real partial receipt line must exist.');
                ReceiptLine.TestField("Order No.", SourceNo);
                ReceiptLine.TestField("Order Line No.", PurchaseLine."Line No.");
                ReceiptLine.TestField(Quantity, PartQuantities[SourceIndex, Stage]);
                ReceiptLine.TestField("Quantity Invoiced", 0);
                PurchaseLine.TestField("Quantity Invoiced", 0);
                TotalQuantity := PartQuantities[SourceIndex, 1];
                if Stage = 2 then
                    TotalQuantity += PartQuantities[SourceIndex, 2];
                PurchaseLine.TestField("Quantity Received", TotalQuantity);
                PurchaseLine.TestField("Qty. Rcd. Not Invoiced", TotalQuantity);
            until PurchaseLine.Next() = 0;
        end;
    end;

    internal procedure RunPreparedSalesRetrieval(ScenarioId: Code[6]; var InvoiceHeader: Record "Sales Header"; SourceNo: Code[20]; ShipmentNos: array[2] of Code[20]; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempMappedExpectations: Record CommissionEntry temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        ShipmentLine: Record "Sales Shipment Line";
        InvoiceLine: Record "Sales Line";
        PostedLine: Record "Sales Invoice Line";
        PostedHeader: Record "Sales Invoice Header";
        Entry: Record CommissionEntry;
        Assignment: Record DocumentCommissionLine;
        PostedNo: Code[20];
        SourceCount: Integer;
        StageCount: Integer;
        AgentCount: Integer;
        SourceIndex: Integer;
        Stage: Integer;
        AgentIndex: Integer;
        Ordinal: Integer;
        OriginalLineNo: Integer;
        YourReference: Text[35];
    begin
        GetRetrievalShape(ScenarioId, SourceCount, StageCount, AgentCount);
        TempExpectedEntries.Reset();
        Assert.AreEqual(SourceCount * StageCount * AgentCount, TempExpectedEntries.Count(), 'The sales plan must contain exactly one independent entry oracle per physical source and agent.');
        InvoiceHeader.TestField("Document Type", InvoiceHeader."Document Type"::Invoice);
        InvoiceHeader.TestField("BET FN Agent No", '');
        InvoiceHeader.TestField("Currency Code", '');
        YourReference := InvoiceHeader."Your Reference";
        Entry.SetRange("Source Document No.", SourceNo);
        Assert.AreEqual(0, Entry.Count(), 'No entries may exist before real shipment retrieval.');
        for Stage := 1 to StageCount do begin
            ShipmentLine.Reset();
            ShipmentLine.SetRange("Document No.", ShipmentNos[Stage]);
            ShipmentLine.SetRange("Order No.", SourceNo);
            ShipmentLine.SetRange(Type, ShipmentLine.Type::Item);
            Assert.AreEqual(SourceCount, ShipmentLine.Count(), 'Each prepared shipment must contain exactly the expected original item sources.');
            Assert.IsTrue(ShipmentLine.FindSet(), 'The real shipment source must exist.');
            RetrieveSalesShipmentLines(InvoiceHeader, ShipmentLine);
            Assert.AreEqual(0, Entry.Count(), 'Shipment retrieval must not post commission entries.');
        end;
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, InvoiceLine.Count(), 'Every physical source must be retrieved exactly once.');
        Assert.IsTrue(InvoiceLine.FindSet(), 'The retrieved invoice item lines must exist.');
        repeat
            Assignment.Reset();
            Assignment.SetRange(Type, Assignment.Type::Sale);
            Assignment.SetRange("Source Document Type", InvoiceHeader."Document Type");
            Assignment.SetRange("Source Document No.", InvoiceHeader."No.");
            Assignment.SetRange("Source Document Line No.", InvoiceLine."Line No.");
            Assert.AreEqual(AgentCount, Assignment.Count(), 'Each retrieved line must retain every original agent before posting.');
        until InvoiceLine.Next() = 0;
        PostedNo := LibrarySales.PostSalesDocument(InvoiceHeader, false, true);
        Assert.IsTrue(PostedHeader.Get(PostedNo), 'The combined sales invoice must really be posted.');
        PostedHeader.TestField("Your Reference", YourReference);
        PostedHeader.CalcFields(Amount, "Amount Including VAT");
        Entry.Reset();
        Entry.SetRange("Document Type", Entry."Document Type"::"Sales Invoice");
        Entry.SetRange("Document No.", PostedNo);
        Assert.AreEqual(SourceCount * StageCount * AgentCount, Entry.Count(), 'The combined invoice must create every entry exactly once before agent filtering.');
        PostedLine.SetRange("Document No.", PostedNo);
        PostedLine.SetRange(Type, PostedLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, PostedLine.Count(), 'The posted invoice must retain every physical item source.');
        for SourceIndex := 1 to SourceCount do
            for Stage := 1 to StageCount do begin
                Ordinal := ((SourceIndex - 1) * StageCount + Stage - 1) * AgentCount + 1;
                Assert.IsTrue(TempExpectedEntries.Get(Ordinal), 'Every physical source requires independent expectations.');
                OriginalLineNo := TempExpectedEntries."Document Line No.";
                PostedLine.SetRange("Shipment No.", ShipmentNos[Stage]);
                PostedLine.SetRange("Shipment Line No.", OriginalLineNo);
                Assert.AreEqual(1, PostedLine.Count(), 'Each shipment/source pair must map to exactly one posted invoice line.');
                Assert.IsTrue(PostedLine.FindFirst(), 'The real posted source line must exist.');
                PostedLine.TestField("Order No.", SourceNo);
                PostedLine.TestField("Order Line No.", OriginalLineNo);
                PostedLine.TestField(Quantity, TempExpectedEntries.Quantity);
                Assert.AreNotEqual(OriginalLineNo, PostedLine."Line No.", 'The retrieved invoice must use a genuinely different source line number.');
                for AgentIndex := 1 to AgentCount do begin
                    Ordinal := ((SourceIndex - 1) * StageCount + Stage - 1) * AgentCount + AgentIndex;
                    Assert.IsTrue(TempExpectedEntries.Get(Ordinal), 'Every physical source and agent requires its own independent oracle.');
                    Entry.SetRange("Document Line No.", PostedLine."Line No.");
                    Entry.SetRange("Agent No.", TempExpectedEntries."Agent No.");
                    Assert.AreEqual(1, Entry.Count(), 'Each posted physical source and agent must have exactly one actual entry.');
                    Assert.IsTrue(Entry.FindFirst(), 'The real source/agent entry must exist.');
                    MapAndCaptureRetrievedEntry(Entry, Ordinal, TempExpectedEntries, TempMappedExpectations, TempPreparedCalculations, TempActualEntries, TempActualCalculations, PostedHeader.Amount, PostedHeader."Amount Including VAT");
                end;
            end;
        ShipmentLine.Reset();
        ShipmentLine.SetRange("Order No.", SourceNo);
        ShipmentLine.SetRange(Type, ShipmentLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, ShipmentLine.Count(), 'Invoice-only posting must not create another physical shipment.');
        Assert.IsTrue(ShipmentLine.FindSet(), 'Every original physical shipment must remain.');
        repeat
            ShipmentLine.TestField("Quantity Invoiced", ShipmentLine.Quantity);
            ShipmentLine.TestField("Qty. Shipped Not Invoiced", 0);
        until ShipmentLine.Next() = 0;
        exit(PostedNo);
    end;

    internal procedure RunPreparedPurchaseRetrieval(ScenarioId: Code[6]; var InvoiceHeader: Record "Purchase Header"; SourceNo: Code[20]; ReceiptNos: array[2] of Code[20]; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempExpectedEntries: Record CommissionEntry temporary; var TempMappedExpectations: Record CommissionEntry temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary): Code[20]
    var
        ReceiptLine: Record "Purch. Rcpt. Line";
        InvoiceLine: Record "Purchase Line";
        PostedLine: Record "Purch. Inv. Line";
        PostedHeader: Record "Purch. Inv. Header";
        Entry: Record CommissionEntry;
        Assignment: Record DocumentCommissionLine;
        PostedNo: Code[20];
        SourceCount: Integer;
        StageCount: Integer;
        AgentCount: Integer;
        SourceIndex: Integer;
        Stage: Integer;
        AgentIndex: Integer;
        Ordinal: Integer;
        OriginalLineNo: Integer;
        YourReference: Text[35];
    begin
        GetRetrievalShape(ScenarioId, SourceCount, StageCount, AgentCount);
        TempExpectedEntries.Reset();
        Assert.AreEqual(SourceCount * StageCount * AgentCount, TempExpectedEntries.Count(), 'The purchase plan must contain exactly one independent entry oracle per physical source and agent.');
        InvoiceHeader.TestField("Document Type", InvoiceHeader."Document Type"::Invoice);
        InvoiceHeader.TestField("BET FN Agent No", '');
        InvoiceHeader.TestField("Currency Code", '');
        YourReference := InvoiceHeader."Your Reference";
        Entry.SetRange("Source Document No.", SourceNo);
        Assert.AreEqual(0, Entry.Count(), 'No entries may exist before real receipt retrieval.');
        for Stage := 1 to StageCount do begin
            ReceiptLine.Reset();
            ReceiptLine.SetRange("Document No.", ReceiptNos[Stage]);
            ReceiptLine.SetRange("Order No.", SourceNo);
            ReceiptLine.SetRange(Type, ReceiptLine.Type::Item);
            Assert.AreEqual(SourceCount, ReceiptLine.Count(), 'Each receipt must contain exactly the original item sources.');
            Assert.IsTrue(ReceiptLine.FindSet(), 'The real receipt source must exist.');
            RetrievePurchaseReceiptLines(InvoiceHeader, ReceiptLine);
            Assert.AreEqual(0, Entry.Count(), 'Receipt retrieval must not post commission entries.');
        end;
        InvoiceLine.SetRange("Document Type", InvoiceHeader."Document Type");
        InvoiceLine.SetRange("Document No.", InvoiceHeader."No.");
        InvoiceLine.SetRange(Type, InvoiceLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, InvoiceLine.Count(), 'Every received source must be retrieved exactly once.');
        Assert.IsTrue(InvoiceLine.FindSet(), 'The retrieved purchase invoice item lines must exist.');
        repeat
            Assignment.Reset();
            Assignment.SetRange(Type, Assignment.Type::Purchase);
            Assignment.SetRange("Source Document Type", InvoiceHeader."Document Type");
            Assignment.SetRange("Source Document No.", InvoiceHeader."No.");
            Assignment.SetRange("Source Document Line No.", InvoiceLine."Line No.");
            Assert.AreEqual(AgentCount, Assignment.Count(), 'Every retrieved purchase item must retain its original agents.');
        until InvoiceLine.Next() = 0;
        PostedNo := LibraryPurchase.PostPurchaseDocument(InvoiceHeader, false, true);
        Assert.IsTrue(PostedHeader.Get(PostedNo), 'The combined purchase invoice must really be posted.');
        PostedHeader.TestField("Your Reference", YourReference);
        PostedHeader.CalcFields(Amount, "Amount Including VAT");
        Entry.Reset();
        Entry.SetRange("Document Type", Entry."Document Type"::"Purchase Invoice");
        Entry.SetRange("Document No.", PostedNo);
        Assert.AreEqual(SourceCount * StageCount * AgentCount, Entry.Count(), 'Every purchase source/agent entry must be unique before filtering.');
        PostedLine.SetRange("Document No.", PostedNo);
        PostedLine.SetRange(Type, PostedLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, PostedLine.Count(), 'The posted purchase invoice must retain all physical item sources.');
        for SourceIndex := 1 to SourceCount do
            for Stage := 1 to StageCount do begin
                Ordinal := ((SourceIndex - 1) * StageCount + Stage - 1) * AgentCount + 1;
                Assert.IsTrue(TempExpectedEntries.Get(Ordinal), 'Each physical purchase source requires independent expectations.');
                OriginalLineNo := TempExpectedEntries."Document Line No.";
                PostedLine.SetRange("Receipt No.", ReceiptNos[Stage]);
                PostedLine.SetRange("Receipt Line No.", OriginalLineNo);
                Assert.AreEqual(1, PostedLine.Count(), 'Every receipt/source pair must map to exactly one posted invoice line.');
                Assert.IsTrue(PostedLine.FindFirst(), 'The real posted purchase source line must exist.');
                PostedLine.TestField("Order No.", SourceNo);
                PostedLine.TestField("Order Line No.", OriginalLineNo);
                PostedLine.TestField(Quantity, TempExpectedEntries.Quantity);
                Assert.AreNotEqual(OriginalLineNo, PostedLine."Line No.", 'The retrieved purchase invoice must use different source line numbers.');
                for AgentIndex := 1 to AgentCount do begin
                    Ordinal := ((SourceIndex - 1) * StageCount + Stage - 1) * AgentCount + AgentIndex;
                    Assert.IsTrue(TempExpectedEntries.Get(Ordinal), 'Every purchase source/agent needs its own independent oracle.');
                    Entry.SetRange("Document Line No.", PostedLine."Line No.");
                    Entry.SetRange("Agent No.", TempExpectedEntries."Agent No.");
                    Assert.AreEqual(1, Entry.Count(), 'Every physical purchase source and agent needs exactly one actual entry.');
                    Assert.IsTrue(Entry.FindFirst(), 'The real purchase source/agent entry must exist.');
                    MapAndCaptureRetrievedEntry(Entry, Ordinal, TempExpectedEntries, TempMappedExpectations, TempPreparedCalculations, TempActualEntries, TempActualCalculations, PostedHeader.Amount, PostedHeader."Amount Including VAT");
                end;
            end;
        ReceiptLine.Reset();
        ReceiptLine.SetRange("Order No.", SourceNo);
        ReceiptLine.SetRange(Type, ReceiptLine.Type::Item);
        Assert.AreEqual(SourceCount * StageCount, ReceiptLine.Count(), 'Invoice-only posting must not create another receipt.');
        Assert.IsTrue(ReceiptLine.FindSet(), 'The original physical receipts must remain.');
        repeat
            ReceiptLine.TestField("Quantity Invoiced", ReceiptLine.Quantity);
            ReceiptLine.TestField("Qty. Rcd. Not Invoiced", 0);
        until ReceiptLine.Next() = 0;
        exit(PostedNo);
    end;

    local procedure GetRetrievalShape(ScenarioId: Code[6]; var SourceCount: Integer; var StageCount: Integer; var AgentCount: Integer)
    begin
        SourceCount := 1;
        StageCount := 1;
        AgentCount := 1;
        case ScenarioId of
            'CP-077', 'CP-079':
                StageCount := 2;
            'CP-078', 'CP-080':
                begin
                    SourceCount := 2;
                    StageCount := 2;
                    AgentCount := 2;
                end;
        end;
    end;

    local procedure MapAndCaptureRetrievedEntry(Entry: Record CommissionEntry; Ordinal: Integer; ExpectedEntry: Record CommissionEntry; var TempMappedExpectations: Record CommissionEntry temporary; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary; DocumentNet: Decimal; DocumentGross: Decimal)
    begin
        TempMappedExpectations := ExpectedEntry;
#pragma warning disable PC0037
        TempMappedExpectations."Document Line No." := Entry."Document Line No.";
#pragma warning restore PC0037
        TempMappedExpectations.Insert(false);
        StorePreparedEntryCalculation(Entry, Ordinal, TempPreparedCalculations, TempActualEntries, TempActualCalculations, DocumentNet, DocumentGross);
    end;

    internal procedure RunPreparedSalesPosting(ScenarioId: Code[6]; var SalesHeader: Record "Sales Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2] of Decimal; var TempExpectedEntries: Record CommissionEntry temporary; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary)
    var
        SalesLine: Record "Sales Line";
        ShipmentLine: Record "Sales Shipment Line";
        Entry: Record CommissionEntry;
        OriginalSourceNo: Code[20];
        PhysicalNo: Code[20];
        PostedNos: array[2] of Code[20];
        SourceQuantity: Decimal;
        ExpectedNet: Decimal;
        ExpectedGross: Decimal;
        Stage: Integer;
        StageCount: Integer;
    begin
        OriginalSourceNo := SalesHeader."No.";
        SalesHeader.TestField("Currency Code", '');
        SalesHeader.Validate("BET FN Agent No", Agent.Code);
        SalesHeader.Modify(true);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", OriginalSourceNo);
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        Assert.AreEqual(1, SalesLine.Count(), 'The single-agent posting scenario requires exactly one real item line.');
        Assert.IsTrue(SalesLine.FindFirst(), 'The prepared sales source line must exist.');
        SourceQuantity := SalesLine.Quantity;
        ExpectedNet := SalesLine.Amount;
        ExpectedGross := SalesLine."Amount Including VAT";
        StageCount := 1;
        if ScenarioId = 'CP-057' then begin
            StageCount := 2;
            Assert.AreEqual(SourceQuantity, PartQuantities[1] + PartQuantities[2], 'The two partial quantities must exhaust the original order quantity.');
        end;
        if ScenarioId = 'CP-055' then begin
            SalesLine.Validate("Qty. to Ship", SourceQuantity);
            SalesLine.Validate("Qty. to Invoice", 0);
            SalesLine.Modify(true);
            PhysicalNo := LibrarySales.PostSalesDocument(SalesHeader, true, false);
            Entry.SetRange("Source Document No.", OriginalSourceNo);
            Assert.AreEqual(0, Entry.Count(), 'Physical sales posting must not create commission entries.');
            Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", OriginalSourceNo, SalesLine."Line No."), 'The shipped order line must remain.');
            SalesLine.TestField("Quantity Shipped", SourceQuantity);
            SalesLine.TestField("Quantity Invoiced", 0);
            SalesLine.TestField("Qty. Shipped Not Invoiced", SourceQuantity);
            SalesLine.TestField("Outstanding Quantity", 0);
            Assert.IsTrue(ShipmentLine.Get(PhysicalNo, SalesLine."Line No."), 'The real shipment line must exist.');
            ShipmentLine.TestField(Quantity, SourceQuantity);
            ShipmentLine.TestField("Quantity Invoiced", 0);
        end;
        for Stage := 1 to StageCount do begin
            Assert.IsTrue(SalesHeader.Get(SalesHeader."Document Type", OriginalSourceNo), 'The original sales header must remain until its invoice is posted.');
            Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", OriginalSourceNo, SalesLine."Line No."), 'The original sales line must remain until its invoice is posted.');
            if ScenarioId = 'CP-057' then begin
                SalesLine.Validate("Qty. to Ship", PartQuantities[Stage]);
                SalesLine.Validate("Qty. to Invoice", PartQuantities[Stage]);
            end else
                if ScenarioId = 'CP-055' then begin
                    SalesLine.Validate("Qty. to Ship", 0);
                    SalesLine.Validate("Qty. to Invoice", SourceQuantity);
                end;
            SalesLine.Modify(true);
            PostedNos[Stage] := LibrarySales.PostSalesDocument(SalesHeader, ScenarioId <> 'CP-055', true);
            CapturePreparedPosting(PostedNos[Stage], OriginalSourceNo, SalesLine."Line No.", Stage, TempExpectedEntries, TempPreparedCalculations, TempActualEntries, TempActualCalculations);
            if (StageCount = 2) and (Stage = 1) then begin
                Assert.IsTrue(SalesLine.Get(SalesLine."Document Type", OriginalSourceNo, SalesLine."Line No."), 'The partially invoiced sales line must remain.');
                SalesLine.TestField("Quantity Shipped", PartQuantities[1]);
                SalesLine.TestField("Quantity Invoiced", PartQuantities[1]);
                SalesLine.TestField("Outstanding Quantity", PartQuantities[2]);
            end;
        end;
        if StageCount = 2 then
            Assert.AreNotEqual(PostedNos[1], PostedNos[2], 'Partial postings must create different invoice documents.');
        if ScenarioId = 'CP-058' then begin
            ExpectedNet := -ExpectedNet;
            ExpectedGross := -ExpectedGross;
        end;
        VerifyPreparedPostingTotals(OriginalSourceNo, StageCount, SourceQuantity, ExpectedNet, ExpectedGross);
        RefreshPreparedEntries(TempActualEntries, TempActualCalculations);
        if ScenarioId = 'CP-055' then begin
            ShipmentLine.Reset();
            ShipmentLine.SetRange("Order No.", OriginalSourceNo);
            ShipmentLine.SetRange("Order Line No.", SalesLine."Line No.");
            Assert.AreEqual(1, ShipmentLine.Count(), 'Invoice-only posting must not create another physical shipment.');
            Assert.IsTrue(ShipmentLine.FindFirst(), 'The original shipment must remain.');
            ShipmentLine.TestField("Quantity Invoiced", SourceQuantity);
        end;
    end;

    internal procedure RunPreparedPurchasePosting(ScenarioId: Code[6]; var PurchaseHeader: Record "Purchase Header"; Agent: Record "BET FN Agent"; PartQuantities: array[2] of Decimal; SecondVendorInvoiceNo: Code[20]; var TempExpectedEntries: Record CommissionEntry temporary; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary)
    var
        PurchaseLine: Record "Purchase Line";
        ReceiptLine: Record "Purch. Rcpt. Line";
        Entry: Record CommissionEntry;
        OriginalSourceNo: Code[20];
        PhysicalNo: Code[20];
        PostedNos: array[2] of Code[20];
        SourceQuantity: Decimal;
        ExpectedNet: Decimal;
        ExpectedGross: Decimal;
        Stage: Integer;
        StageCount: Integer;
    begin
        OriginalSourceNo := PurchaseHeader."No.";
        PurchaseHeader.TestField("Currency Code", '');
        PurchaseHeader.Validate("BET FN Agent No", Agent.Code);
        PurchaseHeader.Modify(true);
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", OriginalSourceNo);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        Assert.AreEqual(1, PurchaseLine.Count(), 'The single-agent posting scenario requires exactly one real purchase item line.');
        Assert.IsTrue(PurchaseLine.FindFirst(), 'The prepared purchase source line must exist.');
        SourceQuantity := PurchaseLine.Quantity;
        ExpectedNet := PurchaseLine.Amount;
        ExpectedGross := PurchaseLine."Amount Including VAT";
        StageCount := 1;
        if ScenarioId = 'CP-064' then begin
            StageCount := 2;
            Assert.AreEqual(SourceQuantity, PartQuantities[1] + PartQuantities[2], 'The two partial quantities must exhaust the original purchase quantity.');
        end;
        if ScenarioId = 'CP-062' then begin
            PurchaseLine.Validate("Qty. to Receive", SourceQuantity);
            PurchaseLine.Validate("Qty. to Invoice", 0);
            PurchaseLine.Modify(true);
            PhysicalNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);
            Entry.SetRange("Source Document No.", OriginalSourceNo);
            Assert.AreEqual(0, Entry.Count(), 'Physical purchase posting must not create commission entries.');
            Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", OriginalSourceNo, PurchaseLine."Line No."), 'The received purchase order line must remain.');
            PurchaseLine.TestField("Quantity Received", SourceQuantity);
            PurchaseLine.TestField("Quantity Invoiced", 0);
            PurchaseLine.TestField("Qty. Rcd. Not Invoiced", SourceQuantity);
            PurchaseLine.TestField("Outstanding Quantity", 0);
            Assert.IsTrue(ReceiptLine.Get(PhysicalNo, PurchaseLine."Line No."), 'The real receipt line must exist.');
            ReceiptLine.TestField(Quantity, SourceQuantity);
            ReceiptLine.TestField("Quantity Invoiced", 0);
        end;
        for Stage := 1 to StageCount do begin
            Assert.IsTrue(PurchaseHeader.Get(PurchaseHeader."Document Type", OriginalSourceNo), 'The purchase header must remain until its invoice is posted.');
            Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", OriginalSourceNo, PurchaseLine."Line No."), 'The purchase line must remain until its invoice is posted.');
            if (Stage = 2) or (ScenarioId = 'CP-062') then begin
                Assert.AreNotEqual('', SecondVendorInvoiceNo, 'The next real purchase invoice requires an explicitly prepared unique vendor invoice number.');
                PurchaseHeader.Validate("Vendor Invoice No.", SecondVendorInvoiceNo);
                PurchaseHeader.Modify(true);
            end;
            if ScenarioId = 'CP-064' then begin
                PurchaseLine.Validate("Qty. to Receive", PartQuantities[Stage]);
                PurchaseLine.Validate("Qty. to Invoice", PartQuantities[Stage]);
            end else
                if ScenarioId = 'CP-062' then begin
                    PurchaseLine.Validate("Qty. to Receive", 0);
                    PurchaseLine.Validate("Qty. to Invoice", SourceQuantity);
                end;
            PurchaseLine.Modify(true);
            PostedNos[Stage] := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, ScenarioId <> 'CP-062', true);
            CapturePreparedPosting(PostedNos[Stage], OriginalSourceNo, PurchaseLine."Line No.", Stage, TempExpectedEntries, TempPreparedCalculations, TempActualEntries, TempActualCalculations);
            if (StageCount = 2) and (Stage = 1) then begin
                Assert.IsTrue(PurchaseLine.Get(PurchaseLine."Document Type", OriginalSourceNo, PurchaseLine."Line No."), 'The partially invoiced purchase line must remain.');
                PurchaseLine.TestField("Quantity Received", PartQuantities[1]);
                PurchaseLine.TestField("Quantity Invoiced", PartQuantities[1]);
                PurchaseLine.TestField("Outstanding Quantity", PartQuantities[2]);
            end;
        end;
        if StageCount = 2 then
            Assert.AreNotEqual(PostedNos[1], PostedNos[2], 'Partial purchase postings must create different invoice documents.');
        if ScenarioId = 'CP-065' then begin
            ExpectedNet := -ExpectedNet;
            ExpectedGross := -ExpectedGross;
        end;
        VerifyPreparedPostingTotals(OriginalSourceNo, StageCount, SourceQuantity, ExpectedNet, ExpectedGross);
        RefreshPreparedEntries(TempActualEntries, TempActualCalculations);
        if ScenarioId = 'CP-062' then begin
            ReceiptLine.Reset();
            ReceiptLine.SetRange("Order No.", OriginalSourceNo);
            ReceiptLine.SetRange("Order Line No.", PurchaseLine."Line No.");
            Assert.AreEqual(1, ReceiptLine.Count(), 'Invoice-only posting must not create another physical receipt.');
            Assert.IsTrue(ReceiptLine.FindFirst(), 'The original receipt must remain.');
            ReceiptLine.TestField("Quantity Invoiced", SourceQuantity);
        end;
    end;

    local procedure CapturePreparedPosting(PostedNo: Code[20]; SourceNo: Code[20]; SourceLineNo: Integer; Ordinal: Integer; var TempExpectedEntries: Record CommissionEntry temporary; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary)
    var
        Entry: Record CommissionEntry;
    begin
        Assert.IsTrue(TempExpectedEntries.Get(Ordinal), 'Every posting stage requires one independently prepared entry expectation.');
        TempExpectedEntries.TestField("Source Document No.", SourceNo);
        TempExpectedEntries.TestField("Document Line No.", SourceLineNo);
        Entry.SetRange("Document Type", TempExpectedEntries."Document Type");
        Entry.SetRange("Document No.", PostedNo);
        Assert.AreEqual(1, Entry.Count(), 'A single-source posting must create exactly one entry before filtering by agent.');
        Entry.SetRange("Agent No.", TempExpectedEntries."Agent No.");
        Assert.IsTrue(Entry.FindFirst(), 'The real entry for the prepared agent must exist.');
        StorePreparedEntryCalculation(Entry, Ordinal, TempPreparedCalculations, TempActualEntries, TempActualCalculations, Entry."Amount (LCY)", Entry."Amount Including VAT (LCY)");
    end;

    local procedure StorePreparedEntryCalculation(Entry: Record CommissionEntry; Ordinal: Integer; var TempPreparedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary; DocumentNet: Decimal; DocumentGross: Decimal)
    var
        CalculationLine: Record CommissionCalculationLine;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
    begin
        TempActualEntries := Entry;
#pragma warning disable PC0037
        TempActualEntries."Entry No." := Ordinal;
#pragma warning restore PC0037
        TempActualEntries.Insert(false);
        TempPreparedCalculations.Reset();
        TempPreparedCalculations.SetRange("Line No.", Ordinal);
        Assert.AreEqual(1, TempPreparedCalculations.Count(), 'Each entry requires one separately prepared native calculation input.');
        Assert.IsTrue(TempPreparedCalculations.FindFirst(), 'The prepared calculation context must exist.');
        CalculationLine := TempPreparedCalculations;
        CalculatorTestLib.PrepareCalculationFromEntry(Entry, CalculationLine);
        CalculatorTestLib.CalculatePreparedEntry(Entry, CalculationLine, DocumentNet, DocumentGross);
        TempActualCalculations := CalculationLine;
        TempActualCalculations.Insert(false);
    end;

    local procedure RefreshPreparedEntries(var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary)
    var
        Entry: Record CommissionEntry;
    begin
        TempActualCalculations.Reset();
        Assert.IsTrue(TempActualCalculations.FindSet(), 'Every collected posting needs its real entry identity.');
        repeat
            Assert.IsTrue(Entry.Get(TempActualCalculations."Commission Entry No."), 'Every original entry must still exist after the complete posting sequence.');
            Assert.IsTrue(TempActualEntries.Get(TempActualCalculations."Line No."), 'The original posting snapshot must exist.');
            Entry.TestField("Document No.", TempActualEntries."Document No.");
            TempActualEntries := Entry;
#pragma warning disable PC0037
            TempActualEntries."Entry No." := TempActualCalculations."Line No.";
#pragma warning restore PC0037
            TempActualEntries.Modify(false);
        until TempActualCalculations.Next() = 0;
    end;

    local procedure VerifyPreparedPostingTotals(SourceNo: Code[20]; ExpectedCount: Integer; ExpectedQuantity: Decimal; ExpectedNet: Decimal; ExpectedGross: Decimal)
    var
        Entry: Record CommissionEntry;
    begin
        Entry.SetRange("Source Document No.", SourceNo);
        Assert.AreEqual(ExpectedCount, Entry.Count(), 'The complete posting sequence must not create missing, duplicate or foreign-agent entries.');
        Entry.CalcSums(Quantity, Amount, "Amount (LCY)", "Amount Including VAT", "Amount Including VAT (LCY)");
        Entry.TestField(Quantity, ExpectedQuantity);
        Entry.TestField(Amount, ExpectedNet);
        Entry.TestField("Amount (LCY)", ExpectedNet);
        Entry.TestField("Amount Including VAT", ExpectedGross);
        Entry.TestField("Amount Including VAT (LCY)", ExpectedGross);
    end;

    internal procedure VerifyPreparedPostingResults(var TempExpectedEntries: Record CommissionEntry temporary; var TempExpectedCalculations: Record CommissionCalculationLine temporary; var TempActualEntries: Record CommissionEntry temporary; var TempActualCalculations: Record CommissionCalculationLine temporary; CommissionSourceNo: Code[20]; MainAgentNo: Code[20])
    var
        PostedLine: Record PostedDocCommissionLine;
        TempActualCount: Record CommissionEntry temporary;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
    begin
        TempExpectedEntries.Reset();
        TempActualEntries.Reset();
        TempExpectedCalculations.Reset();
        TempActualCalculations.Reset();
        Assert.AreEqual(TempExpectedEntries.Count(), TempActualEntries.Count(), 'Every independently expected entry must be produced.');
        Assert.AreEqual(TempExpectedCalculations.Count(), TempActualCalculations.Count(), 'Every calculation oracle must be exercised exactly once; extra expectations cannot be ignored.');
        TempActualCount.Copy(TempActualEntries, true);
        Assert.IsTrue(TempExpectedEntries.FindSet(), 'Posting verification requires independent nonempty expectations.');
        repeat
            Assert.IsTrue(TempActualEntries.Get(TempExpectedEntries."Entry No."), 'Each expected posting result must exist.');
            VerifyPostedEntryState(TempActualEntries, TempExpectedEntries);
            TempActualEntries.TestField("Document Type", TempExpectedEntries."Document Type");
            TempActualEntries.TestField("Agent No.", TempExpectedEntries."Agent No.");
            TempActualEntries.TestField("Original Commission Code", TempExpectedEntries."Original Commission Code");
            TempActualEntries.TestField("Discount Amount (LCY)", TempExpectedEntries."Discount Amount (LCY)");
            PostedLine.Reset();
            PostedLine.SetRange("Posted Document No.", TempActualEntries."Document No.");
            PostedLine.SetRange("Posted Document Line No.", TempActualEntries."Document Line No.");
            TempActualCount.Reset();
            TempActualCount.SetRange("Document No.", TempActualEntries."Document No.");
            TempActualCount.SetRange("Document Line No.", TempActualEntries."Document Line No.");
            Assert.AreEqual(TempActualCount.Count(), PostedLine.Count(), 'Every posted assignment must correspond to an actual source/agent entry, with no extras.');
            PostedLine.SetRange("Agent No.", TempActualEntries."Agent No.");
            Assert.AreEqual(1, PostedLine.Count(), 'Each actual entry needs exactly one real posted source assignment.');
            Assert.IsTrue(PostedLine.FindFirst(), 'The real posted commission source assignment must exist.');
            VerifyPostedSourceLink(PostedLine, CommissionSourceNo, TempActualEntries."Document Line No.", TempExpectedEntries."Commission Rate", TempExpectedEntries."Original Commission Rate", TempExpectedEntries."Agent No." = MainAgentNo);
            PostedLine.TestField("Commission Code 20", TempExpectedEntries."Commission Code");
            PostedLine.TestField("Original Commission Code 20", TempExpectedEntries."Original Commission Code");
            PostedLine.TestField("Manual Commission", TempExpectedEntries."Manual Commission");
            TempExpectedCalculations.Reset();
            TempExpectedCalculations.SetRange("Line No.", TempExpectedEntries."Entry No.");
            Assert.IsTrue(TempExpectedCalculations.FindFirst(), 'Every posted entry requires explicit calculation expectations.');
            Assert.IsTrue(TempActualCalculations.Get(TempExpectedCalculations."Document No.", TempExpectedCalculations."Line No."), 'Every posted entry must pass through the selected calculator.');
            CalculatorTestLib.VerifyPreparedEntry(TempActualCalculations, TempExpectedCalculations);
        until TempExpectedEntries.Next() = 0;
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        // Always create a fresh simple location for test isolation
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        exit(Location.Code);
    end;
    #endregion

    #region local
    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        if not IsInitialized then begin
            BETFNLazySetup.Run();
            LibrarySales.SetStockoutWarning(false);

            if not BETFNFashionSetup.Get() then
                CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
            BETFNFashionSetup.Validate("Skip Stock Value Entries", true);
            BETFNFashionSetup.Modify(false);

            IsInitialized := true;
            Commit(); // Preserve the one-time setup across test transaction rollbacks.
        end;
        TestProfile.Apply();
    end;
    #endregion

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";

    [ConfirmHandler]
    procedure ConfirmHandlerYes(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;
}
