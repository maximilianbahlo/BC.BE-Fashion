codeunit 92041 "BET FN IC Drop Shipping"
{
    Subtype = Test;
    TestPermissions = Disabled;

    trigger OnRun()
    begin
    end;

    var
        Assert: Codeunit Assert;
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibPurchase: Codeunit "BET FN Lib Purchase";
        BETFNLibraryIntercompany: Codeunit "BET FN Library - Intercompany";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        IsInitialized: Boolean;

    [Test]
    procedure CreateICDSDocument()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        ICInboxTransaction: Record "IC Inbox Transaction";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Intercompany] [Drop Shipment]
        // [SCENARIO] Create a sales order to a customer, connected by drop shipment to a purchase order which generates an ic sales order in another company
        // [SCENARIO] Due to master data complexity there will be no company change throughout this test case (like the default ic tests)

        // [GIVEN] FN Test Setup, IC Partner, Locations, Customer
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2);
        InitializeICDS(ICPartner."Vendor No.", Location);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // [WHEN] Create sales order and release
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SetSalesPricesInSalesLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        // [THEN] Drop Ship purchase order and ic sales order must exist
        CheckAssocDocuments(SalesHeader);
    end;

    [Test]
    procedure CreateAndModifyICDSDocument()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        Location: Record Location;
        ICInboxTransaction: Record "IC Inbox Transaction";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // [FEATURE] [Sales] [Intercompany] [Drop Shipment]
        // [SCENARIO] Create documents, modify and sync.
        // [SCENARIO] Due to master data complexity there will be no company change throughout this test case (like the default ic tests)

        // [GIVEN] FN Test Setup, IC Partner, Locations, Customer, Sales Order
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2);
        InitializeICDS(ICPartner."Vendor No.", Location);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SetSalesPricesInSalesLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        // [WHEN] Modify sales order and release
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        ModifySalesOrderLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        // [THEN] Drop Ship purchase order and ic sales order must be up to date
        CheckAssocDocuments(SalesHeader);
    end;

    [Test]
    procedure CreateAndDeleteICDSDocument()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        DeletedSalesHeader: Record "Sales Header";
        Location: Record Location;
        ICInboxTransaction: Record "IC Inbox Transaction";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        DeleteErr: Label 'The document could not be deleted.';
    begin
        // [FEATURE] [Sales] [Intercompany] [Drop Shipment]
        // [SCENARIO] Create documents, delete and sync.
        // [SCENARIO] Due to master data complexity there will be no company change throughout this test case (like the default ic tests)

        // [GIVEN] FN Test Setup, IC Partner, Locations, Customer, Sales Order
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2);
        InitializeICDS(ICPartner."Vendor No.", Location);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SetSalesPricesInSalesLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        // [WHEN] Reopen, cancel quantities and delete
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        LibrarySales.ReopenSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        CancelSalesOrderLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        DeletedSalesHeader := SalesHeader;
        SalesHeader.Delete(true);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] sales order must be gone
        if SalesHeader2.Get(SalesHeader2."Document Type"::Order, DeletedSalesHeader."BET FN ICDS Sales Doc. No.") then
            Error(DeleteErr);
    end;

    [Test]
    procedure CreateICDSDocumentAndPostShipment()
    var
        ICPartner: Record "IC Partner";
        ICPartner2: Record "IC Partner";
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        Location2: Record Location;
        ICInboxTransaction: Record "IC Inbox Transaction";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        // [FEATURE] [Sales] [Intercompany] [Drop Shipment] [Whse. Shipment]
        // [SCENARIO] Create documents, allocate, create and post whse. shipment
        // [SCENARIO] Due to master data complexity there will be no company change throughout this test case (like the default ic tests)

        // [GIVEN] FN Test Setup, IC Partner, Locations, Customer, Create sales order and release
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        CreateICPartners(ICPartner, ICPartner2);
        InitializeICDS(ICPartner."Vendor No.", Location);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);

        // Create central warehouse location that will be used for SalesHeader2
        LibraryWarehouse.CreateLocationWMS(Location2, false, false, false, false, true);
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Central Warehouse Whole Sale" := Location2.Code;
        BETFNFashionSetup.Modify();

        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        SetSalesPricesInSalesLines(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner2.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [WHEN] Allocate, Create and Post Whse. Shipment, Process IC-Inbox-Transaction
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader."BET FN ICDS Sales Doc. No.");
        CreateInventory(SalesHeader2);
        BETFNPickingProposalMgt.CreatePickingPropFromSalesOrder(SalesHeader2, false, true, false);
        PostWhseShipmentLine(SalesHeader2);

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartner.Code);
        FindICInboxTransaction(ICInboxTransaction);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");  // Refresh

        // [THEN] All documents should be shipped
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindSet(false);
        repeat
            SalesLine.TestField("Quantity Shipped", SalesLine.Quantity);
            PurchaseLine.Get(PurchaseLine."Document Type"::Order, SalesLine."Purchase Order No.", SalesLine."Purch. Order Line No.");
            PurchaseLine.TestField("Quantity Received", PurchaseLine.Quantity);

            SalesLine2.Get(SalesLine2."Document Type"::Order, PurchaseLine."BET FN Intercompany Dest No", PurchaseLine."BET FN Intercompany Dest Ln No");
            SalesLine2.TestField("Quantity Shipped", SalesLine2.Quantity);
        until SalesLine.Next() = 0;
    end;


    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
    begin
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // No Series
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate(Allocations, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();

        IsInitialized := true;
        Commit();
    end;

    local procedure InitializeICDS(VendorNo: Code[20]; var Location: Record Location)
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNOrderType: Record "BET FN Order Type";
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        Location."BET FN IC Drop Shipping" := true;
        Location.Modify();

        BETFNLibPurchase.CreateOrderType(BETFNOrderType, false, false);

        BETFNIntercompanySetup.Get();
        BETFNIntercompanySetup."Use Fashion IC" := true;
        BETFNIntercompanySetup."Post Whse. Receipts" := true;
        BETFNIntercompanySetup."IC Drop Shipping" := true;
        BETFNIntercompanySetup."Vendor No" := VendorNo;
        BETFNIntercompanySetup."Order Type Variable" := BETFNOrderType.Code;
        BETFNIntercompanySetup."Price Calc. Options" := BETFNIntercompanySetup."Price Calc. Options"::Reduction;
        BETFNIntercompanySetup.Reduction := 30;  // for example
        BETFNIntercompanySetup.Modify();

        BETFNOrderType.Init();
        BETFNOrderType.Code := CopyStr(BETFNIntercompanySetup."Order Type Variable", 1, 10);
        BETFNOrderType.Type := BETFNOrderType.Type::Sale;
        BETFNOrderType.Insert();

        ICInboxTransaction.Reset();
        ICInboxTransaction.DeleteAll();
    end;

    local procedure CreateICPartners(var ICPartner: Record "IC Partner"; var ICPartner2: Record "IC Partner")
    var
        OwnICPartner: Code[20];
        ExtICPartner: Code[20];
        CustomerNo: Code[20];
        VendorNo: Code[20];
    begin
        OwnICPartner := BETFNLibraryIntercompany.CreateICPartner();
        ExtICPartner := BETFNLibraryIntercompany.CreateICPartner();
        ICPartner.Get(OwnICPartner);
        ICPartner2.Get(ExtICPartner);
        CustomerNo := BETFNLibraryIntercompany.CreateCustomer(0, OwnICPartner, '');
        VendorNo := BETFNLibraryIntercompany.CreateVendor(0, ExtICPartner, '');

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

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction")
    begin
        ICInboxTransaction.Reset();
        ICInboxTransaction.FindLast();  // Only one should exist
    end;

    local procedure SetSalesPricesInSalesLines(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true) then
            repeat
                SalesLine.Validate("Unit Price", 100);  // for example
                SalesLine.Modify();
            until SalesLine.Next() = 0;
    end;

    local procedure CreateInventory(SalesHeader: Record "Sales Header")
    var
        Bin: Record Bin;
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ItemJournalTemplate: Record "Item Journal Template";
        SalesLine: Record "Sales Line";
        ItemJournalTemplateType: Enum "Item Journal Template Type";
        ItemLedgerEntryType: Enum "Item Ledger Entry Type";
    begin
        LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
        LibraryInventory.CreateItemJournalTemplateByType(ItemJournalTemplate, ItemJournalTemplateType::Item);
        LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("Outstanding Quantity", '<>%1', 0);
        SalesLine.FindSet(false);
        repeat
            LibraryInventory.CreateItemJournalLine(ItemJournalLine, ItemJournalTemplate.Name, ItemJournalBatch.Name, ItemLedgerEntryType::"Positive Adjmt.", SalesLine."No.", SalesLine.Quantity);
            ItemJournalLine.Validate("Variant Code", SalesLine."Variant Code");
            ItemJournalLine.Validate("Location Code", SalesLine."Location Code");
            ItemJournalLine.Validate("Unit Cost", 10);  // for example
            ItemJournalLine.Validate("Bin Code", Bin.Code); // SKe
            ItemJournalLine.Modify();
        until SalesLine.Next() = 0;
        LibraryInventory.PostItemJournalBatch(ItemJournalBatch);
    end;

    local procedure PostWhseShipmentLine(SalesHeader: Record "Sales Header")
    var
        ShippingAgent: Record "Shipping Agent";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
    begin
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseShipmentHeader.FindFirst();
        LibraryInventory.CreateShippingAgent(ShippingAgent);
        WarehouseShipmentHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        WarehouseShipmentHeader.Modify();
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.AutofillQtyToHandle(WarehouseShipmentLine);

        BETFNWarehousePostShpt.SetSuppressCommit(true);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);
    end;

    local procedure ModifySalesOrderLines(SalesHeader: Record "Sales Header")
    var
        Item: Record Item;
        SalesLine: Record "Sales Line";
        ItemVariant: Record "Item Variant";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindFirst();
        SalesLine.Validate(Quantity, 0);
        SalesLine.Modify();

        BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
