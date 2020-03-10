codeunit 92000 "Library - Sales FN"
{

    Subtype = Normal;

    trigger OnRun()
    begin
    end;

    var
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage_GC: Codeunit "Library - Variable Storage";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";

    procedure CreateSalesOrder_FN(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; UseBins_P: Boolean; CustomerCode_P: Code[20])
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        LibraryRandom_LC: Codeunit "Library - Random";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ItemJournalLine_LT: Record "Item Journal Line";
        SalesLine_LT: Record "Sales Line";
        OrderType_LT: Record "Order Type";
        Bin_LT: Record Bin;
        FashionSetup_LT: Record "Fashion Setup";
        Counter_L: Integer;
        Quantity_L: Decimal;
    begin
        // beterna SKe 23.05.2019
        // Create Fashion Sales Order
        IF CustomerCode_P = '' THEN
            CustomerCode_P := LibrarySales_LC.CreateCustomerNo;

        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::Order, CustomerCode_P);
        CreateOrderType_FN(OrderType_LT, TRUE);
        SalesHeader_PT."Order Type (variable)" := OrderType_LT.Code;
        SalesHeader_PT.VALIDATE("Location Code", LocationCode_P);

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.GET;
            SalesHeader_PT.VALIDATE("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;
        SalesHeader_PT.MODIFY;

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_LC.RandInt(100);
            IF UseBins_P THEN BEGIN
                // Create new bin
                LibraryWarehouse_GC.CreateBin(Bin_LT, LocationCode_P, LibraryUtility_GC.GenerateGUID, '', '');
                // Post positive adjustment
                LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, Item_LT."No.", LocationCode_P, Bin_LT.Code, Quantity_L);
                ItemJournalLine_LT.VALIDATE("Variant Code", ItemVariant_LT.Code);
                ItemJournalLine_LT.VALIDATE("Bin Code", Bin_LT.Code);
                ItemJournalLine_LT.Validate("Valuation Price", 1);
                ItemJournalLine_LT.MODIFY;
                CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);
            END;
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
        END;
    end;

    procedure CreateSalesOrderTransferCustomer_FN(var SalesHeader_PT: Record "Sales Header"; TransfWithInvoiceCrMemo_P: Boolean)
    var
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibrarySales_LC: Codeunit "Library - Sales";
        LibraryRandom_LC: Codeunit "Library - Random";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        FashionSetup_LT: Record "Fashion Setup";
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
        Location2_LT: Record Location;
        OrderType_LT: Record "Order Type";
        Customer_LT: Record Customer;
        Counter_L: Integer;
    begin
        // beterna SKe 03.06.2019
        // CreateFashion Sales Order for Transfer Customer
        // Create two locations
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, FALSE); // Transfer-to
        LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, FALSE, FALSE, FALSE, FALSE, TRUE);  // Transfer-from  -> require Shipment

        // Create customer with transfer location code
        Customer_LT.GET(LibrarySales_LC.CreateCustomerNo);
        Customer_LT."Transfer Customer" := TRUE;
        Customer_LT."Transfer Cust. Location Code" := Location_LT.Code;
        Customer_LT.MODIFY;

        // Set "Transfer with Invoice/Cr. Memo"
        IF TransfWithInvoiceCrMemo_P THEN BEGIN
            Location_LT.VALIDATE("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo);
            Location_LT.VALIDATE("Sell-to Customer No.", Customer_LT."No.");
            Location_LT."Transfer with Invoice/Cr. Memo" := TRUE;
            Location_LT.MODIFY;
        END;

        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::Order, Customer_LT."No.");
        OrderType_LT.RESET;
        OrderType_LT.SETRANGE(Type, OrderType_LT.Type::Sale);
        OrderType_LT.SETRANGE("Check Availability", FALSE);
        CreateOrderType_FN(OrderType_LT, TRUE);
        SalesHeader_PT."Order Type (variable)" := OrderType_LT.Code;
        SalesHeader_PT.VALIDATE("Location Code", Location2_LT.Code);

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.GET;
            SalesHeader_PT.VALIDATE("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;

        SalesHeader_PT.MODIFY;

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, LibraryRandom_LC.RandInt(100), 0);
        END;
    end;


    procedure CreateSalesReturnOrder_FN(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    var
        LibrarySales_LC: Codeunit "Library - Sales";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryERM_LC: Codeunit "Library - ERM";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        ReturnReason_LT: Record "Return Reason";
        FashionSetup_LT: Record "Fashion Setup";
        Counter_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // Create Fashion Sales Return Order
        IF CustomerCode_P = '' THEN
            CustomerCode_P := LibrarySales_LC.CreateCustomerNo;

        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Return Order", LibrarySales_LC.CreateCustomerNo);
        SalesHeader_PT.VALIDATE("Location Code", LocationCode_P);

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.GET;
            SalesHeader_PT.VALIDATE("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;

        SalesHeader_PT.MODIFY;

        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, LibraryRandom_LC.RandInt(100), 0);
            SalesLine_LT.VALIDATE("Return Reason Code", ReturnReason_LT.Code);
            SalesLine_LT.MODIFY;
        END;
    end;


    procedure CreateSalesReturnOrderForSalesOrder_FN(var SalesHeader_PT: Record "Sales Header"; SalesOrderHeader_PT: Record "Sales Header")
    var
        LibrarySales_LC: Codeunit "Library - Sales";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryERM_LC: Codeunit "Library - ERM";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        SalesLineOrder_LT: Record "Sales Line";
        ReturnReason_LT: Record "Return Reason";
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 19.09.2019
        // Create fashion sales return order for existing sales order
        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Return Order", SalesOrderHeader_PT."Sell-to Customer No.");
        SalesHeader_PT.VALIDATE("Location Code", SalesOrderHeader_PT."Location Code");

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.GET;
            SalesHeader_PT.VALIDATE("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;
        SalesHeader_PT.MODIFY;

        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);
        SalesLineOrder_LT.RESET;
        SalesLineOrder_LT.SETRANGE("Document Type", SalesOrderHeader_PT."Document Type");
        SalesLineOrder_LT.SETRANGE("Document No.", SalesOrderHeader_PT."No.");
        SalesLineOrder_LT.FINDSET;
        REPEAT
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, SalesLineOrder_LT."No.", SalesLineOrder_LT."Variant Code", SalesLineOrder_LT.Quantity, 0);
            SalesLine_LT.VALIDATE("Return Reason Code", ReturnReason_LT.Code);
            SalesLine_LT.MODIFY;
        UNTIL SalesLineOrder_LT.NEXT = 0;
    end;

    procedure CreateSalesLine_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; Type: Option; No: Code[20]; VariantCode: Code[10]; Quantity: Decimal; UnitPrice_P: Decimal)
    var
        LibrarySales_LC: Codeunit "Library - Sales";
    begin
        // beterna SKe 23.05.2019
        // Create Fashion Sales Order Line
        LibrarySales_LC.CreateSalesLineWithShipmentDate(SalesLine, SalesHeader, Type, No, SalesHeader."Shipment Date", Quantity);
        SalesLine.VALIDATE("Variant Code", VariantCode);
        IF UnitPrice_P <> 0 THEN
            SalesLine.VALIDATE("Unit Price", UnitPrice_P);
        SalesLine.MODIFY;
    end;


    procedure CreateWarehouseShipmentHeader_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LocationCode: Code[10])
    var
        Bin: Record Bin;
    begin
        // beterna SKe 13.06.2019
        // Create Warehouse Shipment
        LibraryWarehouse_GC.CreateWarehouseShipmentHeader(WarehouseShipmentHeader);
        WarehouseShipmentHeader.VALIDATE("Location Code", LocationCode);
        LibraryWarehouse_GC.FindBin(Bin, LocationCode, '', 2);
        WarehouseShipmentHeader.VALIDATE("Bin Code", Bin.Code);
        WarehouseShipmentHeader.MODIFY(TRUE);
    end;


    procedure GetSourceDocumentOutbound_FN(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header")
    var
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
    begin
        // beterna SKe 13.06.2019
        LibraryVariableStorage_GC.Enqueue(DATABASE::"Sales Line");
        LibraryVariableStorage_GC.Enqueue(SalesHeader."Document Type");
        LibraryVariableStorage_GC.Enqueue(SalesHeader."No.");
        GetSourceDocOutbound.GetSingleOutboundDoc(WarehouseShipmentHeader);
    end;


    procedure CreateOrderType_FN(var OrderType_PT: Record "Order Type"; UpdateFashionSetup_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna JZw 18.06.2019
        // Create Order Type
        OrderType_PT.INIT;
        OrderType_PT.Code := LibraryUtility_GC.GenerateRandomCode(OrderType_PT.FIELDNO(Code), DATABASE::"Order Type");
        OrderType_PT.Type := OrderType_PT.Type::Sale;
        OrderType_PT.INSERT;

        // Update FN Setup
        IF UpdateFashionSetup_P THEN BEGIN
            FashionSetup_LT.GET;
            FashionSetup_LT."Sales Preorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT."Sales Reorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT.MODIFY;
        END;
    end;


    procedure CreateTypeOfSendDocument_FN(var TypeofSendDocument_PT: Record "Type of Send Document"; Type_P: Option Invoice,"Cr.Memo"; InPackage_P: Boolean; Letter_P: Boolean; EMail_P: Boolean; EDI_P: Boolean)
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        // beterna SKe 24.06.2019
        // Create Type of Send Document for Customer
        TypeofSendDocument_PT.INIT;
        TypeofSendDocument_PT.Code := LibraryUtility_GC.GenerateRandomCode(TypeofSendDocument_PT.FIELDNO(Code), DATABASE::"Type of Send Document");
        TypeofSendDocument_PT.Type := Type_P;
        TypeofSendDocument_PT."In Package" := InPackage_P;
        TypeofSendDocument_PT.Letter := Letter_P;
        TypeofSendDocument_PT."E-Mail" := EMail_P;
        TypeofSendDocument_PT.EDI := EDI_P;
        TypeofSendDocument_PT.INSERT;
    end;


    procedure CreateCustomerBlockReason(var CustomerBlockReason_PT: Record "Customer Block Reason"; BlockOrder_P: Boolean; BlockAllocation_P: Boolean; BlockShipment_P: Boolean; CustomerBlock_P: Integer)
    begin
        // beterna SKe 11.07.2019
        // Create Customer Block Reason
        CustomerBlockReason_PT.INIT;
        CustomerBlockReason_PT.Code := LibraryUtility_GC.GenerateRandomCode(CustomerBlockReason_PT.FIELDNO(Code), DATABASE::"Customer Block Reason");
        CustomerBlockReason_PT."Block Order" := BlockOrder_P;
        CustomerBlockReason_PT."Block Allocation" := BlockAllocation_P;
        CustomerBlockReason_PT."Block Shipment" := BlockShipment_P;
        CustomerBlockReason_PT."Customer Block" := CustomerBlock_P; // ,Ship,Invoice,All
        CustomerBlockReason_PT.INSERT;
    end;


    procedure CreateAgent(var Agent_PT: Record Agent)
    begin
        // beterna SKe 05.09.2019
        // Create Agent
        Agent_PT.INIT;
        Agent_PT.Code := LibraryUtility_GC.GenerateRandomCode(Agent_PT.FIELDNO(Code), DATABASE::Agent);
        Agent_PT."Commission %" := 1; // 1%
        // Agent_PT."Commission Code"
        // Agent_PT."Accounting Type"
        // Agent_PT."Assigned No."
        // Agent_PT."G/L Account Commission"
        Agent_PT.INSERT;
    end;

    procedure CreateSalesOrderWithAdvTextItemLine_FN(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    var
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        AdvancedTextMgtHeader_LT: Record "Advanced Text Mgt. Header";
        AdvancedTextMgtLine_LT: Record "Advanced Text Mgt. Line";
        Counter_L: Integer;
        Quantity_L: Decimal;
    begin
        // beterna SKe 23.05.2019
        // Create fashion sales order with a single item sales order line. Item has Adv. Text Mgt lines (textbausteine).
        CreateSalesOrder_FN(SalesHeader_PT, LocationCode_P, FALSE, CustomerCode_P);

        // Delete existing sales line and create new ones for items with adv texts
        SalesLine_LT.RESET;
        SalesLine_LT.SETRANGE("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SETRANGE("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.DELETEALL;

        FOR Counter_L := 1 TO 1 DO BEGIN
            LibraryInventoryFN_GC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            LibraryInventoryFN_GC.CreateAdvTextMgtForItem(Item_LT, AdvancedTextMgtHeader_LT, AdvancedTextMgtLine_LT);
            Quantity_L := 1;
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
        END;
    end;

    procedure GetFirstWhseShipmentForSalesOrder(DocumentNo_P: Code[20]; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";

    begin
        // beterna SKe 20.06.2019
        // Get first Whse Shipment for Sales Order
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FINDFIRST;
        WarehouseShipmentHeader_PT.Get(WarehouseShipmentLine_LT."No.");
    end;

    procedure ShipWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        // beterna SKe 20.06.2019
        // WA buchen
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SETRANGE("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FINDFIRST;

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.GET(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.VALIDATE("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.MODIFY;

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        // Set Quantity To Ship
        WarehouseShipmentLine_LT.RESET;
        WarehouseShipmentLine_LT.SETRANGE("Source Type", DATABASE::"Sales Line");
        WarehouseShipmentLine_LT.SETRANGE("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.AutofillQtyToHandle(WarehouseShipmentLine_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.RUN(WarehouseShipmentLine_LT);  // FN Buchungsfunktion
    end;
}

