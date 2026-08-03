namespace BeTerna.Fashion.Test.Intercompany;

using Microsoft.Warehouse.Setup;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Intercompany.Partner;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Location;
using Microsoft.Intercompany.Inbox;
using Microsoft.Intercompany.Journal;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Document;
using Microsoft.Foundation.NoSeries;
using Microsoft.Sales.Customer;
using Microsoft.Purchases.History;
using Microsoft.Sales.History;
using Microsoft.Foundation.Shipping;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Intercompany.Outbox;
using Microsoft.Pricing.Calculation;
// [FEATURE] [Sales] [Invoice] [Credit Memo] [Purchase] [intercompany]
codeunit 92009 "Intercompany ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    trigger OnRun()
    begin
    end;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        LibrarySales: Codeunit "Library - Sales";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryInventory: Codeunit "Library - Inventory";
        IntercompanyScenario: Codeunit "IntercompanyScenario";
        SalesScenario: Codeunit "SalesScenario";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        Assert: Codeunit Assert;
        DefaultSimpleLocationCode: Code[10];
        IsInitialized: Boolean;

    [Test]
    procedure CreateAndReleaseSalesOrder()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Check if IC Inbox is created in IC Target Company.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // [WHEN] Create Sales Order and release
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction

        // [THEN] IC Inbox Transaction must exist
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No."), 'IC Inbox not found');

        // [THEN] IC Status must be "Pending"
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);
    end;

    [Test]
    procedure CreateSalesOrderAndProcessInbox()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        HandledICInboxTrans: Record "Handled IC Inbox Trans.";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Process IC Inbox in target company. Check if Purchase Order has been created.

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Location
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // [GIVEN] Create Sales Order and release
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);

        // [WHEN] Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.");
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Find Handled IC Inbox
        Assert.IsTrue(FindHandledInboxTransaction(HandledICInboxTrans, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'Handled IC Inbox nicht gefunden');

        // [THEN] Check created Purchase Order
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Intercompany Dest Subt", SalesHeader."Document Type");
        PurchaseHeader.SetRange("BET FN Intercompany Dest No", SalesHeader."No.");
        Assert.RecordIsNotEmpty(PurchaseHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                PurchaseLine.Reset();
                PurchaseLine.SetRange("BET FN Intercompany Dest Subt", SalesLine."Document Type");
                PurchaseLine.SetRange("BET FN Intercompany Dest No", SalesLine."Document No.");
                PurchaseLine.SetRange("BET FN Intercompany Dest Ln No", SalesLine."Line No.");
                PurchaseLine.FindFirst();

                PurchaseLine.TestField(Type, SalesLine.Type);
                PurchaseLine.TestField("No.", SalesLine."No.");
                PurchaseLine.TestField("Variant Code", SalesLine."Variant Code");
                PurchaseLine.TestField("Direct Unit Cost", SalesLine."Unit Price");
                PurchaseLine.TestField("Line Discount %", SalesLine."Line Discount %");
            until SalesLine.Next() = 0;
    end;

    [Test]
    procedure UpdateSalesOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        LastLineNo: Integer;
        NewQuantity: Decimal;
        NewUnitPrice: Decimal;
    begin
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Process IC Inbox in target company. Check if Purchase Order has been created.
        // [SCENARIO] Modify Sales Order -> Check if Purchase Order has been modified.

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Sales Order and release
        Location.Get(GetDefaultSimpleLocationCode());

        // Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        SalesScenario.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.", 2);
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        // [GIVEN] Process IC Inbox
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] Reset Sales Order and update Sales Order Lines with new Quantities and Prices
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        LibrarySales.ReopenSalesDocument(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                // Double quantities and halve prices
                NewQuantity := SalesLine.Quantity * 2;
                if NewQuantity <= 0 then
                    NewQuantity := 1;

                NewUnitPrice := Round(SalesLine."Unit Price" / 2);
                if NewUnitPrice <= 0 then
                    NewUnitPrice := 1;

                SalesLine.Validate(Quantity, NewQuantity);
                SalesLine.Validate("Unit Price", NewUnitPrice);
                SalesLine.Modify();
            until SalesLine.Next() = 0;

        // [GIVEN] Delete last Sales Order Line -> Purchase Order Line must be deleted.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindLast();
        LastLineNo := SalesLine."Line No.";
        SalesLine.Delete(true);

        // [WHEN] Re-release sales order and process IC Inbox transaction
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Check update: Purchase order lines must match sales order lines
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                PurchaseLine.Reset();
                PurchaseLine.SetRange("BET FN Intercompany Dest Subt", SalesLine."Document Type");
                PurchaseLine.SetRange("BET FN Intercompany Dest No", SalesLine."Document No.");
                PurchaseLine.SetRange("BET FN Intercompany Dest Ln No", SalesLine."Line No.");
                PurchaseLine.FindFirst();
                PurchaseLine.TestField(Type, SalesLine.Type);
                PurchaseLine.TestField("No.", SalesLine."No.");
                PurchaseLine.TestField("Variant Code", SalesLine."Variant Code");
                PurchaseLine.TestField("Direct Unit Cost", SalesLine."Unit Price");
                PurchaseLine.TestField("Line Discount %", SalesLine."Line Discount %");
            until SalesLine.Next() = 0;

        // [THEN] Purchasing order line for the deleted sales order line must no longer exist
        PurchaseLine.Reset();
        PurchaseLine.SetRange("BET FN Intercompany Dest Subt", SalesLine."Document Type");
        PurchaseLine.SetRange("BET FN Intercompany Dest No", SalesLine."Document No.");
        PurchaseLine.SetRange("BET FN Intercompany Dest Ln No", LastLineNo);
        Assert.RecordIsEmpty(PurchaseLine);
    end;

    [Test]
    procedure CreateSOandShipAndInvoice()
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    // Text001Msg: Label 'Intercompany posting is not supported for directly posted orders (ship/invoice). Please use a warehouse shipment document for posting.';
    begin
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Post Sales Order (Ship/Invoice). Check if Purchase Receipt and Purchase Invoice have been posted.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Create Sales Order and IC Inbox Transaction.
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'IC Inbox Auftragsfreigabe nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] Post Sales Order (Ship/Invoice)
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Qty. to Ship", SalesLine.Quantity);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");

        // [THEN] Sales Order cannot be posted

        asserterror LibrarySales.PostSalesDocument(SalesHeader, true, true);
    end;

    [Test]
    procedure CreateSOandShipWithWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        NoSeries: Codeunit "No. Series";
    begin
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Create Sales Order with Warehouse Shipment. Post Warehouse Shipment. Check, if Warehouse Receipt is created.

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Sales Order and process IC Inbox Transaction.
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'IC Inbox not found (Sales Order)');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] Create and post Warehouse Shipment
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader."No.", 0, true);

        // [WHEN] Process IC Inbox Transaction for Warehouse Shipment
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)), 'IC Inbox not found (Warehouse Shipment)');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Warehouse Receipt for Purchase Order must be posted
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                PurchaseLine.Reset();
                PurchaseLine.SetRange("BET FN Intercompany Dest Subt", SalesLine."Document Type");
                PurchaseLine.SetRange("BET FN Intercompany Dest No", SalesLine."Document No.");
                PurchaseLine.SetRange("BET FN Intercompany Dest Ln No", SalesLine."Line No.");
                PurchaseLine.FindFirst();
                PurchaseLine.TestField(Type, SalesLine.Type);
                PurchaseLine.TestField("No.", SalesLine."No.");
                PurchaseLine.TestField("Variant Code", SalesLine."Variant Code");
                PurchaseLine.TestField("Direct Unit Cost", SalesLine."Unit Price");
                PurchaseLine.TestField("Line Discount %", SalesLine."Line Discount %");

                // [THEN] Geb. WA-Zeile für Bestellzeile muss existeiren
                PostedWhseReceiptLine.Reset();
                PostedWhseReceiptLine.SetRange("BET FN Order No", PurchaseLine."Document No.");
                PostedWhseReceiptLine.SetRange("BET FN Order Line No", PurchaseLine."Line No.");
                Assert.RecordIsNotEmpty(PostedWhseReceiptLine);
            until SalesLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    procedure CreateSOandShipAndInvoiceWithWsheShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Customer: Record Customer;
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchInvLine: Record "Purch. Inv. Line";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesLine: Record "Sales Line";
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        NoSeries: Codeunit "No. Series";
        NoOfICInboxTransactions: Integer;
        NoOfICOutboxTransactions: Integer;
    begin
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Create Sales Order with Warehouse Shipment. Post Warehouse Shipment. Create Sales Invoice and post it. Check, if Posted Purchase Invoice is correct.

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Sales Order and process IC Inbox Transaction
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        NoOfICInboxTransactions := GetNoOfICInboxTransactions();
        NoOfICOutboxTransactions := GetNoOfICOutboxTransactions();

        // [GIVEN] Create Warehouse Shipment with Sales Invoice and post both documents
        SalesScenario.CreateTypeOfSendDocument_FN(BETFNTypeofSendDocument, 0, true, false, false, false);
        Customer.Get(SalesHeader."Sell-to Customer No.");
        Customer."BET FN Type Of Send Invoice" := BETFNTypeofSendDocument.Code;
        Customer.Modify();
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        NoSeries.PeekNextNo(SalesHeader."Shipping No. Series");

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader."No.", 0, true);

        // [GIVEN] 1. Find IC Inbox Transaction for Warehouse Shipment and process it
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] 2. Find IC Inbox Transaction for Purchase Invoice and process it
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Invoice", GetSalesInvoiceNo(SalesHeader)), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Posted Sales Invoice and Posted Purchase Invoice must exist
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                // [THEN] Check related Posted Sales Invoice
                SalesInvoiceLine.Reset();
                SalesInvoiceLine.SetRange("Order No.", SalesLine."Document No.");
                SalesInvoiceLine.SetRange("Order Line No.", SalesLine."Line No.");
                SalesInvoiceLine.FindFirst();
                SalesInvoiceHeader.Get(SalesInvoiceLine."Document No.");
                SalesInvoiceHeader.TestField("BET FN Intercompany Source Co", ICPartner."Inbox Details");
                // [THEN] Check related Posted Purchase Invoice
                PurchInvLine.Reset();
                PurchInvLine.SetRange("BET FN Posted Sales Doc No", SalesInvoiceLine."Document No.");
                PurchInvLine.SetRange("BET FN Posted Sales Doc Ln No", SalesInvoiceLine."Line No.");
                PurchInvLine.FindFirst();
                PurchInvLine.TestField("Direct Unit Cost", SalesInvoiceLine."Unit Price");
                PurchInvLine.TestField("Line Discount %", SalesInvoiceLine."Line Discount %");
                PurchInvLine.TestField("Inv. Discount Amount", SalesInvoiceLine."Inv. Discount Amount");
            until SalesLine.Next() = 0;

        // [THEN] There must be no further IC inbox/outbox transactions that may have been generated (by CRONUS standard IC).
        Assert.AreEqual(NoOfICInboxTransactions, GetNoOfICInboxTransactions(), 'Zusätzliche IC Inbox Transaktion');
        Assert.AreEqual(NoOfICOutboxTransactions, GetNoOfICOutboxTransactions(), 'Zusätzliche IC Outbox Transaktion');
    end;

    [Test]
    procedure CreateSalesOrderAndDeleteIt()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        HandledICInboxTrans: Record "Handled IC Inbox Trans.";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, anschließend löschen. Prüfen, ob EK-Bestellung gelöscht wurde

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Create Sales Order and process IC Inbox Transaction
        Location.Get(GetDefaultSimpleLocationCode());

        // Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);

        // Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Intercompany Dest Subt", SalesHeader."Document Type");
        PurchaseHeader.SetRange("BET FN Intercompany Dest No", SalesHeader."No.");
        PurchaseHeader.FindFirst();

        // [WHEN] Verkaufsauftrag öffnen und löschen, IC Inbox Transaktion verarbeiten
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        LibrarySales.ReopenSalesDocument(SalesHeader);
        SalesHeader.Delete(true);

        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Es darf keine neue IC Inbox zum Löschen des VK-Auftrags erzeugt worden sein (Endlosschleife)
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("BET FN Delete Sales Order No", PurchaseHeader."BET FN Intercompany Dest No");
        Assert.RecordIsEmpty(ICInboxTransaction);

        // [THEN] Handled IC Inbox Transaktion mit "Delete Purch. Order No." finden
        HandledICInboxTrans.Reset();
        HandledICInboxTrans.SetRange("IC Partner Code", ICPartner.Code);
        HandledICInboxTrans.SetRange("Document Type", 5);
        HandledICInboxTrans.SetRange("Document No.", SalesHeader."No.");
        HandledICInboxTrans.FindLast();
        HandledICInboxTrans.TestField("BET FN Delete Purchase Ord No", PurchaseHeader."No.");
        // Bestellung prüfen

        // [THEN] Einkaufsbestellung darf nicht mehr existieren
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Intercompany Dest Subt", SalesHeader."Document Type");
        PurchaseHeader.SetRange("BET FN Intercompany Dest No", SalesHeader."No.");
        // if PurchaseHeader.FindFirst() then
        //     Error('Einkaufsbestellung nicht gelöscht');
        Assert.RecordIsEmpty(PurchaseHeader);
    end;

    [Test]
    procedure CreateAndReleasePurchaseOrder()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        // [FEATURE] [Purchase] [intercompany]
        // [SCENARIO] Einkaufsbestellung anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und IC Inboxtransaktion verarbeiten
        // Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // [GIVEN] Einkaufsbestellung anlegen
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);

        // [WHEN] Einkaufsbestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] IC Inbox Transaktion finden
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');

        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField("IC Status", PurchaseHeader."IC Status"::Pending);
    end;

    [Test]
    procedure CreatePurchaseOrderAndProcessInbox()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        SalesHeader: Record "Sales Header";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        // Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [WHEN] Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Verkaufsauftrag muss angelegt sein
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", PurchaseHeader."Document Type");
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();

        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField("BET FN Intercompany Dest Co", CompanyName());
        PurchaseHeader.TestField("BET FN Intercompany Dest Subt", SalesHeader."Document Type");
        PurchaseHeader.TestField("BET FN Intercompany Dest No", SalesHeader."No.");

        // [THEN] Auftragszeilen müssen zu Bestellzeilen passen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            SalesLine.Reset();
            SalesLine.SetRange("BET FN Intercompany Src Subt", PurchaseLine."Document Type");
            SalesLine.SetRange("BET FN Intercompany Source No", PurchaseLine."Document No.");
            SalesLine.SetRange("BET FN Intercompany Src Ln No", PurchaseLine."Line No.");
            SalesLine.SetRange("BET FN Intercompany Source Co", PurchaseHeader."BET FN Intercompany Dest Co");
            SalesLine.FindFirst();
            SalesLine.TestField(Type, PurchaseLine.Type);
            SalesLine.TestField("No.", PurchaseLine."No.");
            SalesLine.TestField("Variant Code", PurchaseLine."Variant Code");
            SalesLine.TestField("Unit Price", PurchaseLine."Direct Unit Cost");
            SalesLine.TestField("Line Discount %", PurchaseLine."Line Discount %");

            PurchaseLine.TestField("BET FN Intercompany Dest Co", CompanyName());
            PurchaseLine.TestField("BET FN Intercompany Dest Subt", SalesLine."Document Type");
            PurchaseLine.TestField("BET FN Intercompany Dest No", SalesLine."Document No.");
            PurchaseLine.TestField("BET FN Intercompany Dest Ln No", SalesLine."Line No.");

        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure UpdatePurchaseOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        LastLineNo: Integer;
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Ändern der Einkaufsbestellung -> Prüfen, ob VK-Auftrage aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        PurchaseScenario.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.", 2);
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] EK-Bestellung zurücksetzen und Bestellzeilen mit neuen Mengen und Preisen aktualisieren
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            // Mengen verdoppeln und Preise halbieren
            PurchaseLine.Validate(Quantity, PurchaseLine.Quantity * 2);
            PurchaseLine.Validate("Unit Cost", Round(PurchaseLine."Unit Cost" / 2));
            PurchaseLine.Modify();
        until PurchaseLine.Next() = 0;


        // [GIVEN] Letzte Auftragszeile löschen -> Bestellzeile muss gelöscht werden.
        LastLineNo := SalesLine."Line No.";
        PurchaseLine.Delete(true);

        // [GIVEN] Erneute Freigabe der Einkaufsbestellung
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [WHEN] Verarbeiten der IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Prüfen ob aktualisierte Auftragszeilen zu Bestellzeilen passen
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            SalesLine.Reset();
            SalesLine.SetRange("BET FN Intercompany Src Subt", PurchaseLine."Document Type");
            SalesLine.SetRange("BET FN Intercompany Source No", PurchaseLine."Document No.");
            SalesLine.SetRange("BET FN Intercompany Src Ln No", PurchaseLine."Line No.");
            SalesLine.SetRange("BET FN Intercompany Source Co", PurchaseHeader."BET FN Intercompany Dest Co");
            SalesLine.FindFirst();
            SalesLine.TestField(Type, PurchaseLine.Type);
            SalesLine.TestField("No.", PurchaseLine."No.");
            SalesLine.TestField("Variant Code", PurchaseLine."Variant Code");
            SalesLine.TestField("Unit Price", PurchaseLine."Direct Unit Cost");
            SalesLine.TestField("Line Discount %", PurchaseLine."Line Discount %");
        until PurchaseLine.Next() = 0;

        // [THEN] Auftragszeile zur gelöschten Bestellzeile darf nicht mehr existieren
        SalesLine.Reset();
        SalesLine.SetRange("BET FN Intercompany Src Subt", SalesLine."Document Type");
        SalesLine.SetRange("BET FN Intercompany Source No", SalesLine."Document No.");
        SalesLine.SetRange("BET FN Intercompany Src Ln No", LastLineNo);
        SalesLine.SetRange("BET FN Intercompany Source Co", PurchaseHeader."BET FN Intercompany Dest Co");
        // if SalesLine.FindFirst() then
        //     Error('Auftragszeile nicht gelöscht');
        Assert.RecordIsEmpty(SalesLine);
    end;

    [Test]
    procedure CreatePOandShipWithWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] WA für VK-Auftrag anlegen und buchen
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader."No.", 0, false);

        // [WHEN] IC Eingangstransaktion für WA verarbeiten
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindFirst();
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", SalesShipmentHeader."No."), 'IC Inbox Wareneingang nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Wareneingang muss gebucht sein
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("BET FN Order No", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("BET FN Order Line No", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField(Quantity, PurchaseLine.Quantity);
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    procedure CreatePOandShipAndInvoiceWithWhseShipment()
    var
        Customer: Record Customer;
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchInvLine: Record "Purch. Inv. Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesLine: Record "Sales Line";
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        SalesScenario.CreateTypeOfSendDocument_FN(BETFNTypeofSendDocument, 0, true, false, false, false);
        Customer.Get(ICPartner2."Customer No.");
        Customer."BET FN Type Of Send Invoice" := BETFNTypeofSendDocument.Code;
        Customer.Modify();

        // [GIVEN] EK-Bestellung anlegen und freigeben
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] WA für VK-Auftrag anlegen und buchen
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        // Post Warehouse Document as Ship.
        ShipWarehouseShipmentDocument(SalesHeader."No.", 0, true);

        // [GIVEN] IC Eingangstransaktion für WA finden und verarbeiten
        //  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)), 'IC Inbox Wareneingang nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] IC Eingangstransaktion für EK-Rechnung finden und verarbeiten
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"Invoice", GetSalesInvoiceNo(SalesHeader)), 'IC Inbox für EK-Rechnung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Wareneingang muss gebucht sein
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();
        repeat
            PostedWhseReceiptLine.Reset();
            PostedWhseReceiptLine.SetRange("BET FN Order No", PurchaseLine."Document No.");
            PostedWhseReceiptLine.SetRange("BET FN Order Line No", PurchaseLine."Line No.");
            PostedWhseReceiptLine.FindFirst();
            PostedWhseReceiptLine.TestField("Item No.", PurchaseLine."No.");
            PostedWhseReceiptLine.TestField("Variant Code", PurchaseLine."Variant Code");
            PostedWhseReceiptLine.TestField(Quantity, PurchaseLine.Quantity);
        until PurchaseLine.Next() = 0;

        // [THEN] Geb. Verkaufsrechnung/Geb. Einkaufsrechnung müssen existieren
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                // Zug. Geb. Verkaufsrechnung
                SalesInvoiceLine.Reset();
                SalesInvoiceLine.SetRange("Order No.", SalesLine."Document No.");
                SalesInvoiceLine.SetRange("Order Line No.", SalesLine."Line No.");
                SalesInvoiceLine.FindFirst();
                SalesInvoiceHeader.Get(SalesInvoiceLine."Document No.");
                // Zug. Geb. Einkaufsrechnung
                PurchInvLine.Reset();
                PurchInvLine.SetRange("BET FN Posted Sales Doc No", SalesInvoiceLine."Document No.");
                PurchInvLine.SetRange("BET FN Posted Sales Doc Ln No", SalesInvoiceLine."Line No.");
                PurchInvLine.FindFirst();
                PurchInvLine.TestField("Direct Unit Cost", SalesInvoiceLine."Unit Price");
                PurchInvLine.TestField("Line Discount %", SalesInvoiceLine."Line Discount %");
                PurchInvLine.TestField("Inv. Discount Amount", SalesInvoiceLine."Inv. Discount Amount");
            until SalesLine.Next() = 0;
    end;

    [Test]
    procedure CreatePurchaseOrderAndDeleteIt()
    var
        HandledICInboxTrans: Record "Handled IC Inbox Trans.";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Löschen der EK-Bestellung. Prüfen, ob Verkaufsauftrag auch gelöscht wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Bestellung anlegen und freigeben
        // Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // Verkaufsauftrag finden
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", PurchaseHeader."Document Type");
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();

        // [GIVEN] EK-Bestellung öffnen und löschen
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);
        PurchaseHeader.Delete(true);

        // [WHEN] Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No."), 'IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Es darf keine neue IC Inbox zum Löschen der EK-Bestellung erzeugt worden sein (Endlosschleife)
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("BET FN Delete Purchase Ord No", SalesHeader."BET FN Intercompany Source No");
        Assert.RecordIsEmpty(ICInboxTransaction);

        // [THEN] Handled IC Inbox Transaktion mit "Delete Sales Order No." muss existieren
        HandledICInboxTrans.Reset();
        HandledICInboxTrans.SetRange("IC Partner Code", ICPartner.Code);
        HandledICInboxTrans.SetRange("Document Type", 5);
        HandledICInboxTrans.SetRange("Document No.", PurchaseHeader."No.");
        HandledICInboxTrans.FindLast();
        HandledICInboxTrans.TestField("BET FN Delete Sales Order No", SalesHeader."No.");

        // [THEN] Verkaufsauftrag muss gelöscht sein
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", PurchaseHeader."Document Type");
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        Assert.RecordIsEmpty(SalesHeader);
    end;

    [Test]
    procedure CreatePurchReturnOrderAndProcessInbox()
    var
        HandledICInboxTrans: Record "Handled IC Inbox Trans.";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        ReturnShipmentLine: Record "Return Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        PostedDocumentNo: Code[20];
    begin
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsreklamation, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Reklamation erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] EK-Reklamation anlegen und freigeben.
        // Update own IC Partner Code in Company Information
        Location.Get(GetDefaultSimpleLocationCode());
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Reklamation anlegen und freigeben
        PurchaseScenario.CreateSingleLinePurchaseReturnOrder(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // IC Inbox wird im Gegensatz zum Verkaufsauftrag erst mit Buchung und nicht mit Freigabe erstellt.
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // Process IC Inbox
        IntercompanyScenario.UpdateICPartnerInICSetup(ICPartner2.Code);
        Assert.IsTrue(FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, ICInboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt", PostedDocumentNo), 'IC Inbox aus EK-Reklamation nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Verkaufsreklamation muss existieren.
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", 0);
        SalesHeader.SetRange("BET FN Intercompany Source No", PostedDocumentNo);
        SalesHeader.FindFirst();
        SalesHeader.TestField("Sell-to Customer No.", ICPartner."Customer No.");
        SalesHeader.TestField("Bill-to Customer No.", ICPartner."Customer No.");

        ReturnShipmentLine.Reset();
        ReturnShipmentLine.SetRange("Document No.", PostedDocumentNo);
        ReturnShipmentLine.FindSet();
        repeat
            SalesLine.Reset();
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange("BET FN Intercompany Source No", ReturnShipmentLine."Document No.");
            SalesLine.SetRange("BET FN Intercompany Src Ln No", ReturnShipmentLine."Line No.");
            SalesLine.FindFirst();
            SalesLine.TestField("No.", ReturnShipmentLine."No.");
            SalesLine.TestField("Variant Code", ReturnShipmentLine."Variant Code");
            SalesLine.TestField(Quantity, ReturnShipmentLine.Quantity);
            SalesLine.TestField("Unit Price", ReturnShipmentLine."Direct Unit Cost");
            SalesLine.TestField("Line Discount %", ReturnShipmentLine."Line Discount %");
            SalesLine.TestField("Return Reason Code", ReturnShipmentLine."Return Reason Code");
            SalesLine.TestField("BET FN Intercompany Source Co", ICPartner."Inbox Details");
            SalesLine.TestField("BET FN Intercompany Src Subt", 0);
            SalesLine.TestField("BET FN Intercompany Source No", ReturnShipmentLine."Document No.");
            SalesLine.TestField("BET FN Intercompany Src Ln No", ReturnShipmentLine."Line No.");
        until ReturnShipmentLine.Next() = 0;

        // [THEN] Handled IC Inbox Transaction must exist.
        FindHandledInboxTransaction(HandledICInboxTrans, ICPartner.Code, HandledICInboxTrans."Document Type"::"BET FN Posted Return Shpt/Rcpt", PostedDocumentNo);
    end;

    #region handlers

    [ReportHandler]
    procedure HandleReportSalesInvoice(var BETFNSalesInvoiceFashion: Report "BET FN Sales Invoice Fashion")
    begin
        // FN Verkaufsrechnung
    end;

    #endregion handlers

    #region helpers

    local procedure CreateICPartners(var ICPartner: Record "IC Partner"; var ICPartner2: Record "IC Partner"; LocationCode: Code[20])
    var
        OwnICPartner: Code[20];
        ExtICPartner: Code[20];
        CustomerNo: Code[20];
        VendorNo: Code[20];
    begin
        // 2 IC Partner erstellen & konfigurieren
        OwnICPartner := IntercompanyScenario.CreateICPartner();
        ExtICPartner := IntercompanyScenario.CreateICPartner();
        ICPartner.Get(OwnICPartner);
        ICPartner2.Get(ExtICPartner);
        CustomerNo := IntercompanyScenario.CreateCustomer(0, OwnICPartner, LocationCode);
        VendorNo := IntercompanyScenario.CreateVendor(0, ExtICPartner, LocationCode);

        ICPartner."Inbox Type" := ICPartner."Inbox Type"::Database;
        ICPartner."Inbox Details" := CopyStr(CompanyName(), 1, 250);
        ICPartner."Customer No." := CustomerNo;
        ICPartner."Vendor No." := VendorNo;
        ICPartner.Modify();

        ICPartner2."Inbox Type" := ICPartner."Inbox Type"::Database;
        ICPartner2."Inbox Details" := CopyStr(CompanyName(), 1, 250);
        ICPartner2."Customer No." := CustomerNo;
        ICPartner2."Vendor No." := VendorNo;
        ICPartner2.Modify();
    end;

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    begin
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("IC Partner Code", ICPartnerCode);
#pragma warning disable AL0603
        if DocumentType < 7 then
#pragma warning restore AL0603 // Document Type > 7 sind in Document Type FN abgebildet
            ICInboxTransaction.SetRange("Document Type", DocumentType)
        else
            ICInboxTransaction.SetRange("Document Type", DocumentType);
        ICInboxTransaction.SetRange("Document No.", DocumentNo);
        exit(ICInboxTransaction.FindFirst());
    end;

    local procedure FindHandledInboxTransaction(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    begin
        // Intercompany Inbox
        // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
        HandledICInboxTrans.SetRange("IC Partner Code", ICPartnerCode);
        HandledICInboxTrans.SetRange("Document Type", DocumentType);
        HandledICInboxTrans.SetRange("Document No.", DocumentNo);
        exit(HandledICInboxTrans.FindFirst());
    end;

    local procedure ShipWarehouseShipmentDocument(DocumentNo: Code[20]; LineNo: Integer; CreateInvoice: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // Warenausgang buchen
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo);
        WarehouseShipmentLine.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        // Set Quantity To Ship
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine); // FN Buchungsfunktion
    end;

    local procedure GetSalesShipmentNo(SalesHeader: Record "Sales Header"): Code[20]
    var
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        // Verkaufslieferungsnr. für VK-Auftrag
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        if SalesShipmentHeader.FindFirst() then
            exit(SalesShipmentHeader."No.");

        exit('');
    end;

    local procedure GetSalesInvoiceNo(SalesHeader: Record "Sales Header"): Code[20]
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
    begin
        // Verkaufsrechnungsnr. für VK-Auftrag
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Order No.", SalesHeader."No.");
        if SalesInvoiceLine.FindFirst() then
            exit(SalesInvoiceLine."Document No.");

        exit('');
    end;

    local procedure GetNoOfICInboxTransactions(): Integer
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        ICInboxTransaction.Reset();
        exit(ICInboxTransaction.Count());
    end;

    local procedure GetNoOfICOutboxTransactions(): Integer
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
    begin
        ICOutboxTransaction.Reset();
        exit(ICOutboxTransaction.Count());
    end;

    local procedure SetReOrderType(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Purch. Reorder Order Type" <> '' then
            PurchaseHeader."BET FN Order Type Variable" := BETFNFashionSetup."Purch. Reorder Order Type";
        PurchaseHeader.Modify();
    end;

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode = '' then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            DefaultSimpleLocationCode := Location.Code;
        end;

        exit(DefaultSimpleLocationCode);
    end;

    #endregion helpers

    local procedure Initialize()
    var
        BETFNOrderType: Record "BET FN Order Type";
        BETFNSalesOrderType: Record "BET FN Order Type";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        PurchaseFactory: Codeunit "PurchaseFactory";
        SalesFactory: Codeunit "SalesFactory";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        //ClearGlobalVariables;
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // use v16 price calculation
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Post Whse. Receipts" := true;
        BETFNIntercompanySetup."Post Purchase Invoice" := true;
        BETFNIntercompanySetup."Post Purchase Credit Memo" := true;
        BETFNIntercompanySetup.Modify();

        PurchaseFactory.CreateOrderType(BETFNOrderType, false, false);
        PurchaseFactory.SetOrderTypesOnFashionSetup(BETFNOrderType.Code, BETFNOrderType.Code);

        SalesFactory.CreateOrderType(BETFNSalesOrderType, false, false);
        SalesFactory.SetOrderTypesOnFashionSetup(BETFNSalesOrderType.Code, BETFNSalesOrderType.Code);

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();

        IsInitialized := true;
        Commit();
    end;
}
