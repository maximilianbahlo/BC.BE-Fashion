codeunit 92003 "FN Sales Documents"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [Invoice] [Return] [Credit Memo] [Archive] [Transfer Customer] [EDI] [FN WHS] [Commission] [Substitute] [AdvText]
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryMarketing: Codeunit "Library - Marketing";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryRandom: Codeunit "Library - Random";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryResource: Codeunit "Library - Resource";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryRandom_GC: Codeunit "Library - Random";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        isInitialized: Boolean;
        DocumentNo2: Code[20];
        PostingDate2: Date;
        DocType: Option Quote,"Blanket Order","Order",Invoice,"Return Order","Credit Memo","Posted Shipment","Posted Invoice","Posted Return Receipt","Posted Credit Memo";
        VATAmountErr: Label 'VAT Amount must be %1 in %2.', Comment = '%1 = value, %2 = field';
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        AmountErr: Label '%1 must be %2 in %3.', Comment = '%1 = field, %2 = value, %3  = table';
        CurrencyErr: Label '%1 must be equal in %2.', Comment = '%1 = field, %2 = table';
        IncorrectDimSetIDErr: Label 'Incorrect Dimension Set ID in %1.';
        ValueErr: Label 'Discount Amount must be equal to %1.', Comment = '%1 = value';
        PostingErr: Label '%1 must have a value in %2: %3=%4, %5=%6. It cannot be zero or empty.', Comment = '%1 must have a value in %2: %3=%4, %5=%6. It cannot be zero or empty.';
        StatusErr: Label 'Status must be equal to ''Open''  in %1: Document Type=%2, No.=%3. Current value is ''Released''.', Comment = '%1 = table,%2 = document type,%3 = document no.';
        WrongDimValueErr: Label 'Wrong dimension value in Sales Header %1.', Comment = '%1 = value';
        WrongValueSalesHeaderInvoiceErr: Label 'The value of field Invoice in copied Sales Order must be ''No''.';
        WrongValueSalesHeaderShipErr: Label 'The value of field Ship in copied Sales Order must be ''No''.';
        ShippedNotInvoicedErr: Label 'Wrong sales orders shipped not invoiced count';
        WrongInvDiscAmountErr: Label 'Wrong Invoice Discount Amount in Sales Line.';
        QtyToShipBaseErr: Label 'Qty. to Ship (Base) must be equal to Qty. to Shipe in Sales Line';
        ReturnQtyToReceiveBaseErr: Label 'Return Qty. to Receive (Base) must be equal to Return Qty. to Receive in Sales Line';
        QuantitytyToShipBaseErr: Label 'Qty. to Ship (Base) must be equal to Quantity in Sales Line';
        ReturnQuantityToReceiveBaseErr: Label 'Return Qty. to Receive (Base) must be equal to Quantity in Sales Line';
        YouMustDeleteExistingLinesErr: Label 'You must delete the existing sales lines before you can change %1.', Comment = '%1 - Field Caption';
        PostedDocsToPrintCreatedMsg: Label 'One or more related posted documents have been generated during deletion to fill gaps in the posting number series. You can view or print the documents from the respective document archive.';
        AmountToAssignErr: Label 'Wrong Amount to Assign on reassigned lines';
        ContactShouldNotBeEditableErr: Label 'Contact should not be editable when customer is not selected.';
        ContactShouldBeEditableErr: Label 'Contact should be editable when customer is selected.';
        BillToAddressFieldsNotEditableErr: Label 'Bill-to address fields should not be editable.';
        BillToAddressFieldsEditableErr: Label 'Bill-to address fields should be editable.';
        SalesLineGetLineAmountToHandleErr: Label 'Incorrect amount returned by SalesLine.GetLineAmountToHandle().';
        QuoteNoMustBeVisibleErr: Label 'Quote No. must be visible.';
        QuoteNoMustNotBeVisibleErr: Label 'Quote No. must not be visible.';

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [GIVEN] Create Location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [WHEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [THEN] Verify Sales Order created.
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.TESTFIELD("Size Run");
        SalesLine_LT.TESTFIELD(Size);
        SalesLine_LT.TESTFIELD(Colour);
        SalesLine_LT.TESTFIELD(Division);
        SalesLine_LT.TESTFIELD("Main Waregroup");
        SalesLine_LT.TESTFIELD("Item Category Code");
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderDeletion()
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesReceivablesSetup_LT: Record "Sales & Receivables Setup";
    begin
        // beterna SKe 02.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Fashion sales order with fashion items and delete the sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Ativate "Archive Orders in Sales & Receivables Setup.
        SalesReceivablesSetup_LT.GET;
        SalesReceivablesSetup_LT."Archive Orders" := TRUE;
        SalesReceivablesSetup_LT.MODIFY;

        // [GIVEN] Create Location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);

        // [GIVEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Delete Sales Order.
        SalesHeader_LT.DELETE(TRUE);

        // [THEN] Verify that archived sales order is "Deleted manually".
        SalesHeaderArchive_LT.RESET;
        SalesHeaderArchive_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesHeaderArchive_LT.SETRANGE("No.", SalesHeader_LT."No.");
        SalesHeaderArchive_LT.SETRANGE("Doc. No. Occurrence", SalesHeader_LT."Doc. No. Occurrence");
        SalesHeaderArchive_LT.SETRANGE("Version No.", 1);
        SalesHeaderArchive_LT.FINDFIRST;
        SalesHeaderArchive_LT.TESTFIELD("Deleted manually", TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderCreationAndRelease()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create and release sales order.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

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
    [Scope('Internal')]
    procedure SalesOrderAsShip_FN()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
        SalesLineCount_L: Integer;
        PostedSaleShipmentNo_L: Code[20];
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.COUNT;

        // [WHEN] Ship sales order (post).
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [THEN] No. of Sales shipment lines must be equal with No. of sales lines.
        SalesShipmentHeader_LT.GET(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderAsInvoice_FN()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PostedSaleInvoiceNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Ship & invoice sales order

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [THEN] Verify posted GL Entries, VAT Entries, Value Entries and Customer Ledger Entries.
        SalesInvoiceHeader_LT.GET(PostedSaleInvoiceNo_L);
        SalesInvoiceHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT.Amount);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderForWarehouseLocation_FN()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Post a sales order with warehouse location (using warehouse shipment) and check posted sales shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment

        // [GIVEN] Create sales order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Release sales order, create & post warehouse shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // Post warehouse document as ship.
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Verify posted quantity in shipment document. Compare posted whse shipment line and sales line.
        SalesShipmentLine_LT.SETRANGE("Document No.", PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.FINDFIRST;
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLine_LT.FINDSET;
        REPEAT
            PostedWhseShipmentLine_LT.RESET;
            PostedWhseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SETRANGE("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FINDFIRST;
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                SalesShipmentLine_LT.TABLECAPTION));
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderForWarehouseLocationAndPostSalesInvoice()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        SalesLine2_LT: Record "Sales Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        PostedSaleShipmentNo_L: Code[20];
        PostedSaleInvoiceNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Test if post a sales order with warehouse location and generate posted sales shipment entry.

        // [GIVEN] Setup FN demonstration data.
        Initialize;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Create sales order and post warehouse shipment with sales invoice creation.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // Set quantity to ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        // Post warehouse document as ship.
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, TRUE);

        // [THEN] Verify "Quantity Posted" in shipment document.
        SalesShipmentLine_LT.SETRANGE("Document No.", PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.FINDFIRST;
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLine_LT.FINDSET;
        REPEAT
            // [THEN] Compare posted whse shipment line and sales line.
            PostedWhseShipmentLine_LT.RESET;
            PostedWhseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
            PostedWhseShipmentLine_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
            PostedWhseShipmentLine_LT.SETRANGE("Source Line No.", SalesLine_LT."Line No.");
            PostedWhseShipmentLine_LT.FINDFIRST;
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                SalesShipmentLine_LT.TABLECAPTION));
            // [THEN] Check sales invoice line exists.
            SalesLine2_LT.RESET;
            SalesLine2_LT.SETRANGE("Posted Whs. Shipm. No.", PostedWhseShipmentLine_LT."No."); // ToDo wird nicht gefŽ‰llt in FN
            SalesLine2_LT.SETRANGE("Posted Whs. Shipm. Line No.", PostedWhseShipmentLine_LT."Line No.");
            SalesLine2_LT.FINDFIRST;
            // [THEN] Compare "qty. in invoice" and shipped qty.
            Assert_GC.AreEqual(SalesLine2_LT.Quantity, PostedWhseShipmentLine_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine2_LT.TABLECAPTION,
                PostedWhseShipmentLine_LT.TABLECAPTION));
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Post sales invoice
        SalesHeader_LT.GET(SalesLine2_LT."Document Type", SalesLine2_LT."Document No.");
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [THEN] Verify: GL Entry, VAT Entry, Value Entry and Customer Ledger Entry.
        SalesInvoiceHeader_LT.GET(PostedSaleInvoiceNo_L);
        SalesInvoiceHeader_LT.CALCFIELDS(Amount, "Amount Including VAT");
        VerifyGLEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyCustomerLedgerEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyVATEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT."Amount Including VAT");
        VerifyValueEntry(PostedSaleInvoiceNo_L, SalesInvoiceHeader_LT.Amount);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesReturnOrderCreation()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create FN sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [WHEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [THEN] Verify that sales return order was created.
        SalesHeader_LT.GET(SalesHeader_LT."Document Type", SalesHeader_LT."No.");
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesReturnOrderCreationAndRelease()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create and release FN sales return order.

        // [GIVEN] Setup FN demonstration data..
        Initialize;

        // [GIVEN] Create Sales Return Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Release Sales Return Order.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [THEN] Sales Return Order Status must be released.
        SalesHeader_LT.TESTFIELD(Status, SalesHeader_LT.Status::Released);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesReturnOrderRecieveandInvoice()
    var
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Post FN sales return order (ship & invoice).

        // [GIVEN] Setup FN demonstration data.
        Initialize;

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
    [Scope('Internal')]
    procedure SalesOrderCreationForTransferCustomer()
    var
        SalesHeader_LT: Record "Sales Header";
        Customer_LT: Record Customer;
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer.

        // [GIVEN] Setup FN demonstration data..
        Initialize;

        // [WHEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, FALSE);

        // [THEN] Sales Order and Customer must have Transfer Customer setup & data.
        Customer_LT.GET(SalesHeader_LT."Sell-to Customer No.");
        Customer_LT.TESTFIELD("Transfer Customer");
        Customer_LT.TESTFIELD("Transfer Cust. Location Code");
        SalesHeader_LT.TESTFIELD("Location Code");
        SalesHeader_LT.TESTFIELD("Transfer Customer");
        SalesHeader_LT.TESTFIELD("Transfer Cust. Location Code", Customer_LT."Transfer Cust. Location Code");
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderAsShipForTransferCustomer()
    var
        TransferCustomerPost_LC: Codeunit "TransferCustomer-Post";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ItemJournalLine_LT: Record "Item Journal Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create and post sales order for transfer customer.

        // [GIVEN] Setup FN demonstration data..
        Initialize;

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, FALSE);

        // [GIVEN] Create positive adjustment to have enough inventory for posting a transfer.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            CreateAndPostItemJrnlWithLocationAndCost(
              ItemJournalLine_LT."Entry Type"::"Positive Adjmt.", SalesLine_LT."No.", SalesLine_LT."Variant Code", SalesLine_LT.Quantity,
              LibraryRandom.RandIntInRange(10, 20), SalesLine_LT."Location Code");
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Post sales order.
        TransferCustomerPost_LC.RUN(SalesHeader_LT);

        // [THEN] Sales shipment and transfer between locations was posted.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT.Quantity);
            SalesLine_LT.TESTFIELD("Quantity Shipped", SalesLine_LT.Quantity);
            // Sales shipment
            SalesShipmentLine_LT.RESET;
            SalesShipmentLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
            SalesShipmentLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
            SalesShipmentLine_LT.FINDLAST;
            SalesShipmentLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Shipped");
            SalesShipmentLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT."Quantity Invoiced");
            // Transfer-from
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE("Location Code", SalesHeader_LT."Location Code");
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.CALCSUMS(Quantity);
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", ABS(ItemLedgerEntry_LT.Quantity), STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                ItemLedgerEntry_LT.TABLECAPTION));
            // Transfer-to
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE("Location Code", SalesHeader_LT."Transfer Cust. Location Code");
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.CALCSUMS(Quantity);
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", ItemLedgerEntry_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                ItemLedgerEntry_LT.TABLECAPTION));
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderAsTransfWithInvoiceCrMemoForTransferCustomer()
    var
        TransferCustomerPost_LC: Codeunit "TransferCustomer-Post";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ItemJournalLine_LT: Record "Item Journal Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PurchInvHeader_LT: Record "Purch. Inv. Header";
        PurchInvLine_LT: Record "Purch. Inv. Line";
    begin
        // beterna SKe 03.06.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer. Post Sales shipment and transfer via sales/purchase invoice instead of item transfer (innercompany transfer).

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, TRUE);

        Location_LT.GET(SalesHeader_LT."Transfer Cust. Location Code");
        Location_LT.VALIDATE("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo);
        Location_LT.VALIDATE("Sell-to Customer No.", SalesHeader_LT."Sell-to Customer No.");
        Location_LT."Transfer with Invoice/Cr. Memo" := TRUE;
        Location_LT.MODIFY;

        // [GIVEN] Post pos. adjustment with unit cost
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            CreateAndPostItemJrnlWithLocationAndCost(
              ItemJournalLine_LT."Entry Type"::"Positive Adjmt.", SalesLine_LT."No.", SalesLine_LT."Variant Code", SalesLine_LT.Quantity,
              LibraryRandom.RandIntInRange(10, 20), SalesLine_LT."Location Code");
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Post sales order for transfer customer.
        TransferCustomerPost_LC.RUN(SalesHeader_LT);

        Location_LT.TESTFIELD(Code, SalesHeader_LT."Transfer Cust. Location Code");

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT.Quantity);
            SalesLine_LT.TESTFIELD("Quantity Shipped", SalesLine_LT.Quantity);
            // [THEN] Sales shipment line must be posted.
            SalesShipmentLine_LT.RESET;
            SalesShipmentLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
            SalesShipmentLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
            SalesShipmentLine_LT.FINDLAST;
            SalesShipmentLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Shipped");
            SalesShipmentLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT."Quantity Invoiced");

            // [THEN] Sales invoice must be posted.
            SalesInvoiceHeader_LT.RESET;
            SalesInvoiceHeader_LT.SETRANGE("Source Type", DATABASE::"Sales Header");
            SalesInvoiceHeader_LT.SETRANGE("Source Subtype", SalesHeader_LT."Document Type");
            SalesInvoiceHeader_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
            SalesInvoiceHeader_LT.FINDFIRST;
            SalesInvoiceHeader_LT.TESTFIELD("Location Code", SalesHeader_LT."Location Code"); // Sales: location of sales order
            SalesInvoiceHeader_LT.TESTFIELD("Sell-to Customer No.", Location_LT."Sell-to Customer No.");

            SalesInvoiceLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
            SalesInvoiceLine_LT.SETRANGE("Source Subtype", SalesLine_LT."Document Type");
            SalesInvoiceLine_LT.SETRANGE("Source No.", SalesLine_LT."Document No.");
            SalesInvoiceLine_LT.SETRANGE("Source Line No.", SalesLine_LT."Line No.");
            SalesInvoiceLine_LT.FINDFIRST;
            SalesInvoiceLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
            SalesInvoiceLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
            SalesInvoiceLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Shipped");
            SalesInvoiceLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Invoiced");

            // [THEN] Purchase invoice must be posted.
            PurchInvHeader_LT.RESET;
            PurchInvHeader_LT.SETRANGE("Source Type", DATABASE::"Sales Header");
            PurchInvHeader_LT.SETRANGE("Source Subtype", SalesHeader_LT."Document Type");
            PurchInvHeader_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
            PurchInvHeader_LT.FINDFIRST;
            PurchInvHeader_LT.TESTFIELD("Location Code", Location_LT.Code); // Purchase: transfer location
            PurchInvHeader_LT.TESTFIELD("Buy-from Vendor No.", Location_LT."Buy-from Vendor No.");

            PurchInvLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
            PurchInvLine_LT.SETRANGE("Source Subtype", SalesLine_LT."Document Type");
            PurchInvLine_LT.SETRANGE("Source No.", SalesLine_LT."Document No.");
            PurchInvLine_LT.SETRANGE("Source Line No.", SalesLine_LT."Line No.");
            PurchInvLine_LT.FINDFIRST;
            PurchInvLine_LT.TESTFIELD("No.", SalesLine_LT."No.");
            PurchInvLine_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");
            PurchInvLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Shipped");
            PurchInvLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Invoiced");

        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderWithWhseShipmentForTransferCustomer()
    var
        TransferCustomerPost_LC: Codeunit "TransferCustomer-Post";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ItemJournalLine_LT: Record "Item Journal Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        // beterna SKe 03.09.2019
        // [FEATURE] [Sales] [Transfer Customer]
        // [SCENARIO] Create sales order for transfer customer with whse. shipment. Post whse. shipment.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales order
        LibrarySalesFN_GC.CreateSalesOrderTransferCustomer_FN(SalesHeader_LT, FALSE);

        // [GIVEN] Post positive adj. to have enough inventory.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            CreateAndPostItemJrnlWithLocationAndCost(
              ItemJournalLine_LT."Entry Type"::"Positive Adjmt.", SalesLine_LT."No.", SalesLine_LT."Variant Code", SalesLine_LT.Quantity,
              LibraryRandom.RandIntInRange(10, 20), SalesLine_LT."Location Code");
        UNTIL SalesLine_LT.NEXT = 0;

        // [GIVEN] Create warehouse shipment
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Post warehouse shipment
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Sales shipment has been posted.
        // [THEN] Transfer item ledgers entries have been posted.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT.Quantity);
            SalesLine_LT.TESTFIELD("Quantity Shipped", SalesLine_LT.Quantity);
            // sales shipment
            SalesShipmentLine_LT.RESET;
            SalesShipmentLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
            SalesShipmentLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
            SalesShipmentLine_LT.FINDLAST;
            SalesShipmentLine_LT.TESTFIELD(Quantity, SalesLine_LT."Quantity Shipped");
            SalesShipmentLine_LT.TESTFIELD("Quantity Invoiced", SalesLine_LT."Quantity Invoiced");
            // transfer-from
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE("Location Code", SalesHeader_LT."Location Code");
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.CALCSUMS(Quantity);
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", ABS(ItemLedgerEntry_LT.Quantity), STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                ItemLedgerEntry_LT.TABLECAPTION));
            // transfer-to
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE("Location Code", SalesHeader_LT."Transfer Cust. Location Code");
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Transfer);
            ItemLedgerEntry_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
            ItemLedgerEntry_LT.CALCSUMS(Quantity);
            Assert_GC.AreEqual(SalesLine_LT."Quantity Shipped", ItemLedgerEntry_LT.Quantity, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
                ItemLedgerEntry_LT.TABLECAPTION));
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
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
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize;
        EnableFNWhseEntryPosting;

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.COUNT;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.COUNT;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.COUNT;

        // [WHEN] Verkaufsauftrag liefern
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [THEN] Anzahl Verkaufsauftragszeilen muss gleich der Verkaufslieferzeilen sein
        SalesShipmentHeader_LT.GET(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));

        SalesShipmentLine_LT.RESET;
        SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
        SalesShipmentLine_LT.FINDSET;
        REPEAT
            // [THEN] Artikelposten für Verkaufslieferung muss existieren
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Document Line No.", SalesShipmentLine_LT."Line No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry_LT.FINDFIRST;

            // [THEN] Lagerplatzposten für Verkaufslieferung muss existieren
            WarehouseEntry_LT.RESET;
            WarehouseEntry_LT.SETRANGE("Reference No.", SalesShipmentLine_LT."Document No.");
            WarehouseEntry_LT.SETRANGE("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
            WarehouseEntry_LT.SETRANGE("Source No.", SalesShipmentLine_LT."Order No.");
            WarehouseEntry_LT.SETRANGE("Source Line No.", SalesShipmentLine_LT."Order Line No.");
            WarehouseEntry_LT.SETRANGE("Bin Code", SalesShipmentLine_LT."Bin Code");
            WarehouseEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            WarehouseEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            WarehouseEntry_LT.FINDFIRST;
        UNTIL SalesShipmentLine_LT.NEXT = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.RESET;
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.RESET;
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        Location_LT: Record Location;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
        SalesLineCount_L: Integer;
        PostedSaleShipmentNo_L: Code[20];
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Verkaufsauftrag per Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize;
        EnableFNWhseEntryPosting;

        // [GIVEN] Lagerort mit Lagerplätzen anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory

        // [GIVEN] Verkaufsauftrag anlegen
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.COUNT;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.COUNT;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.COUNT;

        // [WHEN] Post Sales Order with Warehouse Shipment.
        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // Post Warehouse Document as Ship.
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Verify Sales Shipment Line Count with Sales Line Count.
        SalesShipmentHeader_LT.GET(PostedSaleShipmentNo_L);
        SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
        Assert_GC.AreEqual(SalesLineCount_L, SalesShipmentLine_LT.COUNT, STRSUBSTNO(FieldErr, SalesLine_LT.TABLECAPTION,
            SalesShipmentLine_LT.TABLECAPTION));

        SalesShipmentLine_LT.RESET;
        SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
        SalesShipmentLine_LT.FINDSET;
        REPEAT
            // [THEN] Check Item Ledger Entries
            ItemLedgerEntry_LT.RESET;
            ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
            ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
            ItemLedgerEntry_LT.SETRANGE("Document Line No.", SalesShipmentLine_LT."Line No.");
            ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            ItemLedgerEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            ItemLedgerEntry_LT.FINDFIRST;

            // [THEN] Check Warehouse Entries
            WarehouseEntry_LT.RESET;
            WarehouseEntry_LT.SETRANGE("Reference No.", SalesShipmentLine_LT."Document No.");
            WarehouseEntry_LT.SETRANGE("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
            WarehouseEntry_LT.SETRANGE("Source No.", SalesShipmentLine_LT."Order No.");
            WarehouseEntry_LT.SETRANGE("Source Line No.", SalesShipmentLine_LT."Order Line No.");
            WarehouseEntry_LT.SETRANGE("Bin Code", SalesShipmentLine_LT."Bin Code");
            WarehouseEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
            WarehouseEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
            WarehouseEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
            WarehouseEntry_LT.FINDFIRST;
        UNTIL SalesShipmentLine_LT.NEXT = 0;

        // [THEN] Die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es dürfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.RESET;
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.RESET;
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting;
    end;

    [Test]
    [Scope('Internal')]
    procedure MultipleSalesOrderWarehouseShipmentWithFNWhsePosting_FN()
    var
        WarehouseJournalLineBuffer_LC: Codeunit "Warehouse Journal Line Buffer";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesHeader3_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        WarehouseJournalLine_LTT: Record "Warehouse Journal Line";
        Location_LT: Record Location;
        BinContent_LT: Record "Bin Content";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseSourceFilter_LT: Record "Warehouse Source Filter";
        SalesLineCount_L: Integer;
        SalesLineCount2_L: Integer;
        SalesLineCount3_L: Integer;
        FieldErr: Label 'Number of Lines for %1 and %2  must be Equal.', Comment = '%1,%2 = table name';
        ILECountBeforePosting_L: Integer;
        WhseEntryCountBeforePosting_L: Integer;
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] 3 Verkaufsaufträge in einem Warenausgang liefern mit nachgelagerter FN Whse Entry Buchung

        // [GIVEN] Setup FN demonstration data. mit FN Lagerplatzbuchung.
        Initialize;
        EnableFNWhseEntryPosting;

        // [GIVEN] 3 Verkaufsaufträge anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, TRUE, FALSE, FALSE, FALSE, TRUE); // Simple Location w Shipment; Bin Mandatory
        // 1st Sales Order
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesLineCount_L := SalesLine_LT.COUNT;

        // 2nd Sales Order
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader2_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader2_LT);
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader2_LT."Document Type"::Order);
        SalesLineCount2_L := SalesLine_LT.COUNT;

        // 3rd Sales Order
        CLEAR(LibrarySalesFN_GC);
        SalesHeader3_LT.SetHideValidationDialog(TRUE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader3_LT, Location_LT.Code, TRUE, ''); // Use Bins
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader3_LT);
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader3_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader3_LT."Document Type"::Order);
        SalesLineCount3_L := SalesLine_LT.COUNT;

        WhseEntryCountBeforePosting_L := WarehouseEntry_LT.COUNT;
        ILECountBeforePosting_L := ItemLedgerEntry_LT.COUNT;

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders
        LibrarySalesFN_GC.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader_LT, SalesHeader_LT."Location Code");
        LibraryWarehouse_GC.CreateWarehouseSourceFilter(WarehouseSourceFilter_LT, WarehouseSourceFilter_LT.Type::Outbound);
        WarehouseSourceFilter_LT.VALIDATE("Source No. Filter", SalesHeader_LT."No." + '|' + SalesHeader2_LT."No." + '|' + SalesHeader3_LT."No.");
        WarehouseSourceFilter_LT.MODIFY;
        LibraryWarehouse_GC.GetSourceDocumentsShipment(WarehouseShipmentHeader_LT, WarehouseSourceFilter_LT, SalesHeader_LT."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("No.", WarehouseShipmentHeader_LT."No.");
        WarehouseShipmentLine_LT.FINDSET;
        REPEAT
            BinContent_LT.RESET;
            BinContent_LT.SETRANGE("Location Code", WarehouseShipmentLine_LT."Location Code");
            BinContent_LT.SETRANGE("Item No.", WarehouseShipmentLine_LT."Item No.");
            BinContent_LT.SETRANGE("Variant Code", WarehouseShipmentLine_LT."Variant Code");
            BinContent_LT.FINDFIRST;
            WarehouseShipmentLine_LT.VALIDATE("Bin Code", BinContent_LT."Bin Code");
            WarehouseShipmentLine_LT.MODIFY;
        UNTIL WarehouseShipmentLine_LT.NEXT = 0;

        // Post Warehouse Shipment.
        PostWarehouseShipment(WarehouseShipmentHeader_LT."No.", FALSE);

        // [THEN] Global Buffer is empty after posting
        WarehouseJournalLineBuffer_LC.GetWhseJnlLinesFromBuffer_FN(WarehouseJournalLine_LTT);
        Assert_GC.Compare(WarehouseJournalLine_LTT.COUNT, 0);

        // [THEN] Find 3 Sales Shipments
        SalesShipmentHeader_LT.RESET;
        SalesShipmentHeader_LT.SETFILTER("Order No.", SalesHeader_LT."No." + '|' + SalesHeader2_LT."No." + '|' + SalesHeader3_LT."No.");
        SalesShipmentHeader_LT.FINDSET;
        Assert_GC.Compare(SalesShipmentHeader_LT.COUNT, 3);
        REPEAT
            SalesShipmentLine_LT.RESET;
            SalesShipmentLine_LT.SETRANGE("Document No.", SalesShipmentHeader_LT."No.");
            SalesShipmentLine_LT.FINDSET;
            REPEAT
                // [THEN] Check Item Ledger Entries
                ItemLedgerEntry_LT.RESET;
                ItemLedgerEntry_LT.SETRANGE("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                ItemLedgerEntry_LT.SETRANGE("Document No.", SalesShipmentLine_LT."Document No.");
                ItemLedgerEntry_LT.SETRANGE("Document Line No.", SalesShipmentLine_LT."Line No.");
                ItemLedgerEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
                ItemLedgerEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
                ItemLedgerEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
                ItemLedgerEntry_LT.FINDFIRST;

                // [THEN] Check Warehouse Entries
                WarehouseEntry_LT.RESET;
                WarehouseEntry_LT.SETRANGE("Reference No.", SalesShipmentLine_LT."Document No.");
                WarehouseEntry_LT.SETRANGE("Source Document", WarehouseEntry_LT."Source Document"::"S. Order");
                WarehouseEntry_LT.SETRANGE("Source No.", SalesShipmentLine_LT."Order No.");
                WarehouseEntry_LT.SETRANGE("Source Line No.", SalesShipmentLine_LT."Order Line No.");
                WarehouseEntry_LT.SETRANGE("Bin Code", SalesShipmentLine_LT."Bin Code");
                WarehouseEntry_LT.SETRANGE("Item No.", SalesShipmentLine_LT."No.");
                WarehouseEntry_LT.SETRANGE("Variant Code", SalesShipmentLine_LT."Variant Code");
                WarehouseEntry_LT.SETRANGE(Quantity, SalesShipmentLine_LT.Quantity * (-1)); // Sale is negative
                WarehouseEntry_LT.FINDFIRST;
            UNTIL SalesShipmentLine_LT.NEXT = 0;
        UNTIL SalesShipmentHeader_LT.NEXT = 0;

        // [THEN] die globalen Buffer der Single Instance Buffer CODs müssen korrekt geleert werden. Es düfen daher nicht mehr Posten gebucht werden als es Belegzeilen gibt.
        ItemLedgerEntry_LT.RESET;
        Assert_GC.AreEqual(ILECountBeforePosting_L + SalesLineCount_L + SalesLineCount2_L + SalesLineCount3_L, ItemLedgerEntry_LT.COUNT, 'Abweichung in Posten');

        WarehouseEntry_LT.RESET;
        Assert_GC.AreEqual(WhseEntryCountBeforePosting_L + SalesLineCount_L + SalesLineCount2_L + SalesLineCount3_L, WarehouseEntry_LT.COUNT, 'Abweichung in Posten');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
        DisableFNWhseEntryPosting;
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderWhseShipmentReleaseChecks()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        Text001_L: Label 'Customer';
        WhseShipNo_L: Code[20];
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen und freigeben. Div. Felder auf Zeilen müssen gefüllt sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag mit Warenausgang erstellen und freigeben
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        WhseShipNo_L := ReleaseWarehouseDocument(SalesHeader_LT."No.");

        // WA-Zeilen prüfen
        WarehouseShipmentHeader_LT.GET(WhseShipNo_L);

        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("No.", WhseShipNo_L);
        WarehouseShipmentLine_LT.FINDSET;
        REPEAT
            // [GIVEN] WA-Zeilen: "Menge zu liefern" ist 0
            WarehouseShipmentLine_LT.TESTFIELD("Qty. to Ship", 0);
            // [GIVEN] WA-Zeilen: Status freigegeben
            WarehouseShipmentLine_LT.TESTFIELD("Header Status", WarehouseShipmentHeader_LT.Status);
        UNTIL WarehouseShipmentHeader_LT.NEXT = 0;


        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderWhseShipmentForBlockedCustomer()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        Customer_LT: Record Customer;
        CustomerBlockReason_LT: Record "Customer Block Reason";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedSaleShipmentNo_L: Code[20];
        Text001_L: Label 'Customer';
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales]
        // [SCENARIO] WA erstellen für Debitor der für Lieferung gesperrt ist. Das darf nicht möglich sein.

        // [GIVEN] Setup FN demonstration data.
        Initialize;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag Debitor mit Sperrgrund für erstellen.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer_LT.GET(LibrarySales_GC.CreateCustomerNo);
        LibrarySalesFN_GC.CreateCustomerBlockReason(CustomerBlockReason_LT, FALSE, FALSE, TRUE, 0);
        Customer_LT."Customer Block Reason Code" := CustomerBlockReason_LT.Code;
        Customer_LT.MODIFY;

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, Customer_LT."No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // [WHEN] WA freigeben/buchen
        ASSERTERROR LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, FALSE);

        // [THEN] Fehlermeldung verhindert Freigabe
        IF COPYSTR(GETLASTERRORTEXT, 1, 5) <> COPYSTR(Text001_L, 1, 5) THEN
            ERROR('Unexpected error: %1', GETLASTERRORTEXT);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateOUTORDRSPOnWarehouseRelease()
    var
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        Customer_LT: Record Customer;
        EDIPartner_LT: Record "EDI Partner";
        EDIPartnerOrderType_LT: Record "EDI Partner Order Type";
        EDIExportHandler_LT: Record "EDI Export Handler";
        PostedSaleShipmentNo_L: Code[20];
        WhseShipNo_L: Code[20];
    begin
        // beterna SKe 11.07.2019
        // [FEATURE] [Sales] [EDI]
        // [SCENARIO] Prüfen, ob OUT ORDRSP für WA erstellt wird bei WA-Freigabe

        // [GIVEN] Setup FN demonstration data.
        Initialize;
        LibrarySales_GC.SetStockoutWarning(FALSE);

        // [GIVEN] Verkaufsauftrag & Warenausgang für Debitor mit EDI Partner und aktiver OUT ORDRSP Erstellung anlegen
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        Customer_LT.GET(LibrarySales_GC.CreateCustomerNo);
        LibraryEDIFN_GC.CreateEDIPartner(EDIPartner_LT);
        Customer_LT."EDI Partner Code" := EDIPartner_LT.Code;
        Customer_LT.MODIFY;
        EDIPartner_LT."Create OUT ORDRSP" := TRUE;
        EDIPartner_LT.MODIFY;

        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, Customer_LT."No.");
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        PostedSaleShipmentNo_L := NoSeriesManagement_LC.GetNextNo(SalesHeader_LT."Shipping No. Series", WORKDATE, FALSE);

        // [WHEN] WA Freigabe
        WhseShipNo_L := ReleaseWarehouseDocument(SalesHeader_LT."No.");

        // [THEN] Es wurde ein EDI Export Posten erstellt
        EDIExportHandler_LT.RESET;
        EDIExportHandler_LT.SETRANGE("Source Type", DATABASE::"Sales Header");
        EDIExportHandler_LT.SETRANGE("Source Subtype", SalesHeader_LT."Document Type");
        EDIExportHandler_LT.SETRANGE("Source No.", SalesHeader_LT."No.");
        IF NOT EDIExportHandler_LT.FINDFIRST THEN BEGIN
            ERROR('OUT ORDRSP nicht erstellt.');
        END;

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure CheckSalesPrice()
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        CustomerNo_L: Code[10];
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Fashion Preisfindung prüfen

        // [GIVEN] Setup FN demonstration data..
        Initialize;

        // [GIVEN] Create Item. Sales Price has Suggested Retail Price.
        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);

        // [GIVEN] Create Customer with same Customer Price Group as Sales Price
        CustomerNo_L := LibrarySales_GC.CreateCustomerNo;

        SalesPrice_LT.RESET;
        SalesPrice_LT.SETRANGE("Sales Type", SalesPrice_LT."Sales Type"::"Customer Price Group");
        SalesPrice_LT.SETRANGE("Item No.", Item_LT."No.");
        SalesPrice_LT.SETRANGE("Price Includes VAT", TRUE);
        SalesPrice_LT.FINDFIRST;

        Customer_LT.GET(CustomerNo_L);
        Customer_LT.VALIDATE("Customer Price Group", SalesPrice_LT."Sales Code");
        Customer_LT.MODIFY;

        // [GIVEN] Create Sales Order Header.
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
    [Scope('Internal')]
    procedure CheckSalesPricePerShipmentDate()
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesPrice_LT: Record "Sales Price";
        SalesPrice2_LT: Record "Sales Price";
        CustomerNo_L: Code[10];
    begin
        // beterna SKe 06.08.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums

        // [GIVEN] Setup FN demonstration data..
        Initialize;
        InitializeBeFashion_LC.EnableSalesPricePerShipmentDate;

        // [GIVEN] Create item with 2 sales prices for same customer price group. 1st starts today and end today+6d, 2nd starts in today+7d.
        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        SalesPrice_LT.RESET;
        SalesPrice_LT.SETRANGE("Item No.", Item_LT."No.");
        SalesPrice_LT.SETRANGE("Price Includes VAT", TRUE);
        SalesPrice_LT.FINDFIRST;
        SalesPrice_LT."Ending Date" := CALCDATE('<+6d>', WORKDATE);
        SalesPrice_LT.MODIFY;
        LibraryInventoryFN_LC.CreateSalesPrice(SalesPrice2_LT, Item_LT."No.", SalesPrice_LT."Sales Type"::"Customer Price Group", SalesPrice_LT."Sales Code", CALCDATE('<+7d>', WORKDATE), '', '', '', 0, LibraryRandom_GC.RandDecInRange(101, 120, 2));

        // [GIVEN] Create Customer with same customer price group as sales prices
        CustomerNo_L := LibrarySales_GC.CreateCustomerNo;

        Customer_LT.GET(CustomerNo_L);
        Customer_LT.VALIDATE("Customer Price Group", SalesPrice_LT."Sales Code");
        Customer_LT.VALIDATE("Prices Including VAT", TRUE);
        Customer_LT.MODIFY;

        // [WHEN] Create sales order with 2 sales lines. 1st line shipment date today, 2nd shipment date today
        LibrarySales_GC.CreateSalesHeader(SalesHeader_LT, SalesHeader_LT."Document Type"::Order, CustomerNo_L);

        LibrarySales_GC.CreateSalesLine(SalesLine_LT, SalesHeader_LT, SalesLine_LT.Type::Item, Item_LT."No.", 1);
        SalesLine_LT.VALIDATE("Shipment Date", SalesPrice_LT."Starting Date"); // Workdate
        SalesLine_LT.MODIFY;

        LibrarySales_GC.CreateSalesLine(SalesLine2_LT, SalesHeader_LT, SalesLine_LT.Type::Item, Item_LT."No.", 1);
        SalesLine2_LT.VALIDATE("Shipment Date", SalesPrice2_LT."Starting Date"); // +7
        SalesLine2_LT.MODIFY;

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
        LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID, '', '');
        LibraryWarehouse.CreateBinContent(BinContent, Bin."Location Code", '', Bin.Code, ItemNo, '', UnitOfMeasure);
        BinContent.VALIDATE(Default, IsDefault);
        BinContent.MODIFY(TRUE);
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        SalesHeader_LT.MODIFY;

        // [WHEN] Release sales order
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [THEN] commission lines created and calculated.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Agent No.", SalesHeader_LT."Agent No.");

            // check existance (on sales line insert)
            DocCommissionLine_LT.RESET;
            DocCommissionLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
            DocCommissionLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
            DocCommissionLine_LT.SETRANGE("Document Line No.", SalesLine_LT."Line No.");
            DocCommissionLine_LT.FINDFIRST;
            DocCommissionLine_LT.TESTFIELD("Agent No.", SalesLine_LT."Agent No.");

            // check calculation (on release)
            DocCommissionLine_LT.TESTFIELD(Amount, SalesLine_LT.Amount);
            DocCommissionLine_LT.TESTFIELD("Amount Including VAT", SalesLine_LT."Amount Including VAT");
            DocCommissionLine_LT.TESTFIELD("Discount %", SalesLine_LT."Line Discount %");

        UNTIL SalesLine_LT.NEXT = 0;

        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.COUNT;
        NoOfSalesLines_L := SalesLine_LT.COUNT;
        Assert_GC.AreEqual(NoOfSalesLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderCreationWithCommissionAndReopenSO()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        ShiptoAddress_LT: Record "Ship-to Address";
        NoOfSalesLines_L: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with agent and commission lines. Reopen sales order to delete commission lines.

        // [GIVEN] Setup FN demonstration data..
        Initialize;

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        SalesHeader_LT.MODIFY;

        // [GIVEN] Release sales order
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);

        // [WHEN] Reopen sales order
        LibrarySales_GC.ReopenSalesDocument(SalesHeader_LT);

        // [THEN] No comm. lines existing
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.Findfirst;
        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        DocCommissionLine_LT.SETRANGE("Document Line No.", SalesLine_LT."Line No.");
        IF NOT DocCommissionLine_LT.ISEMPTY THEN
            Assert_GC.RecordIsNotEmpty(DocCommissionLine_LT);

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(TRUE);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderCreationWithCommissionAndRecreateSalesLines()
    var
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
        Agent_LT: Record Agent;
        DocCommissionLine_LT: Record "Document Commission Line";
        ShiptoAddress_LT: Record "Ship-to Address";
        NoOfSalesLines_L: Decimal;
        NoOfDocComLines_L: Decimal;
    begin
        // beterna SKe 05.09.2019
        // [FEATURE] [Sales] [Commission]
        // [SCENARIO] Create fashion sales order with commission lines. Trigger RecreateSalesLines() an check newly created commission lines.

        // [GIVEN] Setup FN demonstration data
        Initialize;

        // [GIVEN] Create sales order with agent.
        // Create location
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, false);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // [GIVEN] Renumber sales line line nos (simulate AutoSplitKey).
        SalesLine_LT.Reset;
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet;
        repeat
            SalesLine2_LT := SalesLine_LT;
            SalesLine2_LT."Line No." := SalesLine_LT."Line No." / 2;
            SalesLine2_LT.Insert(true);
            SalesLine_LT.Delete;
        until SalesLine_LT.Next = 0;

        NoOfSalesLines_L := SalesLine_LT.Count;

        // validate agent no. to trigger commission line creation
        SalesHeader_LT.Validate("Agent No.", Agent_LT.Code);
        SalesHeader_LT.Modify;

        // [WHEN] Trigger RecreateSalesLines() by validating new customer no.
        SalesHeader_LT.SetHideValidationDialog(true);
        Customer_LT.Get(LibrarySales_GC.CreateCustomerNo);
        Customer_LT.Validate("Agent No.", Agent_LT.Code);
        Customer_LT.Modify;
        SalesHeader_LT.Validate("Sell-to Customer No.", Customer_LT."No.");
        SalesHeader_LT.Modify;

        // [THEN] Commission lines must be created for new sales line line nos.
        SalesLine_LT.Reset;
        SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FindSet;
        repeat
            DocCommissionLine_LT.Reset;
            DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
            DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
            DocCommissionLine_LT.SetRange("Document Line No.", SalesLine_LT."Line No.");
            DocCommissionLine_LT.FindFirst;
        until SalesLine_LT.Next = 0;

        DocCommissionLine_LT.Reset;
        DocCommissionLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
        NoOfDocComLines_L := DocCommissionLine_LT.Count;
        Assert_GC.AreEqual(NoOfSalesLines_L, NoOfDocComLines_L, 'no. of commission lines not identical');

        // Tear Down: Cleanup of Setup Done.
        LibrarySales_GC.SetStockoutWarning(true);
    end;

    [Test]
    [Scope('Internal')]
    procedure SalesOrderCreationWithCommissionAndLineUpdates()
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
        // [SCENARIO] Create fashion sales order with agent and commission lines. Change sales line data to see if com. lines get updated.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales order with agent.
        // Create location.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        // Create agent
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        SalesHeader_LT.VALIDATE("Agent No.", Agent_LT.Code);
        SalesHeader_LT.MODIFY;

        // [WHEN] Change agent on first sales line.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDFIRST;
        CLEAR(Agent_LT);
        LibrarySalesFN_GC.CreateAgent(Agent_LT);
        SalesLine_LT.VALIDATE("Agent No.", Agent_LT.Code);
        SalesLine_LT.MODIFY;

        // [THEN] commission line must be updated with new agent.
        DocCommissionLine_LT.RESET;
        DocCommissionLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        DocCommissionLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        DocCommissionLine_LT.SETRANGE("Document Line No.", SalesLine_LT."Line No.");
        DocCommissionLine_LT.FINDFIRST;
        Assert_GC.AreEqual(Agent_LT."Commission %", DocCommissionLine_LT."Commission %", 'Commission % not identical');
        Assert_GC.AreEqual(SalesLine_LT."Agent No.", DocCommissionLine_LT."Agent No.", 'Agent No.not identical');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSubstituteOrder()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [THEN] Verify substitute order created.
        SalesHeader2_LT.RESET;
        SalesHeader2_LT.SETRANGE("Substitute Order", TRUE);
        SalesHeader2_LT.SETRANGE("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            // find substitute order line.
            SalesLine2_LT.RESET;
            SalesLine2_LT.SETRANGE("Document Type", SalesHeader2_LT."Document Type");
            SalesLine2_LT.SETRANGE("From Return Order No.", SalesLine_LT."Document No.");
            SalesLine2_LT.SETRANGE("From Return Order Line No.", SalesLine_LT."Line No.");
            SalesLine2_LT.FINDFIRST;
            SalesLine2_LT.TESTFIELD(Type, SalesLine_LT.Type);
            SalesLine2_LT.TESTFIELD("No.", SalesLine_LT."No.");
            SalesLine2_LT.TESTFIELD("Variant Code", SalesLine_LT."Variant Code");

            SalesLine_LT.TESTFIELD("Substitute Order No.", SalesLine2_LT."Document No.");
            SalesLine_LT.TESTFIELD("Substitute Order Line No.", SalesLine2_LT."Line No.");
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSubstituteOrderAndDeleteIt()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete it

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [WHEN] Delete substitute order.
        SalesHeader2_LT.RESET;
        SalesHeader2_LT.SETRANGE("Substitute Order", TRUE);
        SalesHeader2_LT.SETRANGE("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FINDFIRST;
        SalesHeader2_LT.DELETE(TRUE);

        // [THEN] Linked fields on source sales line must be cleared.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Substitute Order No.", '');
            SalesLine_LT.TESTFIELD("Substitute Order Line No.", 0);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSubstituteOrderAndDeleteReturnOrder()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SubstituteOrderMgt_LC: Codeunit "Substitute Order Mgt.";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Substitute]
        // [SCENARIO] Create substitute order and delete source sales return order.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales return order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create substitute order for all sales return order lines (page action on subform).
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SubstituteOrderMgt_LC.CreateSubstOrderFromReturnOrd(SalesHeader_LT, SalesLine_LT, TRUE);

        // [WHEN] Delete source sales order.
        SalesHeader_LT.DELETE(TRUE);

        // [THEN] Linked fields on substitute order sales line must be cleared.
        SalesHeader2_LT.RESET;
        SalesHeader2_LT.SETRANGE("Substitute Order", TRUE);
        SalesHeader2_LT.SETRANGE("From Return Order No.", SalesHeader_LT."No.");
        SalesHeader2_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("From Return Order No.", '');
            SalesLine_LT.TESTFIELD("From Return Order Line No.", 0);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure SetSalesShipmentQtyInInvoice()
    var
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment and check "Quantity in Invoice".

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [WHEN] Create sales invoice and add all shipment lines.
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Document No.", PostedSaleShipmentNo_L);
        IF NOT SalesShpmtLine_LT.ISEMPTY THEN BEGIN
            SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);
        END;

        // [THEN] Sales shipment line is complete in invoice.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesShpmtLine_LT.RESET;
            SalesShpmtLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
            SalesShpmtLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
            SalesShpmtLine_LT.FINDFIRST;
            SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", TRUE);
            SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", SalesLine_LT.Quantity);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdateSalesShipmentQtyInInvoice()
    var
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment. Delete sales line and check "Quantity in Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [GIVEN] Create sales invoice and add all shipment lines.
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Document No.", PostedSaleShipmentNo_L);
        SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);

        // [WHEN] Delete first sales line (invoice).
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SETRANGE("Order Line No.", 10000);
        SalesShpmtLine_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.SETRANGE("Shipment No.", SalesShpmtLine_LT."Document No.");
        SalesLine_LT.SETRANGE("Shipment Line No.", SalesShpmtLine_LT."Line No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.DELETE(TRUE);

        // [THEN] Sales shipment line is not "complete in invoice" and "quantity in invoice" is zero.
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SETRANGE("Order Line No.", 10000);
        SalesShpmtLine_LT.FINDFIRST;
        SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", FALSE);
        SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", 0);
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdateSalesInvoiceQtyAndCheckSalesShipQtyInInvoice()
    var
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 11.09.2019
        // [FEATURE] [Sales] [Invoice]
        // [SCENARIO] Create sales invoice for sales shipment. Update qty in sales line and check "Quantity in Invoice" on sales shipment line.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create sales order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        PostedSaleShipmentNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE);

        // [GIVEN] Create sales invoice and add all shipment lines.
        LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT, SalesHeader2_LT."Document Type"::Invoice, SalesHeader_LT."Sell-to Customer No.");
        SalesGetShipment_LC.SetSalesHeader(SalesHeader2_LT);
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Document No.", PostedSaleShipmentNo_L);
        SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);

        // [WHEN] Update quantity in sales line (invoice).
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SETRANGE("Order Line No.", 10000);
        SalesShpmtLine_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader2_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader2_LT."Document Type");
        SalesLine_LT.SETRANGE("Shipment No.", SalesShpmtLine_LT."Document No.");
        SalesLine_LT.SETRANGE("Shipment Line No.", SalesShpmtLine_LT."Line No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.VALIDATE(Quantity, SalesLine_LT.Quantity - 1);
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Sales shipment line quantity is updated.
        SalesShpmtLine_LT.RESET;
        SalesShpmtLine_LT.SETRANGE("Order No.", SalesHeader_LT."No.");
        SalesShpmtLine_LT.SETRANGE("Order Line No.", 10000);
        SalesShpmtLine_LT.FINDFIRST;
        SalesShpmtLine_LT.TESTFIELD("Complete in Invoice", FALSE);
        SalesShpmtLine_LT.TESTFIELD("Quantity in Invoice", SalesLine_LT.Quantity);
    end;

    [Test]
    [Scope('Internal')]
    procedure SetReturnReceiptLineQtyInCrMemo()
    var
        SalesGetReturnReceipts_LC: Codeunit "Sales-Get Return Receipts";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 09.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt and check "Quantity in Cr. Memo".

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.RESET;
        // ReturnReceiptLine_LT.SETRANGE("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [THEN] Return receipt line is complete in sales cr. memo.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.FINDSET;
        REPEAT
            ReturnReceiptLine_LT.RESET;
            ReturnReceiptLine_LT.SETRANGE("Return Order No.", SalesLine_LT."Document No.");
            ReturnReceiptLine_LT.SETRANGE("Return Order Line No.", SalesLine_LT."Line No.");
            ReturnReceiptLine_LT.FINDFIRST;
            ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", TRUE);
            ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", SalesLine_LT.Quantity);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdateReturnReceiptLineQtyInCrMemo()
    var
        SalesGetReturnReceipts_LC: Codeunit "Sales-Get Return Receipts";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "Quantity in Cr. Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.RESET;
        // ReturnReceiptLine_LT.SETRANGE("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [WHEN] Delete first cr. memo line (invoice).
        ReturnReceiptLine_LT.RESET;
        ReturnReceiptLine_LT.SETRANGE("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Return Receipt No.", ReturnReceiptLine_LT."Document No.");
        SalesLine_LT.SETRANGE("Return Receipt Line No.", ReturnReceiptLine_LT."Line No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.DELETE(TRUE);

        // [THEN] Return receipt line is not "complete in cr. memo" and "quantity in cr. memo" is zero.
        ReturnReceiptLine_LT.RESET;
        ReturnReceiptLine_LT.SETRANGE("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FINDFIRST;
        ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", 0);
    end;

    [Test]
    [Scope('Internal')]
    procedure UpdateSalesCrMemoQtyAndCheckReturnReceiptLineQtyInCrMemo()
    var
        SalesGetReturnReceipts_LC: Codeunit "Sales-Get Return Receipts";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesHeader2_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Return] [Credit Memo]
        // [SCENARIO] Create sales credit memo for return receipt. Delete sales line and check "Quantity in Cr. Memo" on return receipt line.

        // [GIVEN] Setup FN demonstration data.
        Initialize;

        // [GIVEN] Create Sales Return Order and ship.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');
        LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, FALSE); // Ship, Invoice

        // [WHEN] Create sales cr. memo and add all return receipt lines.

        // FN erstellt credit memo automatisch. #ToDo refactoring + angleichen an Standard (CreateSalesCrMemo_FN)
        // LibrarySales_GC.CreateSalesHeader(SalesHeader2_LT,SalesHeader2_LT."Document Type"::"Credit Memo",SalesHeader_LT."Sell-to Customer No.");
        // SalesGetReturnReceipts_LC.SetSalesHeader(SalesHeader2_LT);
        // ReturnReceiptLine_LT.RESET;
        // ReturnReceiptLine_LT.SETRANGE("Return Order No.",SalesHeader_LT."No.");
        // SalesGetReturnReceipts_LC.CreateInvLines(ReturnReceiptLine_LT);

        // [WHEN] Update qty in first cr. memo line (invoice).
        ReturnReceiptLine_LT.RESET;
        ReturnReceiptLine_LT.SETRANGE("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FINDFIRST;

        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Return Receipt No.", ReturnReceiptLine_LT."Document No.");
        SalesLine_LT.SETRANGE("Return Receipt Line No.", ReturnReceiptLine_LT."Line No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.VALIDATE(Quantity, SalesLine_LT.Quantity - 1);
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Return receipt line "quantity in cr. memo" is updated to sales line quantity.
        ReturnReceiptLine_LT.RESET;
        ReturnReceiptLine_LT.SETRANGE("Return Order No.", SalesHeader_LT."No.");
        ReturnReceiptLine_LT.SETRANGE("Return Order Line No.", 10000);
        ReturnReceiptLine_LT.FINDFIRST;
        ReturnReceiptLine_LT.TESTFIELD("Complete in Cr. Memo", FALSE);
        ReturnReceiptLine_LT.TESTFIELD("Quantity in Cr. Memo", SalesLine_LT.Quantity);
    end;

    [Test]
    [Scope('Internal')]
    procedure CheckGrossSalesPrice()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        SalesPrice_LT: Record "Sales Price";
    begin
        // beterna SKe 10.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check gross sales price calculation.

        Initialize;

        // [GIVEN] Create location with customer price group 'RETAIL'.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        Location_LT.VALIDATE("Location Price Group", 'RETAIL');
        Location_LT.MODIFY;

        // [GIVEN] Create Sales Order.
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Find first created sales line
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.SETRANGE(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.LOCKTABLE;
        SalesLine_LT.FINDFIRST;

        // [THEN] "Gross Sales Price (LCY)" must be calculated.
        SalesLine_LT.TESTFIELD("Gross Sales Price (LCY)");
    end;

    [Test]
    [Scope('Internal')]
    procedure CalcFNAmountFields()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize;

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Trigger amount calculation
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat begin
            SalesLine_LT.UpdateAmounts();
        end until SalesLine_LT.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;

        SalesLine_LT.TESTFIELD("Amount (LCY)", SalesLine_LT.Amount);
        SalesLine_LT.TESTFIELD("Inv. Discount Amount (LCY)", SalesLine_LT."Inv. Discount Amount");
    end;

    [Test]
    [Scope('Internal')]
    procedure ResetFNAmountFields()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        // beterna SKe 23.05.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create Sales Order and check FN base amount fields.

        Initialize;

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Trigger amount calculation
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FindSet();
        repeat begin
            SalesLine_LT.UpdateAmounts();
        end until SalesLine_LT.Next() = 0;

        // [THEN] Amount Fields must be populated.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.VALIDATE(Quantity, 0);
        SalesLine_LT.MODIFY(TRUE);

        SalesLine_LT.TESTFIELD("Amount (LCY)", 0);
        SalesLine_LT.TESTFIELD("Inv. Discount Amount (LCY)", 0);
    end;

    [Test]
    [Scope('Internal')]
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

        Initialize;

        // [GIVEN] Create Sales Order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Cancel sales order.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            AmountLCYBuffer_L := SalesLine_LT."Amount (LCY)";
            SalesLine_LT.VALIDATE(Canceled, TRUE);
            // [THEN] canceled amount equals former line amount.
            SalesLine_LT.TESTFIELD("Canceled Amount (LCY)", AmountLCYBuffer_L);
            SalesLine_LT.MODIFY;
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [WHEN] Find first sales line.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;

        // [THEN] "Realized Gross Sales Price (L." must be calculated.
        // #todo
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSalesOrderWithItemWithAdvText()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Check if texts are copied to sales order.

        Initialize;

        // [GIVEN] Create sales order for items with adv text.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [WHEN] Loop through sales lines.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            // [THEN] Adv text must be copied to sales line.
            AdvancedTextMgtHeader_LT.RESET;
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", SalesLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(SalesLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FINDFIRST;
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSalesOrderWithItemWithAdvTextAndDeleteSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Delete sales line and check if adv text gets deleted.

        // [GIVEN] Create sales order for items with adv text.
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Adv texts must be copied to sales lines.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            AdvancedTextMgtHeader_LT.RESET;
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", SalesLine_LT."Document No.");
            AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(SalesLine_LT."Line No."));
            AdvancedTextMgtHeader_LT.FINDFIRST;
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Delete sales line.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.DELETEALL(TRUE);

        // [THEN] Adv text must be deleted.
        AdvancedTextMgtHeader_LT.RESET;
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", SalesLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(SalesLine_LT."Line No."));
        IF AdvancedTextMgtHeader_LT.FINDFIRST THEN
            ERROR('AdvancedTextMgtHeader not deleted.');
    end;

    [Test]
    [Scope('Internal')]
    procedure CreateSalesOrderWithItemWithAdvTextAndUpdateSalesLine()
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Item_LT: Record Item;
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna SKe 12.09.2019
        // [FEATURE] [Sales] [AdvText]
        // [SCENARIO] Create sales order for an item that has advanced texts (textbausteine). Update sales line with new item.

        // [GIVEN] Create sales order for items with adv text.
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrderWithAdvTextItemLine_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Create new item.
        LibraryInventoryFN_GC.CreateItemFN(Item_LT, ItemVariant_LT);

        // [WHEN] Find first sales line and change item no.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDFIRST;
        SalesLine_LT.VALIDATE("No.", Item_LT."No.");

        // [THEN] Adv text for sales line must be deleted because new item has no adv. text.
        AdvancedTextMgtHeader_LT.RESET;
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 1", '1');
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 2", SalesLine_LT."Document No.");
        AdvancedTextMgtHeader_LT.SETRANGE("Source Field 3", FORMAT(SalesLine_LT."Line No."));
        IF AdvancedTextMgtHeader_LT.FINDFIRST THEN
            ERROR('AdvancedTextMgtHeader not deleted.');
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Add weights to item variant in last sales line.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDLAST;
        ItemVariant_LT.GET(SalesLine_LT."No.", SalesLine_LT."Variant Code");
        ItemVariant_LT."Net Weight" := 1;
        ItemVariant_LT."Tara Weight" := 1;
        ItemVariant_LT."Gross Weight" := 1;
        ItemVariant_LT.MODIFY;

        // [WHEN] Validate variant code.
        SalesLine_LT.VALIDATE("Variant Code");
        SalesLine_LT.MODIFY(TRUE);

        // [THEN] Weights mus be calculated on sales line.
        WITH SalesLine_LT DO BEGIN
            TESTFIELD("Gross Weight", ItemVariant_LT."Gross Weight" * "Qty. per Unit of Measure");
            TESTFIELD("Net Weight", ItemVariant_LT."Net Weight" * "Qty. per Unit of Measure");
        END;
    end;

    [Test]
    [Scope('Internal')]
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
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Outstanding amount equals amount.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            Assert_GC.AreNearlyEqual(SalesLine_LT."Net Outstanding Amount",
              (SalesLine_LT.Amount * SalesLine_LT."Outstanding Quantity" / SalesLine_LT.Quantity), 0.1, SalesLine_LT.FIELDCAPTION("Net Outstanding Amount"));

            Assert_GC.AreNearlyEqual(SalesLine_LT."Net Outstanding Amount (LCY)",
              (SalesLine_LT.Amount * SalesLine_LT."Outstanding Quantity" / SalesLine_LT.Quantity), 0.1, SalesLine_LT.FIELDCAPTION("Net Outstanding Amount (LCY)"));
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Set quantity to zero.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.VALIDATE(Quantity, 0);
            SalesLine_LT.MODIFY(TRUE);
        UNTIL SalesLine_LT.NEXT = 0;

        // [THEN] Outstanding amounts must be zero.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Net Outstanding Amount", 0);
            SalesLine_LT.TESTFIELD("Net Outstanding Amount (LCY)", 0);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure GetUnitPriceForReturnOrderFromLastPostedInvoice()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesRetOrdHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        SalesLine2_LT: Record "Sales Line";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PostedSaleInvoiceNo_L: Code[20];
        AddToUnitPrice_L: Decimal;
    begin
        // beterna SKe 19.09.2019
        // [FEATURE] [Sales]
        // [SCENARIO] Create sales return order and get unit prices from last posted sales invoice instead of regular price finding

        // [GIVEN] Create sales order.
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');

        // [GIVEN] Add +10.00 to unit price for all order lines.
        AddToUnitPrice_L := 10;
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.VALIDATE("Unit Price", SalesLine_LT."Unit Price" + AddToUnitPrice_L);
            SalesLine_LT.MODIFY;
        UNTIL SalesLine_LT.NEXT = 0;

        // [GIVEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo_L := LibrarySales_GC.PostSalesDocument(SalesHeader_LT, TRUE, TRUE);

        // [GIVEN] Sales invoice unit price is +10 higher than regular sales price of item
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesInvoiceLine_LT.RESET;
            SalesInvoiceLine_LT.SETRANGE("Order No.", SalesLine_LT."Document No.");
            SalesInvoiceLine_LT.SETRANGE("Order Line No.", SalesLine_LT."Line No.");
            SalesInvoiceLine_LT.FINDFIRST;
            SalesInvoiceLine_LT.TESTFIELD("Unit Price", SalesLine_LT."Unit Price");
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Create fashion sales return order for sales order.
        LibrarySalesFN_GC.CreateSalesReturnOrderForSalesOrder_FN(SalesRetOrdHeader_LT, SalesHeader_LT);

        // [THEN] Sales return order line must use unit price from posted sales invoice instead of regular price.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesRetOrdHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesRetOrdHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Price from Sls. Inv. No.");
            SalesLine_LT.TESTFIELD("Price from Sls. Inv. Line No.");
            SalesInvoiceLine_LT.RESET;
            SalesInvoiceLine_LT.SETRANGE("Document No.", SalesLine_LT."Price from Sls. Inv. No.");
            SalesInvoiceLine_LT.SETRANGE("Line No.", SalesLine_LT."Price from Sls. Inv. Line No.");
            SalesInvoiceLine_LT.FINDFIRST;
            SalesLine_LT.TESTFIELD("Unit Price", SalesInvoiceLine_LT."Unit Price"); // should be regular price + 10.00
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    [Test]
    [Scope('Internal')]
    procedure CheckWholeDiscountForSalesReturnOrder()
    var
        LibrarySalesFN_LC: Codeunit "Library - Sales FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Discount_L: Decimal;
    begin
        // beterna SKe 19.09.2019
        // [FEATURE] [Return]
        // [SCENARIO] Create sales return order, add whole discount, update unit prices and check if discount ist kept.

        // [GIVEN] Create sales return order.
        Initialize;
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Simple Location w/o Shipment/Receive
        LibrarySalesFN_LC.CreateSalesReturnOrder_FN(SalesHeader_LT, Location_LT.Code, '');

        // [GIVEN] Add 10% whole discount.
        Discount_L := 10.0;
        SalesHeader_LT.VALIDATE("Whole Discount %", Discount_L);
        SalesHeader_LT.MODIFY(TRUE);

        // [GIVEN] Sales lines have 10% line discount.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Line Discount %", Discount_L);
        UNTIL SalesLine_LT.NEXT = 0;

        // [WHEN] Call UpdateUnitPrice() to trigger "Line Discount %"-modification.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.UpdateUnitPrice(0);
            SalesLine_LT.MODIFY(TRUE);
        UNTIL SalesLine_LT.NEXT = 0;

        // [THEN] Sales lines still have 10% line discount.
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_LT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_LT."No.");
        SalesLine_LT.FINDSET;
        REPEAT
            SalesLine_LT.TESTFIELD("Line Discount %", Discount_L);
        UNTIL SalesLine_LT.NEXT = 0;
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
    begin
        // beterna SKe 07.06.2019
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SETRANGE("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FINDSET;
        REPEAT
            WarehouseShipmentLine_LT.VALIDATE("Qty. to Ship", WarehouseShipmentLine_LT.Quantity);
            WarehouseShipmentLine_LT.MODIFY;
        UNTIL WarehouseShipmentLine_LT.NEXT = 0;
    end;

    local procedure ReleaseWarehouseDocument(DocumentNo_P: Code[20]): Code[20]
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        // beterna SKe 20.06.2019
        // WA freigeben
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FINDFIRST;

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.GET(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.VALIDATE("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.MODIFY;

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        EXIT(WarehouseShipmentHeader_LT."No.");
    end;

    [Scope('Internal')]
    procedure PostWarehouseShipment(DocumentNo_P: Code[20]; CreateInvoice_P: Boolean)
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        // beterna SKe 20.06.2019
        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.GET(DocumentNo_P);
        WarehouseShipmentHeader_LT.VALIDATE("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.MODIFY;
        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("No.", DocumentNo_P);
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FINDFIRST;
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

    [Scope('Internal')]
    procedure EnableFNWhseEntryPosting()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte FN Whse Buchung aktivieren
        BEWarehouseSetup_LT.GET;
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := TRUE;
        BEWarehouseSetup_LT.MODIFY;
    end;

    [Scope('Internal')]
    procedure DisableFNWhseEntryPosting()
    var
        BEWarehouseSetup_LT: Record "BE.Warehouse Setup";
    begin
        // beterna SKe 06.06.2019
        // Nachgelagerte FN Whse Buchung aktivieren
        BEWarehouseSetup_LT.GET;
        BEWarehouseSetup_LT."Fashion Whse. Entry Posting" := TRUE;
        BEWarehouseSetup_LT.MODIFY;
    end;

    local procedure VerifyGLEntry(DocumentNo: Code[20]; Amount: Decimal)
    var
        GLEntry: Record "G/L Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        TotalGLAmount: Decimal;
    begin
        GeneralLedgerSetup.GET;
        GLEntry.SETRANGE("Document No.", DocumentNo);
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
        GeneralLedgerSetup.GET;
        CustLedgerEntry.SETRANGE("Document No.", DocumentNo);
        CustLedgerEntry.FINDFIRST;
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
        GeneralLedgerSetup.GET;
        VATEntry.SETRANGE("Document No.", DocumentNo);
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
        GeneralLedgerSetup.GET;
        ValueEntry.SETRANGE("Document No.", DocumentNo);
        ValueEntry.CALCSUMS("Sales Amount (Actual)");
        SalesAmount += ValueEntry."Sales Amount (Actual)";
        Assert_GC.AreNearlyEqual(
          Amount, SalesAmount, GeneralLedgerSetup."Amount Rounding Precision",
          STRSUBSTNO(AmountErr, ValueEntry.FIELDCAPTION("Sales Amount (Actual)"), Amount, ValueEntry.TABLECAPTION));
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        SalesHeader: Record "Sales Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId);
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId);

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryApplicationArea.EnableFoundationSetup;
        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralLedgerSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        COMMIT;
    end;
}

