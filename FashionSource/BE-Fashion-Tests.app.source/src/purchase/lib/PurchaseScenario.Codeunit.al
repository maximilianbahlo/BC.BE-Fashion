namespace BeTerna.Fashion.Test.Purchase;

using BeTerna.Fashion.Test.Inventory;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Item;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Purchases.History;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using Microsoft.Purchases.Comment;
using Microsoft.Foundation.Shipping;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Journal;
using BeTerna.Fashion.Test.FnCore;
using Microsoft.Warehouse.Structure;
using Microsoft.Purchases.Setup;

/// <summary>
/// This codeunit provides a library for purchase related functionality.
/// 
/// [FEATURE] [purchase]
/// </summary>
codeunit 92006 PurchaseScenario
{
    Access = Public;

    var
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        InventoryScenario: Codeunit InventoryScenario;
        PurchaseFactory: Codeunit PurchaseFactory;
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryERM: Codeunit "Library - ERM";

    /// <summary>
    /// Fashion Purchase Order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo_P"></param>
    procedure CreatePurchaseOrder_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20])
    begin
        CreatePurchaseOrder_FN(PurchaseHeader, LocationCode, VendorNo_P, 1);
    end;

    procedure CreateSingleLinePurchaseOrder(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20])
    begin
        CreatePurchaseOrder_FN(PurchaseHeader, LocationCode, VendorNo_P, 1);
    end;

    /// <summary>
    /// Fashion Purchase Order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo_P"></param>
    /// <param name="LineCount"></param>
    procedure CreatePurchaseOrder_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNOrderType: Record "BET FN Order Type";
        PurchaseLine: Record "Purchase Line";
        Counter: Integer;
        EffectiveLineCount: Integer;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if VendorNo_P = '' then
            VendorNo_P := CreateVendorNo();
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, VendorNo_P);

        PurchaseFactory.CreateOrderType(BETFNOrderType, false, false);
        PurchaseFactory.SetOrderTypesOnFashionSetup(BETFNOrderType.Code, BETFNOrderType.Code);

        PurchaseHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();

        for Counter := 1 to EffectiveLineCount do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
#pragma warning disable AL0603
            CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandIntInRange(5, 100), 0);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Fashion purchase return order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo_P"></param>
    procedure CreatePurchaseReturnOrder_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20])
    begin
        CreatePurchaseReturnOrder_FN(PurchaseHeader, LocationCode, VendorNo_P, 1);
    end;

    procedure CreateSingleLinePurchaseReturnOrder(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20])
    begin
        CreatePurchaseReturnOrder_FN(PurchaseHeader, LocationCode, VendorNo_P, 1);
    end;

    /// <summary>
    /// Fashion purchase return order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo_P"></param>
    /// <param name="LineCount"></param>
    procedure CreatePurchaseReturnOrder_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        ReturnReason: Record "Return Reason";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if VendorNo_P = '' then
            VendorNo_P := CreateVendorNo();
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::"Return Order", VendorNo_P);

        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryERM.CreateReturnReasonCode(ReturnReason);

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
            PurchaseLine.Validate("Return Reason Code", ReturnReason.Code);
            PurchaseLine.Modify();
        end;
    end;

    /// <summary>
    /// Fashion Purchase Order Line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="PurchaseHeader"></param>
    /// <param name="Type"></param>
    /// <param name="No"></param>
    /// <param name="VariantCode"></param>
    /// <param name="Quantity"></param>
    /// <param name="UnitCost"></param>
    procedure CreatePurchaseLine_FN(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; Type: Option; No: Code[20]; VariantCode: Code[10]; Quantity: Decimal; UnitCost: Decimal)
    begin
