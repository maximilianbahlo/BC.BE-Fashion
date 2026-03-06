namespace BeTerna.Fashion.Test.Sales;

using BeTerna.Fashion.Test.Purchase;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Warehouse;
using BeTerna.Fashion.Test.Pricing;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Journal;
using Microsoft.Warehouse.Structure;
using Microsoft.Inventory.Item;
using Microsoft.Sales.Pricing;
using Microsoft.Pricing.PriceList;
using Microsoft.Inventory.Posting;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Request;
using Microsoft.Sales.Customer;
using Microsoft.Inventory.Location;
using Microsoft.Finance.Currency;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Test.FnCore;
using Microsoft.Warehouse.History;
using System.Environment.Configuration;
using Microsoft.Sales.Setup;
using Microsoft.Pricing.Calculation;
using Microsoft.Warehouse.Activity;
/// <summary>
/// This codeunit provides a library for sales related functionality.
/// 
/// [FEATURE] [sales]
/// </summary>
codeunit 92000 SalesScenario
{
    Access = Public;

    var
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPurchase: Codeunit "Library - Purchase";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        InventoryScenario: Codeunit "InventoryScenario";
        LibraryRandom: Codeunit "Library - Random";
        LibraryERM: Codeunit "Library - ERM";
        LibrarySales: Codeunit "Library - Sales";
        WarehouseHelper: Codeunit "WarehouseHelper";
        SalesScenario: Codeunit "SalesScenario";
        SalesFactory: Codeunit "SalesFactory";
        LibPriceList: Codeunit "PriceListFactory";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BinMandatoryRequiredErr: Label 'Location %1 must have Bin Mandatory enabled for PostInventorySalesOrder.', Comment = '%1 = Location Code';

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Create Fashion Sales Order with one line.
    /// </summary>
    procedure CreateSalesOrder_FN(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; UseBins_P: Boolean; CustomerCode_P: Code[20])
    begin
        CreateSalesOrder_FN(SalesHeader, LocationCode, UseBins_P, CustomerCode_P, 1);
    end;

    procedure CreateSingleLineSalesOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; UseBins_P: Boolean; CustomerCode_P: Code[20])
    begin
        CreateSalesOrder_FN(SalesHeader, LocationCode, UseBins_P, CustomerCode_P, 1);
    end;

    /// <summary>
    /// Create Fashion Sales Order.
    /// </summary>
    procedure CreateSalesOrder_FN(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; UseBins_P: Boolean; CustomerCode_P: Code[20]; LineCount: Integer)
    var
        Bin: Record Bin;
        Item: Record Item;
        CustomerPriceGroup: Record "Customer Price Group";
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        BETFNOrderType: Record "BET FN Order Type";
        SalesLine: Record "Sales Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        LibPriceList: Codeunit "PriceListFactory";
        Quantity: Decimal;
        Counter: Integer;
        EffectiveLineCount: Integer;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if CustomerCode_P = '' then
            CustomerCode_P := CreateCustomerNo();

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, CustomerCode_P);

        SalesFactory.CreateOrderType(BETFNOrderType, false, false);
        SalesFactory.SetOrderTypesOnFashionSetup(BETFNOrderType.Code, BETFNOrderType.Code);

        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Validate("Location Code", LocationCode);

        // Use retail customer price group
        if SalesHeader."Customer Price Group" = '' then
            SalesHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        SalesHeader.Modify();

        for Counter := 1 to EffectiveLineCount do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

            LibPriceList.CreateSalesPriceListForItemWithRandomPrices(
                PriceListHeader,
                PriceListLine,
                PriceListHeader."Source Type"::"Customer Price Group",
                BETFNHelpersSetup.GetRetailPriceGroup(),
                Item."No.",
                ItemVariant.Code,
                '',
                Item."Base Unit of Measure"
            );

            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
            if UseBins_P then begin
                // Create new bin
                LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID(), '', '');
                // Post positive adjustment
                LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", LocationCode, Bin.Code, Quantity);
                ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
                ItemJournalLine.Validate("Bin Code", Bin.Code);
                ItemJournalLine.Validate("BET FN Valuation Price", 1);
                ItemJournalLine.Modify();
                Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
            end;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 10);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Create Fashion Sales Return Order with one line.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CustomerCode_P"></param>
    procedure CreateSalesReturnOrder_FN(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSalesReturnOrder_FN(SalesHeader, LocationCode, CustomerCode_P, 1);
    end;

    procedure CreateSingleLineSalesReturnOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSalesReturnOrder_FN(SalesHeader, LocationCode, CustomerCode_P, 1);
    end;

    /// <summary>
    /// Create Fashion Sales Return Order.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CustomerCode_P"></param>
    /// <param name="LineCount"></param>
    procedure CreateSalesReturnOrder_FN(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerCode_P: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ReturnReason: Record "Return Reason";
        CustomerPriceGroup: Record "Customer Price Group";
        SalesLine: Record "Sales Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if CustomerCode_P = '' then
            CustomerCode_P := CreateCustomerNo();

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", CustomerCode_P);
        SalesHeader.Validate("Location Code", LocationCode);

        // Use retail customer price group
        if SalesHeader."Customer Price Group" = '' then begin
            SalesHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        end;

        SalesHeader.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        LibPriceList.CreateSalesPriceListForItemWithRandomPrices(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Item."No.",
            '',
            '',
            ''
        );

        LibraryERM.CreateReturnReasonCode(ReturnReason);

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 10);
#pragma warning restore AL0603
            SalesLine.Validate("Return Reason Code", ReturnReason.Code);
            SalesLine.Modify();
        end;
    end;

    /// <summary>
    /// Create fashion sales return order for existing sales order
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="SalesOrderHeader"></param>
    procedure CreateSalesReturnOrderForSalesOrder_FN(var SalesHeader: Record "Sales Header"; SalesOrderHeader: Record "Sales Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CustomerPriceGroup: Record "Customer Price Group";
        ReturnReason: Record "Return Reason";
        SalesLine: Record "Sales Line";
        SalesLineOrder: Record "Sales Line";
    begin
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", SalesOrderHeader."Sell-to Customer No.");
        SalesHeader.Validate("Location Code", SalesOrderHeader."Location Code");

        // Use retail customer price group
        if SalesHeader."Customer Price Group" = '' then begin
            BETFNFashionSetup.Get();
            SalesHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        end;
        SalesHeader.Modify();

        LibraryERM.CreateReturnReasonCode(ReturnReason);
        SalesLineOrder.Reset();
        SalesLineOrder.SetRange("Document Type", SalesOrderHeader."Document Type");
        SalesLineOrder.SetRange("Document No.", SalesOrderHeader."No.");
        SalesLineOrder.FindSet();
        repeat
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, SalesLineOrder."No.", SalesLineOrder."Variant Code", SalesLineOrder.Quantity, 0);
#pragma warning restore AL0603
            SalesLine.Validate("Return Reason Code", ReturnReason.Code);
            SalesLine.Modify();
        until SalesLineOrder.Next() = 0;
    end;

    /// <summary>
    /// Create Fashion Sales Order Line
    /// </summary>
    procedure CreateSalesLine_FN(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; Type: Option; No: Code[20]; VariantCode: Code[10]; Quantity: Decimal; UnitPrice: Decimal)
    begin
#pragma warning disable AL0603
        LibrarySales.CreateSalesLineWithShipmentDate(SalesLine, SalesHeader, Type, No, SalesHeader."Shipment Date", Quantity);
#pragma warning restore AL0603
        SalesLine.Validate("Unit Price", UnitPrice);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Modify();
    end;

    /// <summary>
    /// Create Warehouse Shipment
    /// </summary>
    /// <param name="WarehouseShipmentHeader"></param>
    /// <param name="LocationCode"></param>
    procedure CreateWarehouseShipmentHeader_FN(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; LocationCode: Code[10])
    var
        Bin: Record Bin;
    begin
        LibraryWarehouse.CreateWarehouseShipmentHeader(WarehouseShipmentHeader);
        WarehouseShipmentHeader.Validate("Location Code", LocationCode);
        LibraryWarehouse.FindBin(Bin, LocationCode, '', 2);
        WarehouseShipmentHeader.Validate("Bin Code", Bin.Code);
        WarehouseShipmentHeader.Modify(true);
    end;

    procedure GetSourceDocumentOutbound_FN(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SalesHeader: Record "Sales Header")
    var
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
    begin
        LibraryVariableStorage.Enqueue(Database::"Sales Line");
        LibraryVariableStorage.Enqueue(SalesHeader."Document Type");
        LibraryVariableStorage.Enqueue(SalesHeader."No.");
        GetSourceDocOutbound.GetSingleOutboundDoc(WarehouseShipmentHeader);
    end;

    /// <summary>
    /// Create Type of Send Document for Customer
    /// </summary>
    procedure CreateTypeOfSendDocument_FN(var BETFNTypeofSendDocument: Record "BET FN Type Of Send Document"; Type: Option Invoice,"Cr.Memo"; InPackage: Boolean; Letter: Boolean; EMail: Boolean; EDI: Boolean)
    begin
        SalesFactory.CreateTypeOfSendDocument_FN(BETFNTypeofSendDocument, Type, InPackage, Letter, EMail, EDI);
    end;

    /// <summary>
    /// Create Customer Block Reason
    /// </summary>
    procedure CreateCustomerBlockReason(var BETFNCustomerBlockReason: Record "BET FN Customer Block Reason"; BlockOrder: Boolean; BlockAllocation_P: Boolean; BlockShipment_P: Boolean; CustomerBlock_P: Integer)
    begin
        SalesFactory.CreateCustomerBlockReason(BETFNCustomerBlockReason, BlockOrder, BlockAllocation_P, BlockShipment_P, CustomerBlock_P);
    end;

    /// <summary>
    /// Create Agent
    /// </summary>
    /// <param name="BETFNAgent"></param>
    procedure CreateAgent(var BETFNAgent: Record "BET FN Agent")
    begin
        SalesFactory.CreateAgent(BETFNAgent);
    end;

    /// <summary>
    /// Create commission
    /// </summary>
    /// <param name="BETFNCommission"></param>
    procedure CreateCommission(var BETFNCommission: Record "BET FN Commission")
    begin
        SalesFactory.CreateCommission(BETFNCommission);
    end;

    /// <summary>
    /// Create fashion sales order with a single item sales order line. Item has Adv. Text Mgt lines (textbausteine).
    /// </summary>
    procedure CreateSalesOrderWithAdvTextItemLine_FN(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerCode_P: Code[20])
    var
        ItemVariant: Record "Item Variant";
        Item: Record Item;
        SalesLine: Record "Sales Line";
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln";
        Counter: Integer;
        Quantity: Decimal;
    begin
        CreateSalesOrder_FN(SalesHeader, LocationCode, false, CustomerCode_P);

        // Delete existing sales line and create new ones for items with adv texts
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.DeleteAll();

        for Counter := 1 to 1 do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
            InventoryScenario.CreateAdvTextMgtForItem(Item, BETFNAdvancedTextMgtHdr, BETFNAdvancedTextMgtLn);
            Quantity := 1;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Get first Whse Shipment for Sales Order
    /// </summary>
    procedure GetFirstWhseShipmentForSalesOrder(DocumentNo: Code[20]; var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";

    begin
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.FindFirst();
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
    end;

    /// <summary>
    /// CreateFashion Sales Order for Transfer Customer
    /// </summary>
    procedure CreateSalesOrderTransferCustomer_FN(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; var TransferFromLocation: Record "Location")
    begin
        CreateSalesOrderTransferCustomer_FN(SalesHeader, TransfWithInvoiceCrMemo, TransferFromLocation, 1);
    end;

    procedure CreateSingleLineTransferCustomerSalesOrder(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; var TransferFromLocation: Record "Location")
    begin
        CreateSalesOrderTransferCustomer_FN(SalesHeader, TransfWithInvoiceCrMemo, TransferFromLocation, 1);
    end;

    /// <summary>
    /// CreateFashion Sales Order for Transfer Customer
    /// </summary>
    procedure CreateSalesOrderTransferCustomer_FN(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; var TransferFromLocation: Record "Location"; LineCount: Integer)
    var
        Bin: Record Bin;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        BETFNOrderType: Record "BET FN Order Type";
        SalesLine: Record "Sales Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        SalesFactory: Codeunit "SalesFactory";
        Quantity: Decimal;
        Counter: Integer;
        EffectiveLineCount: Integer;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        // Create two locations
        // Transfer-to
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        // Transfer-from  -> require Shipment

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Create customer with transfer location code
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer."BET FN Transfer Customer" := true;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // Set "Transfer with Invoice/Cr. Memo"
        if TransfWithInvoiceCrMemo then begin
            Location.Validate("BET FN Buying From Vendor No", PurchaseScenario.CreateVendorNo());
            Location.Validate("BET FN Sell To Customer No", Customer."No.");
            Location."BET FN Trans With Inv Cr Memo" := true;
            Location.Modify();
        end;

        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, Customer."No.");

        SalesFactory.CreateOrderType(BETFNOrderType, false, false);
        SalesFactory.SetOrderTypesOnFashionSetup(BETFNOrderType.Code, BETFNOrderType.Code);

        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader.Validate("Location Code", TransferFromLocation.Code);

        // Use retail customer price group
        if SalesHeader."Customer Price Group" = '' then
            SalesHeader.Validate("Customer Price Group", BETFNHelpersSetup.getRetailPriceGroup());
        SalesHeader.Modify();

        for Counter := 1 to EffectiveLineCount do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

            LibPriceList.CreateSalesPriceListForItem(
                PriceListHeader,
                PriceListLine,
                PriceListHeader."Source Type"::"Customer Price Group",
                BETFNHelpersSetup.GetRetailPriceGroup(),
                Item."No.",
                '',
                '',
                '',
                LibraryRandom.RandDecInRange(71, 100, 2),
                LibraryRandom.RandDecInRange(71, 100, 2)
            );

            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
            if (TransferFromLocation."Directed Put-away and Pick") then
                WarehouseHelper.UpdateInventoryOnLocationWithDirectedPutAwayAndPick(Item."No.", ItemVariant.Code, SalesHeader."Location Code", Quantity, false)
            else begin
                // Post positive adjustment
                LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", SalesHeader."Location Code", Bin.Code, Quantity);
                ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
                if (TransferFromLocation."Bin Mandatory") then begin
                    // Create new bin
                    LibraryWarehouse.CreateBin(Bin, SalesHeader."Location Code", LibraryUtility.GenerateGUID(), '', '');
                    ItemJournalLine.Validate("Bin Code", Bin.Code);
                end;
                ItemJournalLine.Modify();
                Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
            end;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Create fashion sales return order for transfer customer
    /// </summary>
    procedure CreateSalesReturnOrderForTransferCustomer_FN(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; UseBins_P: Boolean)
    begin
        CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader, TransfWithInvoiceCrMemo, UseBins_P, 1);
    end;

    procedure CreateSingleLineTransferCustomerSalesReturnOrder(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; UseBins_P: Boolean)
    begin
        CreateSalesReturnOrderForTransferCustomer_FN(SalesHeader, TransfWithInvoiceCrMemo, UseBins_P, 1);
    end;

    /// <summary>
    /// Create fashion sales return order for transfer customer
    /// </summary>
    procedure CreateSalesReturnOrderForTransferCustomer_FN(var SalesHeader: Record "Sales Header"; TransfWithInvoiceCrMemo: Boolean; UseBins_P: Boolean; LineCount: Integer)
    var
        Bin: Record Bin;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        Location2: Record Location;
        ReturnReason: Record "Return Reason";
        SalesLine: Record "Sales Line";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        Quantity: Decimal;
        Counter: Integer;
        EffectiveLineCount: Integer;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Create two locations
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false); // Transfer-from
        if UseBins_P then
            LibraryWarehouse.CreateLocationWMS(Location2, true, false, false, true, false)  // Transfer-to  -> require receive, bin mandatory
        else
            LibraryWarehouse.CreateLocationWMS(Location2, false, false, false, true, false);  // Transfer-to  -> require receive yyy

        // Create customer with transfer location code
        Customer.Get(SalesScenario.CreateCustomerNo());
        Customer."BET FN Transfer Customer" := true;
        Customer."BET FN Transfer Cust Loc Code" := Location.Code;
        Customer.Modify();

        // Set "Transfer with Invoice/Cr. Memo"
        if TransfWithInvoiceCrMemo then begin
            Location.Validate("BET FN Buying From Vendor No", PurchaseScenario.CreateVendorNo());
            Location.Validate("BET FN Sell To Customer No", Customer."No.");
            Location."BET FN Trans With Inv Cr Memo" := true;
            Location.Modify();
        end;

        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", Customer."No.");
        SalesHeader.Validate("Location Code", Location2.Code);

        // Use retail customer price group
        if SalesHeader."Customer Price Group" = '' then begin
            SalesHeader.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());
        end;
        SalesHeader.Modify();

        LibraryERM.CreateReturnReasonCode(ReturnReason);

        for Counter := 1 to EffectiveLineCount do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

            LibPriceList.CreateSalesPriceListForItem(
                PriceListHeader,
                PriceListLine,
                PriceListHeader."Source Type"::"Customer Price Group",
                BETFNHelpersSetup.GetRetailPriceGroup(),
                Item."No.",
                '',
                '',
                '',
                LibraryRandom.RandDecInRange(71, 100, 2),
                LibraryRandom.RandDecInRange(71, 100, 2)
            );

            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
            // Post positive adjustment to transfer customer location code
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", SalesHeader."BET FN Transfer Cust Loc Code", '', Quantity);
            ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
            ItemJournalLine.Modify();
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);

