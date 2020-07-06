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
        LibraryRandom_GC: Codeunit "Library - Random";

    procedure CreateSalesOrder_FN(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; UseBins_P: Boolean; CustomerCode_P: Code[20])
    var
        Bin_LT: Record Bin;
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        OrderType_LT: Record "Order Type";
        SalesLine_LT: Record "Sales Line";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibrarySales_LC: Codeunit "Library - Sales";
        Quantity_L: Decimal;
        Counter_L: Integer;
    begin
        // beterna SKe 23.05.2019
        // Create Fashion Sales Order
        IF CustomerCode_P = '' THEN
            CustomerCode_P := LibrarySales_LC.CreateCustomerNo();

        SalesHeader_PT.SetHideValidationDialog(true);
        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::Order, CustomerCode_P);
        CreateOrderType_FN(OrderType_LT, TRUE);
        SalesHeader_PT."Order Type (variable)" := OrderType_LT.Code;
        SalesHeader_PT.Validate("Location Code", LocationCode_P);

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.Get();
            SalesHeader_PT.Validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;
        SalesHeader_PT.Modify();

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_LC.RandInt(100);
            IF UseBins_P THEN BEGIN
                // Create new bin
                LibraryWarehouse_GC.CreateBin(Bin_LT, LocationCode_P, LibraryUtility_GC.GenerateGUID(), '', '');
                // Post positive adjustment
                LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, Item_LT."No.", LocationCode_P, Bin_LT.Code, Quantity_L);
                ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                ItemJournalLine_LT.Validate("Bin Code", Bin_LT.Code);
                ItemJournalLine_LT.Validate("Valuation Price", 1);
                ItemJournalLine_LT.Modify();
                CODEUNIT.RUN(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);
            END;
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
        END;
    end;

    procedure CreateSalesReturnOrder_FN(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    var
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        ReturnReason_LT: Record "Return Reason";
        SalesLine_LT: Record "Sales Line";
        LibraryERM_LC: Codeunit "Library - ERM";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibrarySales_LC: Codeunit "Library - Sales";
        Counter_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // Create Fashion Sales Return Order
        IF CustomerCode_P = '' THEN
            CustomerCode_P := LibrarySales_LC.CreateCustomerNo();

        SalesHeader_PT.SetHideValidationDialog(true);
        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Return Order", LibrarySales_LC.CreateCustomerNo());
        SalesHeader_PT.Validate("Location Code", LocationCode_P);

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.Get();
            SalesHeader_PT.Validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;

        SalesHeader_PT.Modify();

        LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);

        FOR Counter_L := 1 TO 1 + LibraryRandom_LC.RandInt(8) DO BEGIN
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, LibraryRandom_LC.RandInt(100), 0);
            SalesLine_LT.Validate("Return Reason Code", ReturnReason_LT.Code);
            SalesLine_LT.Modify();
        END;
    end;


    procedure CreateSalesReturnOrderForSalesOrder_FN(var SalesHeader_PT: Record "Sales Header"; SalesOrderHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
        ReturnReason_LT: Record "Return Reason";
        SalesLine_LT: Record "Sales Line";
        SalesLineOrder_LT: Record "Sales Line";
        LibraryERM_LC: Codeunit "Library - ERM";
        LibrarySales_LC: Codeunit "Library - Sales";
    begin
        // beterna SKe 19.09.2019
        // Create fashion sales return order for existing sales order
        SalesHeader_PT.SetHideValidationDialog(true);
        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Return Order", SalesOrderHeader_PT."Sell-to Customer No.");
        SalesHeader_PT.Validate("Location Code", SalesOrderHeader_PT."Location Code");

        // Use retail customer price group
        IF SalesHeader_PT."Customer Price Group" = '' THEN BEGIN
            FashionSetup_LT.Get();
            SalesHeader_PT.Validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        END;
        SalesHeader_PT.Modify();

        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);
        SalesLineOrder_LT.Reset();
        SalesLineOrder_LT.SetRange("Document Type", SalesOrderHeader_PT."Document Type");
        SalesLineOrder_LT.SetRange("Document No.", SalesOrderHeader_PT."No.");
        SalesLineOrder_LT.FindSet();
        REPEAT
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, SalesLineOrder_LT."No.", SalesLineOrder_LT."Variant Code", SalesLineOrder_LT.Quantity, 0);
            SalesLine_LT.Validate("Return Reason Code", ReturnReason_LT.Code);
            SalesLine_LT.Modify();
        UNTIL SalesLineOrder_LT.Next() = 0;
    end;

    procedure CreateSalesLine_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; Type: Option; No: Code[20]; VariantCode: Code[10]; Quantity: Decimal; UnitPrice_P: Decimal)
    var
        LibrarySales_LC: Codeunit "Library - Sales";
    begin
        // beterna SKe 23.05.2019
        // Create Fashion Sales Order Line
        LibrarySales_LC.CreateSalesLineWithShipmentDate(SalesLine, SalesHeader, Type, No, SalesHeader."Shipment Date", Quantity);
        SalesLine.Validate("Variant Code", VariantCode);
        IF UnitPrice_P <> 0 THEN
            SalesLine.Validate("Unit Price", UnitPrice_P);
        SalesLine.Modify();
    end;


    procedure CreateWarehouseShipmentHeader_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LocationCode: Code[10])
    var
        Bin: Record Bin;
    begin
        // beterna SKe 13.06.2019
        // Create Warehouse Shipment
        LibraryWarehouse_GC.CreateWarehouseShipmentHeader(WarehouseShipmentHeader);
        WarehouseShipmentHeader.Validate("Location Code", LocationCode);
        LibraryWarehouse_GC.FindBin(Bin, LocationCode, '', 2);
        WarehouseShipmentHeader.Validate("Bin Code", Bin.Code);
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
        OrderType_PT.Init();
        OrderType_PT.Code := LibraryUtility_GC.GenerateRandomCode(OrderType_PT.FIELDNO(Code), DATABASE::"Order Type");
        OrderType_PT.Type := OrderType_PT.Type::Sale;
        OrderType_PT.Insert();

        // Update FN Setup
        IF UpdateFashionSetup_P THEN BEGIN
            FashionSetup_LT.Get();
            FashionSetup_LT."Sales Preorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT."Sales Reorder Order Type" := OrderType_PT.Code;
            FashionSetup_LT.Modify();
        END;
    end;


    procedure CreateTypeOfSendDocument_FN(var TypeofSendDocument_PT: Record "Type of Send Document"; Type_P: Option Invoice,"Cr.Memo"; InPackage_P: Boolean; Letter_P: Boolean; EMail_P: Boolean; EDI_P: Boolean)
    begin
        // beterna SKe 24.06.2019
        // Create Type of Send Document for Customer
        TypeofSendDocument_PT.Init();
        TypeofSendDocument_PT.Code := LibraryUtility_GC.GenerateRandomCode(TypeofSendDocument_PT.FIELDNO(Code), DATABASE::"Type of Send Document");
        TypeofSendDocument_PT.Type := Type_P;
        TypeofSendDocument_PT."In Package" := InPackage_P;
        TypeofSendDocument_PT.Letter := Letter_P;
        TypeofSendDocument_PT."E-Mail" := EMail_P;
        TypeofSendDocument_PT.EDI := EDI_P;
        TypeofSendDocument_PT.Insert();
    end;


    procedure CreateCustomerBlockReason(var CustomerBlockReason_PT: Record "Customer Block Reason"; BlockOrder_P: Boolean; BlockAllocation_P: Boolean; BlockShipment_P: Boolean; CustomerBlock_P: Integer)
    begin
        // beterna SKe 11.07.2019
        // Create Customer Block Reason
        CustomerBlockReason_PT.Init();
        CustomerBlockReason_PT.Code := LibraryUtility_GC.GenerateRandomCode(CustomerBlockReason_PT.FIELDNO(Code), DATABASE::"Customer Block Reason");
        CustomerBlockReason_PT."Block Order" := BlockOrder_P;
        CustomerBlockReason_PT."Block Allocation" := BlockAllocation_P;
        CustomerBlockReason_PT."Block Shipment" := BlockShipment_P;
        CustomerBlockReason_PT."Customer Block" := CustomerBlock_P; // ,Ship,Invoice,All
        CustomerBlockReason_PT.Insert();
    end;


    procedure CreateAgent(var Agent_PT: Record Agent)
    begin
        // beterna SKe 05.09.2019
        // Create Agent
        Agent_PT.Init();
        Agent_PT.Code := LibraryUtility_GC.GenerateRandomCode(Agent_PT.FIELDNO(Code), DATABASE::Agent);
        Agent_PT."Commission %" := 1; // 1%
        // Agent_PT."Commission Code"
        // Agent_PT."Accounting Type"
        // Agent_PT."Assigned No."
        // Agent_PT."G/L Account Commission"
        Agent_PT.Insert();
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
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.DeleteAll();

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
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.FindFirst();
        WarehouseShipmentHeader_PT.Get(WarehouseShipmentLine_LT."No.");
    end;

    procedure ShipWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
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
        IF LineNo_P > 0 THEN
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindFirst();

        // FN Pflichtfelder (Shipping Agent) füllen und Freigeben vor Buchung
        LibraryInventory_GC.CreateShippingAgent(ShippingAgent_LT);
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.Validate("Shipping Agent Code", ShippingAgent_LT.Code);
        WarehouseShipmentHeader_LT.Modify();

        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.RUN(WarehouseShipmentLine_LT);  // FN Buchungsfunktion
    end;

    procedure CreateSalesOrderTransferCustomer_FN(var SalesHeader_PT: Record "Sales Header"; TransfWithInvoiceCrMemo_P: Boolean; UseBins_P: Boolean)
    var
        Bin_LT: Record Bin;
        Customer_LT: Record Customer;
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Location2_LT: Record Location;
        OrderType_LT: Record "Order Type";
        SalesLine_LT: Record "Sales Line";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibrarySales_LC: Codeunit "Library - Sales";
        Quantity_L: Decimal;
        Counter_L: Integer;
    begin
        // beterna SKe 03.06.2019
        // CreateFashion Sales Order for Transfer Customer
        // Create two locations
        // Transfer-to
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, false);
        // Transfer-from  -> require Shipment
        if UseBins_P then
            LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, true, false, false, true, true)
        else
            LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, false, false, false, false, true);

        // Create customer with transfer location code
        Customer_LT.Get(LibrarySales_LC.CreateCustomerNo());
        Customer_LT."Transfer Customer" := true;
        Customer_LT."Transfer Cust. Location Code" := Location_LT.Code;
        Customer_LT.Modify();

        // Set "Transfer with Invoice/Cr. Memo"
        if TransfWithInvoiceCrMemo_P then begin
            Location_LT.Validate("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo());
            Location_LT.Validate("Sell-to Customer No.", Customer_LT."No.");
            Location_LT."Transfer with Invoice/Cr. Memo" := true;
            Location_LT.Modify();
        end;

        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::Order, Customer_LT."No.");
        OrderType_LT.Reset();
        OrderType_LT.SetRange(Type, OrderType_LT.Type::Sale);
        OrderType_LT.SetRange("Check Availability", false);
        CreateOrderType_FN(OrderType_LT, true);
        SalesHeader_PT."Order Type (variable)" := OrderType_LT.Code;
        SalesHeader_PT.Validate("Location Code", Location2_LT.Code);

        // Use retail customer price group
        if SalesHeader_PT."Customer Price Group" = '' then begin
            FashionSetup_LT.Get();
            SalesHeader_PT.Validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        end;
        SalesHeader_PT.Modify();

        for Counter_L := 1 to 1 + LibraryRandom_LC.RandInt(8) do begin
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_LC.RandInt(100);
            // Post positive adjustment
            LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, Item_LT."No.", SalesHeader_PT."Location Code", Bin_LT.Code, Quantity_L);
            ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
            if UseBins_P then begin
                // Create new bin
                LibraryWarehouse_GC.CreateBin(Bin_LT, SalesHeader_PT."Location Code", LibraryUtility_GC.GenerateGUID(), '', '');
                ItemJournalLine_LT.Validate("Bin Code", Bin_LT.Code);
            end;
            ItemJournalLine_LT.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);
            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
        end;
    end;

    procedure CreateSalesReturnOrderForTransferCustomer_FN(var SalesHeader_PT: Record "Sales Header"; TransfWithInvoiceCrMemo_P: Boolean; UseBins_P: Boolean)
    var
        Bin_LT: Record Bin;
        Customer_LT: Record Customer;
        FashionSetup_LT: Record "Fashion Setup";
        Item_LT: Record Item;
        ItemJournalLine_LT: Record "Item Journal Line";
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        Location2_LT: Record Location;
        ReturnReason_LT: Record "Return Reason";
        SalesLine_LT: Record "Sales Line";
        LibraryERM_LC: Codeunit "Library - ERM";
        LibraryInventoryFN_LC: Codeunit "Library - Inventory FN";
        LibraryRandom_LC: Codeunit "Library - Random";
        LibrarySales_LC: Codeunit "Library - Sales";
        Quantity_L: Decimal;
        Counter_L: Integer;
    begin
        // beterna SKe 29.05.2019
        // Create fashion sales return order for transfer customer
        // Create two locations
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, false); // Transfer-from
        if UseBins_P then
            LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, true, false, false, true, false)  // Transfer-to  -> require receive, bin mandatory
        else
            LibraryWarehouse_GC.CreateLocationWMS(Location2_LT, false, false, false, true, false);  // Transfer-to  -> require receive yyy

        // Create customer with transfer location code
        Customer_LT.Get(LibrarySales_LC.CreateCustomerNo());
        Customer_LT."Transfer Customer" := true;
        Customer_LT."Transfer Cust. Location Code" := Location_LT.Code;
        Customer_LT.Modify();

        // Set "Transfer with Invoice/Cr. Memo"
        if TransfWithInvoiceCrMemo_P then begin
            Location_LT.Validate("Buy-from Vendor No.", LibraryPurchase_GC.CreateVendorNo());
            Location_LT.Validate("Sell-to Customer No.", Customer_LT."No.");
            Location_LT."Transfer with Invoice/Cr. Memo" := true;
            Location_LT.Modify();
        end;

        LibrarySales_LC.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Return Order", Customer_LT."No.");
        SalesHeader_PT.Validate("Location Code", Location2_LT.Code);

        // Use retail customer price group
        if SalesHeader_PT."Customer Price Group" = '' then begin
            FashionSetup_LT.Get();
            SalesHeader_PT.Validate("Customer Price Group", FashionSetup_LT."Retail Price Group");
        end;

        SalesHeader_PT.Modify();

        LibraryERM_LC.CreateReturnReasonCode(ReturnReason_LT);

        for Counter_L := 1 to 1 + LibraryRandom_LC.RandInt(8) do begin
            LibraryInventoryFN_LC.CreateItemWithVariant(Item_LT, ItemVariant_LT);
            Quantity_L := LibraryRandom_LC.RandInt(100);
            // Post positive adjustment to transfer customer location code
            LibraryInventory_GC.CreateItemJournalLineInItemTemplate(ItemJournalLine_LT, Item_LT."No.", SalesHeader_PT."Transfer Cust. Location Code", '', Quantity_L);
            ItemJournalLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
            ItemJournalLine_LT.Modify();
            CODEUNIT.Run(CODEUNIT::"Item Jnl.-Post Batch", ItemJournalLine_LT);

            CreateSalesLine_FN(SalesLine_LT, SalesHeader_PT, SalesLine_LT.Type::Item, Item_LT."No.", ItemVariant_LT.Code, Quantity_L, 0);
            SalesLine_LT.Validate("Return Reason Code", ReturnReason_LT.Code);
            if UseBins_P then begin
                LibraryWarehouse_GC.CreateBin(Bin_LT, SalesHeader_PT."Location Code", LibraryUtility_GC.GenerateGUID(), '', '');
                SalesLine_LT."Bin Code" := Bin_LT.Code; // skip validation to hide UI Message
            end;
            SalesLine_LT.Modify();
        end;
    end;

    [Normal]
    procedure SetQtyToShip(SalesHeader_PT: Record "Sales Header"; Qty_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.Validate("Qty. to Ship", Qty_P);
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    [Normal]
    procedure SetReturnQtyToReceive(SalesHeader_PT: Record "Sales Header"; Qty_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.Validate("Return Qty. to Receive", Qty_P);
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    procedure SetPartDeliveryOnSalesOrderLines(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Init "Qty. to Ship" only on the first sales order line
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter("Line No.", '>%1', 10000);
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.Validate("Qty. to Ship", 0);
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;

        SalesLine_LT.SetRange("Line No.", 10000);
        SalesLine_LT.FindFirst();
        repeat
            SalesLine_LT.InitQtyToShip();
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    procedure InitQtyToShipInSalesOrder(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.InitQtyToShip();
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    procedure InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            SalesLine_LT.InitQtyToReceive();
            SalesLine_LT.Modify();
        until SalesLine_LT.Next() = 0;
    end;

    [Normal]
    local procedure AddInventoryForSalesDocument(SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10])
    var
        ItemJournalLine_LT: Record "Item Journal Line";
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.FindSet();
        repeat
            CreateAndPostItemJrnlWithLocationAndCost(
              ItemJournalLine_LT."Entry Type"::"Positive Adjmt.", SalesLine_LT."No.", SalesLine_LT."Variant Code", SalesLine_LT.Quantity,
              LibraryRandom_GC.RandIntInRange(10, 20), LocationCode_P);
        until SalesLine_LT.Next() = 0;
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

}

