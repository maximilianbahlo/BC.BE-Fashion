// [FEATURE] [Sales] [Invoice] [Credit Memo] [Purchase] [intercompany]
codeunit 92009 "BET FN Intercompany"
{
    Subtype = Test;
    TestPermissions = Disabled;

    trigger OnRun()
    begin
    end;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        LibrarySales: Codeunit "Library - Sales";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryInventory: Codeunit "Library - Inventory";
        BETFNLibraryIntercompany: Codeunit "BET FN Library - Intercompany";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        Assert: Codeunit Assert;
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
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Check if IC Inbox is created in IC Target Company.

        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] FN Test Setup.
        Initialize();

        // [GIVEN] Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // [WHEN] Create Sales Order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction

        // [THEN] IC Inbox Transaction must exist
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No.") then
            Error('IC Inbox not found');

        // [THEN] IC Status must be "Pending"
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CreateSalesOrderAndProcessInbox()
    var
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
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Process IC Inbox in target company. Check if Purchase Order has been created.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // [GIVEN] Create Sales Order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);

        // [WHEN] Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.");
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Find Handled IC Inbox
        if not FindHandledInboxTransaction(HandledICInboxTrans, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('Handled IC Inbox nicht gefunden');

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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure UpdateSalesOrder()
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        Location: Record Location;
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        LastLineNo: Integer;
    begin
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Creation and release of a Sales Order. Process IC Inbox in target company. Check if Purchase Order has been created.
        // [SCENARIO] Modify Sales Order -> Check if Purchase Order has been modified.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Sales Order and release
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        // [GIVEN] Process IC Inbox
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] Reset Sales Order and update Sales Order Lines with new Quantities and Prices
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        LibrarySales.ReopenSalesDocument(SalesHeader);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet() then
            repeat
                // Double quantities and halve prices
                SalesLine.Validate(Quantity, SalesLine.Quantity * 2);
                SalesLine.Validate("Unit Price", Round(SalesLine."Unit Price" / 2));
                SalesLine.Modify();
            until SalesLine.Next() = 0;

        // [GIVEN] Delete last Sales Order Line -> Purchase Order Line must be deleted.
        LastLineNo := SalesLine."Line No.";
        SalesLine.Delete(true);

        // [WHEN] Re-release sales order and process IC Inbox transaction
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('IC Inbox not found');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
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
        // beterna SKe 26.06.2019
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Post Sales Order (Ship/Invoice). Check if Purchase Receipt and Purchase Invoice have been posted.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Sales Order and IC Inbox Transaction.
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('IC Inbox Auftragsfreigabe nicht gefunden');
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
        //if copystr(GETLASTERRORTEXT, 1, 20) <> copystr(Text001Msg, 1, 20) then
        //    Error('IC wird für direkte Verkaufsauftragsbuchung', copystr(GETLASTERRORTEXT, 1, 20), copystr(Text001, 1, 20));

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CreateSOandShipWithWhseShipment()
    var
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
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [intercompany]
        // [SCENARIO] Create Sales Order with Warehouse Shipment. Post Warehouse Shipment. Check, if Warehouse Receipt is created.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Sales Order and process IC Inbox Transaction.
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('IC Inbox not found (Sales Order)');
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
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)) then
            Error('IC Inbox not found (Warehouse Shipment)');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    [HandlerFunctions('HandleReportSalesInvoice')]
    procedure CreateSOandShipAndInvoiceWithWsheShipment()
    var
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
        // beterna SKe 24.06.2019
        // [FEATURE] [Sales] [intercompany] [Invoice]
        // [SCENARIO] Create Sales Order with Warehouse Shipment. Post Warehouse Shipment. Create Sales Invoice and post it. Check, if Posted Purchase Invoice is correct.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Sales Order and process IC Inbox Transaction
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::Order, SalesHeader."No.") then
            Error('IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        NoOfICInboxTransactions := GetNoOfICInboxTransactions();
        NoOfICOutboxTransactions := GetNoOfICOutboxTransactions();

        // [GIVEN] Create Warehouse Shipment with Sales Invoice and post both documents
        BETFNLibrarySales.CreateTypeOfSendDocument_FN(BETFNTypeofSendDocument, 0, true, false, false, false);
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
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)) then
            Error('IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] 2. Find IC Inbox Transaction for Purchase Invoice and process it
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Invoice", GetSalesInvoiceNo(SalesHeader)) then
            Error('IC Inbox not found');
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
        if NoOfICInboxTransactions <> GetNoOfICInboxTransactions() then
            Error('Zusätzliche IC Inbox Transaktion');
        if NoOfICOutboxTransactions <> GetNoOfICOutboxTransactions() then
            Error('Zusätzliche IC Outbox Transaktion');

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CreateSalesOrderAndDeleteIt()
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
        // beterna SKe 17.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe eines Verkaufsauftrags, anschließend löschen. Prüfen, ob EK-Bestellung gelöscht wurde

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Create Sales Order and process IC Inbox Transaction
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // Update own IC Partner Code in Company Information
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create Sales Order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, ICPartner."Customer No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader); // creates IC Outbox Transaction and copies it to target company as IC Inbox Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesHeader.TestField("IC Status", SalesHeader."IC Status"::Pending);

        // Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No.") then
            Error('IC Inbox not found');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("BET FN Intercompany Dest Subt", SalesHeader."Document Type");
        PurchaseHeader.SetRange("BET FN Intercompany Dest No", SalesHeader."No.");
        PurchaseHeader.FindFirst();

        // [WHEN] Verkaufsauftrag öffnen und löschen, IC Inbox Transaktion verarbeiten
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        LibrarySales.ReopenSalesDocument(SalesHeader);
        SalesHeader.Delete(true);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", SalesHeader."No.") then
            Error('IC Inbox not found');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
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
        // beterna SKe 28.06.2019
        // [FEATURE] [Purchase] [intercompany]
        // [SCENARIO] Einkaufsbestellung anlegen und freigeben

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Einkaufsbestellung anlegen und IC Inboxtransaktion verarbeiten
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // [GIVEN] Einkaufsbestellung anlegen
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);

        // [WHEN] Einkaufsbestellung freigeben
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [THEN] IC Inbox Transaktion finden
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');

        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField("IC Status", PurchaseHeader."IC Status"::Pending);

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CreatePurchaseOrderAndProcessInbox()
    var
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
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Einkaufsbestellung anlegen und freigeben
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // [WHEN] Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Verkaufsauftrag muss angelegt sein
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", PurchaseHeader."Document Type");
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();

        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseHeader.TestField("BET FN Intercompany Dest Co", COMPANYNAME);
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

            PurchaseLine.TestField("BET FN Intercompany Dest Co", COMPANYNAME);
            PurchaseLine.TestField("BET FN Intercompany Dest Subt", SalesLine."Document Type");
            PurchaseLine.TestField("BET FN Intercompany Dest No", SalesLine."Document No.");
            PurchaseLine.TestField("BET FN Intercompany Dest Ln No", SalesLine."Line No.");

        until PurchaseLine.Next() = 0;

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure UpdatePurchaseOrder()
    var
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
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Ändern der Einkaufsbestellung -> Prüfen, ob VK-Auftrage aktualisiert wurde

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [GIVEN] EK-Bestellung zurücksetzen und Bestellzeilen mit neuen Mengen und Preisen aktualisieren
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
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
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox not found');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    [Test]
    procedure CreatePOandShipWithWhseShipment()
    var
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
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');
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
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", SalesShipmentHeader."No.") then
            Error('IC Inbox Wareneingang nicht gefunden');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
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
        // beterna SKe 01.07.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] EK-Bestellung mit WE anlegen und WE buchen. Prüfen, ob Warenausgang erstellt wird

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] Einkaufsbestellung anlegen und freigeben, Process IC Inbox
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        BETFNLibrarySales.CreateTypeOfSendDocument_FN(BETFNTypeofSendDocument, 0, true, false, false, false);
        Customer.Get(ICPartner2."Customer No.");
        Customer."BET FN Type Of Send Invoice" := BETFNTypeofSendDocument.Code;
        Customer.Modify();

        // [GIVEN] EK-Bestellung anlegen und freigeben
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');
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
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentNo(SalesHeader)) then
            Error('IC Inbox Wareneingang nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] IC Eingangstransaktion für EK-Rechnung finden und verarbeiten
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner2.Code, Enum::"IC Transaction Document Type"::"Invoice", GetSalesInvoiceNo(SalesHeader)) then
            Error('IC Inbox für EK-Rechnung nicht gefunden');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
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
        // beterna SKe 28.06.2019
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsbestellung, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Auftrag erstellt wurde.
        // [SCENARIO] Löschen der EK-Bestellung. Prüfen, ob Verkaufsauftrag auch gelöscht wurde.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] EK-Bestellung anlegen und freigeben
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Bestellung anlegen und freigeben
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        SetReOrderType(PurchaseHeader);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox EK-Bestellung nicht gefunden');
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // Verkaufsauftrag finden
        SalesHeader.Reset();
        SalesHeader.SetRange("BET FN Intercompany Src Subt", PurchaseHeader."Document Type");
        SalesHeader.SetRange("BET FN Intercompany Source No", PurchaseHeader."No.");
        SalesHeader.FindFirst();

        // [GIVEN] EK-Bestellung öffnen und löschen
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);
        PurchaseHeader.Delete(true);

        // [WHEN] Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, Enum::"IC Transaction Document Type"::"Order", PurchaseHeader."No.") then
            Error('IC Inbox not found');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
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
        // beterna SKe 31.08.2020
        // [FEATURE] [Sales] [Purchase] [intercompany]
        // [SCENARIO] Anlage & Freigabe einer Einkaufsreklamation, Verarbeitung IC Inbox im Zielmandanten, Prüfen ob VK-Reklamation erstellt wurde.

        // [GIVEN] FN Test Setup.
        Initialize();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // [GIVEN] EK-Reklamation anlegen und freigeben.
        // Update own IC Partner Code in Company Information
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2, Location.Code); // 1 Own Code, 2 Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // EK-Reklamation anlegen und freigeben
        BETFNLibraryPurchase.CreatePurchaseReturnOrder_FN(PurchaseHeader, Location.Code, ICPartner."Vendor No.");
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        // IC Inbox wird im Gegensatz zum Verkaufsauftrag erst mit Buchung und nicht mit Freigabe erstellt.
        PostedDocumentNo := LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartner.Code, ICInboxTransaction."Document Type"::"BET FN Posted Return Shpt/Rcpt", PostedDocumentNo) then
            Error('IC Inbox aus EK-Reklamation nicht gefunden');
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

        // teardown
        LibraryPriceCalculation.DisableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"Business Central (Version 16.0)");
    end;

    #region handlers

    [ReportHandler]
    procedure HandleReportSalesInvoice(var BETFNSalesInvoiceFashion: Report "BET FN Sales Invoice Fashion")
    begin
        // beterna SKe 24.06.2019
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
        // beterna SKe 17.06.2019
        // 2 IC Partner erstellen & konfigurieren
        OwnICPartner := BETFNLibraryIntercompany.CreateICPartner();
        ExtICPartner := BETFNLibraryIntercompany.CreateICPartner();
        ICPartner.Get(OwnICPartner);
        ICPartner2.Get(ExtICPartner);
        CustomerNo := BETFNLibraryIntercompany.CreateCustomer(0, OwnICPartner, LocationCode);
        VendorNo := BETFNLibraryIntercompany.CreateVendor(0, ExtICPartner, LocationCode);

        ICPartner."Inbox Type" := ICPartner."Inbox Type"::Database;
        ICPartner."Inbox Details" := CopyStr(COMPANYNAME, 1, 250);
        ICPartner."Customer No." := CustomerNo;
        ICPartner."Vendor No." := VendorNo;
        ICPartner.Modify();

        ICPartner2."Inbox Type" := ICPartner."Inbox Type"::Database;
        ICPartner2."Inbox Details" := CopyStr(COMPANYNAME, 1, 250);
        ICPartner2."Customer No." := CustomerNo;
        ICPartner2."Vendor No." := VendorNo;
        ICPartner2.Modify();
    end;

    // local procedure FindICOutboxTransaction(var ICOutboxTransaction: Record "IC Outbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    // begin
    //     // beterna SKe 18.06.2019
    //     // Intercompany Outbox
    //     // DocumentType:  ,Payment,Invoice,Credit Memo,Refund,Order,Return Order,Posted Shipment/Receipt,Posted Return Shipment/Receipt
    //     ICOutboxTransaction.SetRange("IC Partner Code", ICPartnerCode);
    //     ICOutboxTransaction.SetRange("Document Type", DocumentType);
    //     ICOutboxTransaction.SetRange("Document No.", DocumentNo);
    //     exit(ICOutboxTransaction.FindFirst());
    // end;

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    begin
        // beterna SKe 18.06.2019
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
        // beterna SKe 18.06.2019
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
        // beterna SKe 20.06.2019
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
        // beterna SKe 24.06.2019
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
        // beterna SKe 24.06.2019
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
        // beterna SKe 27.06.2019
        ICInboxTransaction.Reset();
        exit(ICInboxTransaction.Count());
    end;

    local procedure GetNoOfICOutboxTransactions(): Integer
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
    begin
        // beterna SKe 27.06.2019
        ICOutboxTransaction.Reset();
        exit(ICOutboxTransaction.Count());
    end;

    local procedure SetReOrderType(var PurchaseHeader: Record "Purchase Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        PurchaseHeader."BET FN Order Type Variable" := BETFNFashionSetup."Purch. Reorder Order Type";
        PurchaseHeader.Modify();
    end;

    #endregion helpers

    local procedure Initialize()
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        // beterna SKe 17.06.2019
        //ClearGlobalVariables;
        if IsInitialized then
            exit;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Post Whse. Receipts" := true;
        BETFNIntercompanySetup."Post Purchase Invoice" := true;
        BETFNIntercompanySetup."Post Purchase Credit Memo" := true;
        BETFNIntercompanySetup.Modify();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();

        IsInitialized := true;
        Commit();
    end;
}

