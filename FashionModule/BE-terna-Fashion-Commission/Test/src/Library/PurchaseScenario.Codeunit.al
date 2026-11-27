namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;

/// <summary>
/// Composes BE-terna Fashion purchase orders and purchase return orders with one fashion item line,
/// and receives purchase orders through a warehouse receipt.
/// </summary>
codeunit 91050 PurchaseScenario
{
    Access = Public;
    Permissions =
    tabledata "Purchase Header" = m,
    tabledata "Purchase Line" = m,
    tabledata "Warehouse Receipt Header" = rm,
    tabledata "Warehouse Receipt Line" = r;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        FashionItemScenario: Codeunit FashionItemScenario;
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryRandom: Codeunit "Library - Random";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        OrderTypeFactory: Codeunit OrderTypeFactory;

    /// <summary>
    /// Creates a purchase order with one fashion item line.
    /// </summary>
    /// <param name="PurchaseHeader">The created purchase header.</param>
    /// <param name="LocationCode">The location of the order.</param>
    /// <param name="VendorNo">The vendor; a new one is created when blank.</param>
    procedure CreateSingleLinePurchaseOrder(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
    begin
        CreatePurchaseHeader(PurchaseHeader, PurchaseHeader."Document Type"::Order, VendorNo);
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: order type is set without Fashion header revalidation.
        PurchaseHeader."BET FN Order Type Variable" := OrderTypeFactory.CreatePurchaseOrderType();
#pragma warning restore PC0037
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Validate("Vendor Shipment No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Shipment No."), Database::"Purchase Header"));
        PurchaseHeader.Validate("Vendor Invoice No.", LibraryUtility.GenerateRandomCode(PurchaseHeader.FieldNo("Vendor Invoice No."), Database::"Purchase Header"));
        PurchaseHeader.Modify(false);

        FashionItemScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreatePurchaseLine(PurchaseLine, PurchaseHeader, Item."No.", ItemVariant.Code, LibraryRandom.RandIntInRange(5, 100));
    end;

    /// <summary>
    /// Creates a purchase return order with one fashion item line and a return reason.
    /// </summary>
    /// <param name="PurchaseHeader">The created purchase header.</param>
    /// <param name="LocationCode">The location of the return order.</param>
    /// <param name="VendorNo">The vendor; a new one is created when blank.</param>
    procedure CreateSingleLinePurchaseReturnOrder(var PurchaseHeader: Record "Purchase Header"; LocationCode: Code[10]; VendorNo: Code[20])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        ReturnReason: Record "Return Reason";
    begin
        CreatePurchaseHeader(PurchaseHeader, PurchaseHeader."Document Type"::"Return Order", VendorNo);
        PurchaseHeader.Validate("Location Code", LocationCode);
        PurchaseHeader.Validate("Expected Receipt Date", WorkDate());
        PurchaseHeader.Modify(false);

        FashionItemScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryERM.CreateReturnReasonCode(ReturnReason);
        CreatePurchaseLine(PurchaseLine, PurchaseHeader, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100));
        PurchaseLine.Validate("Return Reason Code", ReturnReason.Code);
        PurchaseLine.Modify(false);
    end;

    /// <summary>
    /// Creates a vendor with the domestic Fashion VAT business posting group.
    /// </summary>
    /// <returns>The number of the created vendor.</returns>
    procedure CreateVendorNo(): Code[20]
    begin
        exit(LibraryPurchase.CreateVendorWithVATBusPostingGroup('INLAND'));
    end;

    /// <summary>
    /// Releases the purchase order and creates a warehouse receipt for it.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase order to receive.</param>
    procedure CreateWarehouseReceiptFromPurchOrder(var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
    end;

    /// <summary>
    /// Releases the purchase order and creates a warehouse receipt for it.
    /// </summary>
    /// <param name="WarehouseReceiptHeader">The created warehouse receipt header.</param>
    /// <param name="PurchaseHeader">The purchase order to receive.</param>
    procedure CreateWarehouseReceiptFromPurchOrder(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PurchaseHeader: Record "Purchase Header")
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptLine.SetRange("Source Document", WarehouseReceiptLine."Source Document"::"Purchase Order");
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.SetLoadFields("No.", "Source Document");
        if not WarehouseReceiptLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(WarehouseReceiptLine.TableCaption(), WarehouseReceiptLine.GetFilters());

        if not WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.") then
            CommissionErrorHelper.ThrowErrorRecordNotFound(WarehouseReceiptHeader.TableCaption(), WarehouseReceiptLine."No.");
        WarehouseReceiptHeader.Validate("Vendor Shipment No.", 'BETFN');
        WarehouseReceiptHeader.Modify(false);
    end;

    /// <summary>
    /// Posts the warehouse receipt of a purchase order with the BE-terna Fashion receipt posting.
    /// </summary>
    /// <param name="DocumentNo">The purchase order number.</param>
    /// <param name="LineNo">The source line to post; 0 posts the first receipt line found.</param>
    /// <param name="CreateInvoice">Specifies whether the receipt is invoiced as well.</param>
    procedure ReceiveWarehouseDocument_FN(DocumentNo: Code[20]; LineNo: Integer; CreateInvoice: Boolean)
    var
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        WarehouseReceiptLine.SetRange("Source No.", DocumentNo);
        if LineNo > 0 then
            WarehouseReceiptLine.SetRange("Source Line No.", LineNo);
        if not WarehouseReceiptLine.FindFirst() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(WarehouseReceiptLine.TableCaption(), WarehouseReceiptLine.GetFilters());
        BETFNWarehousePostRcptEx.SetCreateInvoice_FN(CreateInvoice);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
    end;

    local procedure CreatePurchaseHeader(var PurchaseHeader: Record "Purchase Header"; DocumentType: Enum "Purchase Document Type"; VendorNo: Code[20])
    begin
        if VendorNo = '' then
            VendorNo := CreateVendorNo();
        PurchaseHeader.SetHideValidationDialog(true);
        LibraryPurchase.CreatePurchHeader(PurchaseHeader, DocumentType, VendorNo);
    end;

    local procedure CreatePurchaseLine(var PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal)
    begin
        LibraryPurchase.CreatePurchaseLine(PurchaseLine, PurchaseHeader, PurchaseLine.Type::Item, ItemNo, Quantity);
        PurchaseLine.Validate("Variant Code", VariantCode);
        PurchaseLine.Validate("Direct Unit Cost", LibraryRandom.RandDecInRange(1, 50, 2));
        PurchaseLine.Modify(false);
    end;
}