#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
            SalesLine.Validate("Return Reason Code", ReturnReason.Code);
            if UseBins_P then begin
                LibraryWarehouse.CreateBin(Bin, SalesHeader."Location Code", LibraryUtility.GenerateGUID(), '', '');
                SalesLine."Bin Code" := Bin.Code; // skip validation to hide UI Message
            end;
            SalesLine.Modify();
        end;
    end;

    procedure SetQtyToShip(SalesHeader: Record "Sales Header"; Qty: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Qty. to Ship", Qty);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    procedure SetReturnQtyToReceive(SalesHeader: Record "Sales Header"; Qty: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Return Qty. to Receive", Qty);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    /// <summary>
    /// Init "Qty. to Ship" only on the first sales order line
    /// </summary>
    procedure SetPartDeliveryOnSalesOrderLines(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Line No.", '>%1', 10000);
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Qty. to Ship", 0);
            SalesLine.Modify();
        until SalesLine.Next() = 0;

        SalesLine.SetRange("Line No.", 10000);
        SalesLine.FindFirst();
        repeat
            SalesLine.InitQtyToShip();
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    procedure InitQtyToShipInSalesOrder(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.InitQtyToShip();
#pragma warning disable AA0214
            SalesLine.Modify();
#pragma warning restore AA0214
        until SalesLine.Next() = 0;
    end;

    procedure InitReturnQtyToReceiveInSalesReturnOrder(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.InitQtyToReceive();
#pragma warning disable AA0214
            SalesLine.Modify();
#pragma warning restore AA0214
        until SalesLine.Next() = 0;
    end;

    procedure CreateCurrency(): Code[10]
    var
        Currency: Record Currency;
    begin
        LibraryERM.CreateCurrency(Currency);
        LibraryERM.SetCurrencyGainLossAccounts(Currency);
        Currency.Validate("Residual Gains Account", Currency."Realized Gains Acc.");
        Currency.Validate("Residual Losses Account", Currency."Realized Losses Acc.");
        Currency.Modify(true);
        LibraryERM.CreateRandomExchangeRate(Currency.Code);
        exit(Currency.Code);
    end;

    procedure CreateShipToAddress(CountryCode: Code[10]; CustNo: Code[20]): Code[10]
    var
        ShipToAddress: Record "Ship-to Address";
    begin
        ShipToAddress.Init();
        ShipToAddress."Customer No." := CustNo;
        ShipToAddress.Code := LibraryUtility.GenerateRandomCode(ShipToAddress.FieldNo(Code), Database::"Ship-to Address");
        ShipToAddress."Country/Region Code" := CountryCode;
        ShipToAddress.Insert();
        exit(ShipToAddress.Code);
    end;

    /// <summary>
    /// Create a sales order with a ship-to address.
    /// </summary>
    procedure CreateSalesOrderWithShipToAddress(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerCode: Code[20])
    begin
        CreateSalesOrder_FN(SalesHeader, LocationCode, false, CustomerCode);
        SalesHeader.Validate("Ship-to Code", CreateShipToAddress(SalesHeader."Sell-to Country/Region Code", SalesHeader."Sell-to Customer No."));
        SalesHeader.Modify();
    end;

    /// <summary>
    /// Add "Drop Shipment" to all sales lines.
    /// </summary>
    /// <param name="SalesHeader"></param>
    procedure CreateDropShipmentSalesLines(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();
        repeat
            SalesLine.Validate("Drop Shipment", true);
            SalesLine.Modify();
        until SalesLine.Next() = 0;
    end;

    /// <summary>
    /// Create drop shipment purchase order
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="SalesHeader"></param>
    procedure CreateDropShipmentPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; VendorNo: Code[20])
    begin
        if VendorNo = '' then
            VendorNo := PurchaseScenario.CreateVendorNo();

        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, VendorNo);
        PurchaseHeader.Validate("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        PurchaseHeader.Validate("Ship-to Code", SalesHeader."Ship-to Code");
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Modify(true);

        LibraryPurchase.GetDropShipment(PurchaseHeader);
    end;

    /// <summary>
    /// Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", WarehouseShipmentLine.Quantity);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
    end;


    /// <summary>
    /// Set qty to ship to zero for all warehouse shipment lines
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    procedure ClearQtyToShipInWarehouseDocument(DocumentNo: Code[20])
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", 0);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
    end;

    /// <summary>
    /// Create Fashion Sales Credit Memo.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    /// <param name="LocationCode_P"></param>
    /// <param name="CustomerCode_P"></param>
    procedure CreateSalesCreditMemo(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSingleLineSalesCreditMemo(SalesHeader_PT, LocationCode_P, CustomerCode_P);
    end;

    procedure CreateSingleLineSalesCreditMemo(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSalesCreditMemo(SalesHeader_PT, LocationCode_P, CustomerCode_P, 1);
    end;

    /// <summary>
    /// Create Fashion Sales Credit Memo.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    /// <param name="LocationCode_P"></param>
    /// <param name="CustomerCode_P"></param>
    /// <param name="LineCount"></param>
    procedure CreateSalesCreditMemo(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        ReturnReason: Record "Return Reason";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroup: Record "Customer Price Group";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        if CustomerCode_P = '' then
            CustomerCode_P := CreateCustomerNo();

        LibrarySales.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::"Credit Memo", CustomerCode_P);
        SalesHeader_PT.Validate("Location Code", LocationCode_P);

        // Use retail customer price group
        if SalesHeader_PT."Customer Price Group" = '' then
            SalesHeader_PT.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());


        SalesHeader_PT.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        LibPriceList.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Item."No.",
            '',
            '',
            '',
            LibraryRandom.RandDecInRange(71, 100, 2),
            LibraryRandom.RandDecInRange(71, 100, 2)
        );

        LibraryERM.CreateReturnReasonCode(ReturnReason);

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader_PT, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
            SalesLine.Validate("Return Reason Code", ReturnReason.Code);
            SalesLine.Modify();
        end;
    end;

    /// <summary>
    /// Create Fashion Sales Invoice.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    /// <param name="LocationCode_P"></param>
    /// <param name="CustomerCode_P"></param>
    procedure CreateSalesInvoice(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSingleLineSalesInvoice(SalesHeader_PT, LocationCode_P, CustomerCode_P);
    end;

    procedure CreateSingleLineSalesInvoice(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20])
    begin
        CreateSalesInvoice(SalesHeader_PT, LocationCode_P, CustomerCode_P, 1);
    end;

    /// <summary>
    /// Create Fashion Sales Invoice.
    /// </summary>
    /// <param name="SalesHeader_PT"></param>
    /// <param name="LocationCode_P"></param>
    /// <param name="CustomerCode_P"></param>
    /// <param name="LineCount"></param>
    procedure CreateSalesInvoice(var SalesHeader_PT: Record "Sales Header"; LocationCode_P: Code[10]; CustomerCode_P: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, 'INLAND', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        if CustomerCode_P = '' then
            CustomerCode_P := CreateCustomerNo();

        LibrarySales.CreateSalesHeader(SalesHeader_PT, SalesHeader_PT."Document Type"::Invoice, CustomerCode_P);
        SalesHeader_PT.Validate("Location Code", LocationCode_P);

        // Use retail customer price group
        if SalesHeader_PT."Customer Price Group" = '' then
            SalesHeader_PT.Validate("Customer Price Group", BETFNHelpersSetup.GetRetailPriceGroup());


        SalesHeader_PT.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        LibPriceList.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            PriceListHeader."Source Type"::"Customer Price Group",
            BETFNHelpersSetup.GetRetailPriceGroup(),
            Item."No.",
            '',
            '',
            '',
            LibraryRandom.RandDecInRange(71, 100, 2),
            LibraryRandom.RandDecInRange(71, 100, 2)
        );

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreateSalesLine_FN(SalesLine, SalesHeader_PT, SalesLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
        end;
    end;

    procedure FindWhseShipmentNo(SourceDocument: Option; SourceNo: Code[20]): Code[20]
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.SetRange("Source Document", SourceDocument);
        WarehouseShipmentLine.SetRange("Source No.", SourceNo);
        WarehouseShipmentLine.FindFirst();
        exit(WarehouseShipmentLine."No.");
    end;

    procedure RegisterWarehouseActivity(SourceNo: Code[20]; Type: Option)
    var
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
    begin
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.SetRange("Activity Type", Type);
        WarehouseActivityLine.FindFirst();

        WarehouseActivityHeader.SetRange(Type, Type);
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        WarehouseActivityHeader.FindFirst();
        LibraryWarehouse.RegisterWhseActivity(WarehouseActivityHeader);
    end;

    procedure CreateCustomerNo(): Code[20]
    var
        BETFNPostingGroupHelper: Codeunit "PostingGroupHelperHelper";
    begin
        exit(LibrarySales.CreateCustomerWithVATBusPostingGroup(BETFNPostingGroupHelper.GetDefaultCustomerVATBusPostingGroup()));
    end;

    #region Helper

    procedure PostInventorySalesOrder(var SalesHeader: Record "Sales Header")
    var
        Location: Record Location;
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        TargetBin: Record Bin;
        BETFNCrtPurchOrdFrmSales: Codeunit "BET FN Crt Purch Ord Frm Sales";
        MDEScenario: Codeunit "MDEScenario";
        CreatedPurchOrders: List of [Code[20]];
        CreatedWhseReceipts: List of [Code[20]];
        WhseReceiptNo: Code[20];
    begin
        Location.Get(SalesHeader."Location Code");
        if not Location."Bin Mandatory" then
            Error(BinMandatoryRequiredErr, Location.Code);

        BETFNCrtPurchOrdFrmSales.Run(SalesHeader);
        CreatedPurchOrders := GetCreatedPurchOrders(SalesHeader);
        PrepareCreatedPOsForWhseReceipt(CreatedPurchOrders);

        CreatedWhseReceipts := WarehouseHelper.CreateAndPostWhseReceipt4PO(CreatedPurchOrders, Location.Code);

        foreach WhseReceiptNo in CreatedWhseReceipts do begin
            PostedWhseReceiptHeader := PurchaseScenario.GetLastPostedWhseReceipt(WhseReceiptNo);
            TargetBin := MDEScenario.CreatePickingBin(Location.Code);
            MDEScenario.ProcessPutAway(PostedWhseReceiptHeader, TargetBin.Code);
        end;
    end;

    local procedure GetCreatedPurchOrders(SalesHeader: Record "Sales Header"): List of [Code[20]]
    var
        SalesLine: Record "Sales Line";
        CreatedPurchOrders: List of [Code[20]];
    begin
        Clear(CreatedPurchOrders);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet(false);

        repeat
            if (SalesLine."Special Order Purchase No." <> '') and
                (not CreatedPurchOrders.Contains(SalesLine."Special Order Purchase No."))
            then
                CreatedPurchOrders.Add(SalesLine."Special Order Purchase No.");

        until SalesLine.Next() = 0;

        exit(CreatedPurchOrders);
    end;

    local procedure PrepareCreatedPOsForWhseReceipt(CreatedPurchOrders: List of [Code[20]])
    var
        PurchaseHeader: Record "Purchase Header";
        PurchOrderNo: Code[20];
    begin

        foreach PurchOrderNo in CreatedPurchOrders do begin
            PurchaseHeader.Get("Purchase Document Type"::Order, PurchOrderNo);
            LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        end;
    end;

    procedure AllocateSalesOrder(SalesHeader: Record "Sales Header"): Record "Warehouse Shipment Header"
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        BETFNPickingProposalMgt.CreatePickingPropFromSalesOrder(SalesHeader, false, true, false);
        GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        exit(WarehouseShipmentHeader);
    end;

    procedure UpdateReturnReceiptOnCrMemoSalesSetup(ReturnReceiptOnCreditMemo: Boolean)
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.Validate("Return Receipt on Credit Memo", ReturnReceiptOnCreditMemo);
        SalesReceivablesSetup.Modify(true);
    end;

    procedure ActivateSalesPriceFeature()
    var
        FeatureKey: Record System.Environment.Configuration."Feature Key";
        FeatureDataUpdateStatus: Record "Feature Data Update Status";
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
        FeatureManagementFacade: Codeunit "Feature Management Facade";
    begin
        if not PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then begin
            FeatureKey.Get(PriceCalculationMgt.GetFeatureKey());

            FeatureKey.Enabled := FeatureKey.Enabled::"All Users";
            FeatureKey.Modify();

            FeatureDataUpdateStatus.Get(FeatureKey.ID, CompanyName());
            if FeatureDataUpdateStatus."Data Update Required" then
                FeatureManagementFacade.UpdateData(FeatureDataUpdateStatus);
        end;
    end;

    #endregion Helper
}