#pragma warning disable AL0603
        BETFNLibrarySales.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(10), LibraryRandom.RandInt(100));
#pragma warning restore AL0603
    end;

    local procedure CancelSalesOrderLines(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindSet(true);
        repeat
            SalesLine.Validate(Quantity, 0);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    local procedure CheckAssocDocuments(SalesHeader: Record "Sales Header")
    var
        SalesHeader2: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        LocationMsg: Label 'The shipment location can not be the ic drop shipping location.';
        TargetSalesPrice: Decimal;
        DirectUnitCost: Decimal;
    begin
        SalesHeader.TestField("BET FN IC Drop Shipping");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.FindSet(false);
        repeat
            PurchaseLine.Get(PurchaseLine."Document Type"::Order, SalesLine."Purchase Order No.", SalesLine."Purch. Order Line No.");
            PurchaseLine.TestField("No.", SalesLine."No.");
            PurchaseLine.TestField("Variant Code", SalesLine."Variant Code");
            PurchaseLine.TestField("Location Code", SalesLine."Location Code");
            PurchaseLine.TestField(Quantity, SalesLine.Quantity);

            BETFNIntercompanySetup.Get();
            if BETFNIntercompanySetup."Price Calc. Options" = BETFNIntercompanySetup."Price Calc. Options"::Reduction then begin
                BETFNIntercompanySetup.TestField(Reduction);
                if SalesLine.Quantity <> 0 then begin
                    TargetSalesPrice := SalesLine."Line Amount" / Abs(SalesLine.Quantity);
                    DirectUnitCost := Round(TargetSalesPrice - (TargetSalesPrice / 100 * BETFNIntercompanySetup.Reduction), 0.01);
                    PurchaseLine.TestField("Direct Unit Cost", DirectUnitCost);
                end;
            end;

            SalesLine2.Get(SalesLine2."Document Type"::Order, PurchaseLine."BET FN Intercompany Dest No", PurchaseLine."BET FN Intercompany Dest Ln No");
            SalesLine2.TestField("No.", SalesLine."No.");
            SalesLine2.TestField("Variant Code", SalesLine."Variant Code");
            SalesLine2.TestField(Quantity, SalesLine.Quantity);
            Assert.AreNotEqual(SalesLine2."Location Code", SalesLine."Location Code", LocationMsg);

            SalesHeader2.Get(SalesLine2."Document Type", SalesLine2."Document No.");
            SalesHeader2.TestField("BET FN ICDS Sales Doc. No.", SalesHeader."No.");
        until SalesLine.Next() = 0;
    end;

    [ConfirmHandler]
    procedure GeneralConfirmHandler(Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;
}