#pragma warning disable AL0603
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, Type, No, Quantity);
#pragma warning restore AL0603
        PurchaseLine.Validate("Variant Code", VariantCode);
        PurchaseLine.Validate("Direct Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
        if UnitCost <> 0 then
            PurchaseLine.Validate("Unit Cost", UnitCost);
        PurchaseLine.Modify();
    end;

    /// <summary>
    /// Create fashion purchase order with a single item purchase order  line. Item has Adv. Text Mgt lines.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo_P"></param>
    procedure CreatePurchaseOrderWithAdvTextItemLine_FN(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo_P: Code[20])
    var
        BETFNAdvancedTextMgtHdr: Record "BET FN Advanced Text Mgt Hdr";
        BETFNAdvancedTextMgtLn: Record "BET FN Advanced Text Mgt Ln";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        Quantity: Decimal;
        Counter: Integer;
    begin
        CreatePurchaseOrder_FN(PurchaseHeader, LocationCode, VendorNo_P);

        // delete existing sales line and create new ones for items with adv texts
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.DeleteAll();

        for Counter := 1 to 1 do begin
            InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
            InventoryScenario.CreateAdvTextMgtForItem(Item, BETFNAdvancedTextMgtHdr, BETFNAdvancedTextMgtLn);
            Quantity := 1;
#pragma warning disable AL0603
            CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Invoice received purchase order.
    /// </summary>
    /// <param name="InvoicePurchaseHeader"></param>
    /// <param name="PostedPurchaseHeader"></param>
    procedure InvoicePostedPurchaseOrder_FN(var InvoicePurchaseHeader: Record "Purchase Header"; PostedPurchaseHeader: Record "Purchase Header")
    var
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchRcptLine: Record "Purch. Rcpt. Line";
        PurchGetReceipt: Codeunit "Purch.-Get Receipt";
    begin
        InvoicePurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(
          InvoicePurchaseHeader, InvoicePurchaseHeader."Document Type"::Invoice, PostedPurchaseHeader."Buy-from Vendor No.");
        InvoicePurchaseHeader.Validate("Vendor Invoice No.", PostedPurchaseHeader."Buy-from Vendor No.");
        InvoicePurchaseHeader.Modify(true);

        PurchGetReceipt.SetPurchHeader(InvoicePurchaseHeader);
        PurchRcptHeader.SetRange(PurchRcptHeader."Order No.", PostedPurchaseHeader."No.");
        PurchRcptHeader.FindSet();
        repeat
            PurchRcptLine.SetRange("Document No.", PurchRcptHeader."No.");
            PurchGetReceipt.CreateInvLines(PurchRcptLine);
        until PurchRcptHeader.Next() = 0;

    end;

    /// <summary>
    /// Invoice shipped purchase return order.
    /// </summary>
    /// <param name="CrMemoPurchaseHeader"></param>
    /// <param name="PostedPurchaseHeader"></param>
    procedure InvoicePostedPurchaseReturnOrder_FN(var CrMemoPurchaseHeader: Record "Purchase Header"; PostedPurchaseHeader: Record "Purchase Header")
    var
        ReturnShipmentHeader: Record "Return Shipment Header";
        ReturnShipmentLine: Record "Return Shipment Line";
        PurchGetReturnShipments: Codeunit "Purch.-Get Return Shipments";
    begin
        LibraryPurchase.CreatePurchHeader(
          CrMemoPurchaseHeader, CrMemoPurchaseHeader."Document Type"::"Credit Memo", PostedPurchaseHeader."Buy-from Vendor No.");
        CrMemoPurchaseHeader.Validate("Vendor Cr. Memo No.", PostedPurchaseHeader."Buy-from Vendor No.");
        CrMemoPurchaseHeader.Modify(true);

        PurchGetReturnShipments.SetPurchHeader(CrMemoPurchaseHeader);
        ReturnShipmentHeader.SetRange(ReturnShipmentHeader."Return Order No.", PostedPurchaseHeader."No.");
        ReturnShipmentHeader.FindSet();
        repeat
            ReturnShipmentLine.SetRange("Document No.", ReturnShipmentHeader."No.");
            PurchGetReturnShipments.CreateInvLines(ReturnShipmentLine);
        until ReturnShipmentHeader.Next() = 0;

    end;

    procedure SetQtyToReceive(WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet(true);

        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;
    end;

    /// <summary>
    /// Post warehouse shipment with fn posting function.
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo_P"></param>
    /// <param name="CreateInvoice_P"></param>
    procedure ReceiveWarehouseDocument_FN(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseReceiptLine.SetRange("Source Line No.", LineNo_P);
        WarehouseReceiptLine.FindFirst();
        BETFNWarehousePostRcptEx.SetCreateInvoice_FN(CreateInvoice_P);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
    end;

    procedure GetLastPostedWhseReceipt(WhseReceiptNo: Code[20]): Record "Posted Whse. Receipt Header"
    var
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
    begin
        PostedWhseReceiptHeader.Reset();
        PostedWhseReceiptHeader.SetCurrentKey("Whse. Receipt No.");
        PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", WhseReceiptNo);
        PostedWhseReceiptHeader.FindLast();

        exit(PostedWhseReceiptHeader);
    end;

    /// <summary>
    /// Post whse shipment using cronus posting codeunit.
    /// </summary>
    /// <param name="DocumentNo"></param>
    /// <param name="LineNo"></param>
    /// <param name="CreateInvoice"></param>
    procedure ReceiveWarehouseDocumentCronus(DocumentNo: Code[20]; LineNo: Integer; CreateInvoice: Boolean)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WhsePostReceipt: Codeunit "Whse.-Post Receipt";
    begin
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", DocumentNo);
        if LineNo > 0 then
            WarehouseReceiptLine.SetRange("Source Line No.", LineNo);
        WarehouseReceiptLine.FindFirst();
        WhsePostReceipt.Run(WarehouseReceiptLine);
    end;

    /// <summary>
    /// Get the first purchase line of the purchase order.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="PurchaseHeader"></param>
    /// <param name="Type"></param>
    procedure GetFirstPurchaseLine(var PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; Type: Enum "Purchase Line Type")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, Type);
        PurchaseLine.FindFirst();
    end;

    #region [order-split] [OSP]

    /// <summary>
    /// Get the purchase order split line for a purchase line. 
    /// </summary>
    /// <param name="BETFNPurchaseOrderSplitLn"></param>
    /// <param name="PurchaseLine"></param>
    /// <param name="LineType_P"></param>
    procedure GetPurchaseOrderSplitLine(var BETFNPurchaseOrderSplitLn: Record "BET FN Purchase Order Split Ln"; PurchaseLine: Record "Purchase Line"; LineType_P: Option "Quantity in Source Purchase Order","Remaining Quantity in Source Purchase Order","Quantity for Split Order","Separator")
    begin
        BETFNPurchaseOrderSplitLn.Reset();
        BETFNPurchaseOrderSplitLn.SetRange("Source Document No.", PurchaseLine."Document No.");
        BETFNPurchaseOrderSplitLn.SetRange("Line Type", LineType_P);
        BETFNPurchaseOrderSplitLn.SetRange("Item No.", PurchaseLine."No.");
        BETFNPurchaseOrderSplitLn.SetRange(Colour, PurchaseLine."BET FN Colour");
        BETFNPurchaseOrderSplitLn.SetRange("Size Run", PurchaseLine."BET FN Size Run");
        BETFNPurchaseOrderSplitLn.FindFirst();
    end;

    /// <summary>
    /// Get the latest split order document for a purchase order.
    /// </summary>
    /// <param name="BETFNPurchaseOrderSptHdr"></param>
    /// <param name="PurchaseHeader"></param>
    /// <param name="isFinished"></param>
    procedure GetLatestSplitOrder(var BETFNPurchaseOrderSptHdr: Record "BET FN Purchase Order Spt Hdr"; PurchaseHeader: Record "Purchase Header"; isFinished: Boolean)
    begin
        BETFNPurchaseOrderSptHdr.Reset();
        BETFNPurchaseOrderSptHdr.SetRange("Source Document No.", PurchaseHeader."No.");
        BETFNPurchaseOrderSptHdr.SetRange(Finished, isFinished);
        BETFNPurchaseOrderSptHdr.FindLast();
    end;

    /// <summary>
    /// Get the orrigin source purchase line for a splitted purchase line.
    /// </summary>
    /// <param name="PurchaseLine"></param>
    /// <param name="PurchaseLine2"></param>
    procedure GetAttachedPurchaseLines(var PurchaseLine: Record "Purchase Line"; PurchaseLine2: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("BET FN Attached To Order No", PurchaseLine2."Document No.");
        PurchaseLine.SetRange("BET FN Assigned Order Line No", PurchaseLine2."Line No.");
        PurchaseLine.FindSet()
    end;

    #endregion [OSP]

    /// <summary>
    /// Get purchase comment lines.
    /// </summary>
    /// <param name="PurchCommentLine"></param>
    /// <param name="DocumentType"></param>
    /// <param name="Number"></param>
    /// <param name="DocumentLineNo"></param>
    procedure GetPurchCommentLines(var PurchCommentLine: Record "Purch. Comment Line"; DocumentType: Enum "Purchase Comment Document Type"; Number: Code[20]; DocumentLineNo: Integer)
    begin
        PurchCommentLine.SetRange("Document Type", DocumentType);
        PurchCommentLine.SetRange("No.", Number);
        PurchCommentLine.SetRange("Document Line No.", DocumentLineNo);
    end;

    /// <summary>
    /// Add shipping agent and shipping agent service code to a purchase order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="ShippingAgent"></param>
    /// <param name="ShippingAgentServices"></param>
    procedure AddShippingAgentToPurchaseOrder(var PurchaseHeader: Record "Purchase Header"; var ShippingAgent: Record "Shipping Agent"; var ShippingAgentServices: Record "Shipping Agent Services")
    var
        LibraryInventory: Codeunit "Library - Inventory";
        ShippingTime: DateFormula;
    begin
        Evaluate(ShippingTime, '<1d>');
        LibraryInventory.CreateShippingAgentService(ShippingAgentServices, ShippingAgent.Code, ShippingTime);
        PurchaseHeader.Validate("BET FN Shipping Agent Code", ShippingAgent.Code);
        PurchaseHeader.Validate("BET FN Shipping Agt Serv Code", ShippingAgentServices.Code);
        PurchaseHeader.Modify();
    end;

    /// <summary>
    /// Create Warehouse Receipt From Purch Order.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    procedure CreateWarehouseReceiptFromPurchOrder(var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
    end;

    /// <summary>
    /// Create Warehouse Receipt From Purch Order.
    /// </summary>
    /// <param name="WarehouseReceiptHeader"></param>
    /// <param name="PurchaseHeader"></param>
    procedure CreateWarehouseReceiptFromPurchOrder(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        IsHandled: Boolean;
    begin
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        IsHandled := false;
        OnBeforeValidateWarehouseReceiptHeaders(WarehouseReceiptHeader, IsHandled);
        if not IsHandled then begin

            WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
            WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
            WarehouseReceiptLine.FindFirst();

            WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
            WarehouseReceiptHeader."Vendor Shipment No." := 'BETFN';
            WarehouseReceiptHeader.Modify();
        end;
    end;

    /// <summary>
    /// Register Warehouse Activity.
    /// </summary>
    /// <param name="ActivityType"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceDocument"></param>
    /// <param name="SourceNo"></param>
    /// <param name="QtyToHandle"></param>
    /// <param name="TakeBinCode"></param>
    /// <param name="PlaceBinCode"></param>
    procedure RegisterWhseActivity(ActivityType: Option ,"Put-away",Pick,Movement,"Invt. Put-away","Invt. Pick"; SourceType: Integer; SourceDocument: Enum "Warehouse Activity Source Document"; SourceNo: Code[20]; QtyToHandle: Decimal; TakeBinCode: Code[10]; PlaceBinCode: Code[10])
    var
        WarehouseActivityLine: Record "Warehouse Activity Line";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
    begin
        Clear(WarehouseActivityLine);
        WarehouseActivityLine.Reset();
        WarehouseActivityLine.SetRange("Source Type", SourceType);
        WarehouseActivityLine.SetRange("Source Document", SourceDocument);
        WarehouseActivityLine.SetRange("Source No.", SourceNo);
        WarehouseActivityLine.FindSet();
        repeat
            if QtyToHandle <> 0 then
                WarehouseActivityLine.Validate("Qty. to Handle", QtyToHandle);
            if (WarehouseActivityLine."Action Type" = WarehouseActivityLine."Action Type"::Take) and (TakeBinCode <> '') then
                WarehouseActivityLine."Bin Code" := TakeBinCode
            else
                if (WarehouseActivityLine."Action Type" = WarehouseActivityLine."Action Type"::Place) and (PlaceBinCode <> '') then
                    WarehouseActivityLine."Bin Code" := PlaceBinCode;

            WarehouseActivityLine.Modify();
        until WarehouseActivityLine.Next() = 0;

        Clear(WarehouseActivityHeader);
        WarehouseActivityHeader.SetRange(Type, ActivityType);
        WarehouseActivityHeader.SetRange("No.", WarehouseActivityLine."No.");
        WarehouseActivityHeader.FindFirst();
        if (ActivityType = ActivityType::"Put-away") or (ActivityType = ActivityType::Pick) then
            LibraryWarehouse.RegisterWhseActivity(WarehouseActivityHeader)
        else
            LibraryWarehouse.PostInventoryActivity(WarehouseActivityHeader, false);
    end;

    /// <summary>
    /// Create Movement Warehouse Journal Line.
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="FromBin"></param>
    /// <param name="ToBin"></param>
    /// <param name="ItemNo"></param>
    /// <param name="Quantity"></param>
    /// <param name="LotNo"></param>
    procedure CreateMovementWarehouseJournalLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; FromBin: Record Bin; ToBin: Record Bin; ItemNo: Code[20]; Quantity: Decimal; LotNo: Code[20])
    begin
        CreateWhseJournalLine(
          WarehouseJournalLine, WarehouseJournalLine."Entry Type"::Movement,
          ItemNo, Quantity, FromBin."Location Code", FromBin."Zone Code", FromBin.Code);

        WarehouseJournalLine.Validate("From Zone Code", FromBin."Zone Code");
        WarehouseJournalLine.Validate("From Bin Code", FromBin.Code);

        WarehouseJournalLine.Validate("To Zone Code", ToBin."Zone Code");
        WarehouseJournalLine.Validate("To Bin Code", ToBin.Code);
        WarehouseJournalLine.Modify(true);
    end;

    /// <summary>
    /// Create Whse Journal Line.
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="EntryType"></param>
    /// <param name="ItemNo"></param>
    /// <param name="Quantity"></param>
    /// <param name="LocationCode"></param>
    /// <param name="ZoneCode"></param>
    /// <param name="BinCode"></param>
    procedure CreateWhseJournalLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; EntryType: Option; ItemNo: Code[20]; Quantity: Decimal; LocationCode: Code[10]; ZoneCode: Code[10]; BinCode: Code[20])
    var
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
    begin
        LibraryWarehouse.SelectWhseJournalTemplateName(WarehouseJournalTemplate, WarehouseJournalTemplate.Type::Item);
        LibraryWarehouse.SelectWhseJournalBatchName(
          WarehouseJournalBatch, WarehouseJournalTemplate.Type, WarehouseJournalTemplate.Name, LocationCode);
        LibraryWarehouse.CreateWhseJournalLine(
          WarehouseJournalLine, WarehouseJournalTemplate.Name, WarehouseJournalBatch.Name, LocationCode, ZoneCode, BinCode,
          EntryType, ItemNo, Quantity);
    end;

    /// <summary>
    /// Create fashion purchase invoice.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo"></param>
    procedure CreatePurchaseInvoice(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    begin
        CreateSingleLinePurchaseInvoice(PurchaseHeader, LocationCode, VendorNo);
    end;

    procedure CreateSingleLinePurchaseInvoice(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    begin
        CreatePurchaseInvoice(PurchaseHeader, LocationCode, VendorNo, 1);
    end;

    /// <summary>
    /// Create fashion purchase invoice.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo"></param>
    /// <param name="LineCount"></param>
    procedure CreatePurchaseInvoice(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if VendorNo = '' then
            VendorNo := CreateVendorNo();
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::Invoice, VendorNo);

        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
        end;
    end;

    /// <summary>
    /// Fashion Purchase Credit Memo.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo"></param>
    procedure CreatePurchaseCreditMemo(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    begin
        CreateSingleLinePurchaseCreditMemo(PurchaseHeader, LocationCode, VendorNo);
    end;

    procedure CreateSingleLinePurchaseCreditMemo(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    begin
        CreatePurchaseCreditMemo(PurchaseHeader, LocationCode, VendorNo, 1);
    end;

    /// <summary>
    /// Fashion Purchase Credit Memo.
    /// </summary>
    /// <param name="PurchaseHeader"></param>
    /// <param name="LocationCode"></param>
    /// <param name="VendorNo"></param>
    /// <param name="LineCount"></param>
    procedure CreatePurchaseCreditMemo(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20]; LineCount: Integer)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        ReturnReason: Record "Return Reason";
        Counter: Integer;
        EffectiveLineCount: Integer;
        Quantity: Decimal;
    begin
        if LineCount < 1 then
            EffectiveLineCount := 1
        else
            EffectiveLineCount := LineCount;

        if VendorNo = '' then
            VendorNo := CreateVendorNo();
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, PurchaseHeader."Document Type"::"Credit Memo", VendorNo);

        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify();

        InventoryScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryERM.CreateReturnReasonCode(ReturnReason);

        for Counter := 1 to EffectiveLineCount do begin
            Quantity := LibraryRandom.RandInt(100);
            if Quantity <= 0 then
                Quantity := 1;
#pragma warning disable AL0603
            CreatePurchaseLine_FN(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, Item."No.", ItemVariant.Code, Quantity, 0);
#pragma warning restore AL0603
            PurchaseLine.Validate("Return Reason Code", ReturnReason.Code);
            PurchaseLine.Modify();
        end;
    end;

    procedure CreateVendorNo(): Code[20]
    var
        BETFNPostingGroupHelper: Codeunit "PostingGroupHelperHelper";
    begin
        exit(LibraryPurchase.CreateVendorWithVATBusPostingGroup(BETFNPostingGroupHelper.GetDefaultVendorVATBusPostingGroup()));
    end;

    procedure UpdateRetShpmtOnCrMemoPurchSetup(RetShpmtOnCrMemo: Boolean)
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.Validate("Return Shipment on Credit Memo", RetShpmtOnCrMemo);
        PurchasesPayablesSetup.Modify(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateWarehouseReceiptHeaders(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var IsHandled: Boolean)
    begin
    end;
}