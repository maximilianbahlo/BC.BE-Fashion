namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Posting;
using Microsoft.Pricing.Asset;
using Microsoft.Pricing.Calculation;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Source;
using Microsoft.Sales.Document;
using Microsoft.Sales.Pricing;
using Microsoft.Warehouse.Structure;

/// <summary>
/// Composes BE-terna Fashion sales orders and sales return orders with one fashion item line
/// for a customer, location, retail customer price group and sales order type.
/// </summary>
codeunit 91049 SalesScenario
{
    Access = Public;
    Permissions =
    tabledata "BET FN Fashion Setup" = rm,
    tabledata "Customer Price Group" = m,
    tabledata "Item Journal Line" = m,
    tabledata "Price List Header" = m,
    tabledata "Price List Line" = m,
    tabledata "Sales Header" = m,
    tabledata "Sales Line" = m;

    var
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        FashionItemScenario: Codeunit FashionItemScenario;
        LibraryERM: Codeunit "Library - ERM";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibraryRandom: Codeunit "Library - Random";
        LibrarySales: Codeunit "Library - Sales";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        OrderTypeFactory: Codeunit OrderTypeFactory;

    /// <summary>
    /// Creates a sales order with one fashion item line.
    /// </summary>
    /// <param name="SalesHeader">The created sales header.</param>
    /// <param name="LocationCode">The location of the order.</param>
    /// <param name="UseBins">Specifies whether the item quantity is posted into a new bin first.</param>
    /// <param name="CustomerNo">The customer; a new one is created when blank.</param>
    procedure CreateSingleLineSalesOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; UseBins: Boolean; CustomerNo: Code[20])
    var
        Bin: Record Bin;
        Item: Record Item;
        ItemJournalLine: Record "Item Journal Line";
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        Quantity: Decimal;
    begin
        CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Order, LocationCode, CustomerNo, OrderTypeFactory.CreateSalesOrderType());

        FashionItemScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateRetailPriceList(Item."No.", ItemVariant.Code, Item."Base Unit of Measure");

        Quantity := LibraryRandom.RandInt(100);
        if UseBins then begin
            LibraryWarehouse.CreateBin(Bin, LocationCode, LibraryUtility.GenerateGUID(), '', '');
            LibraryInventory.CreateItemJournalLineInItemTemplate(ItemJournalLine, Item."No.", LocationCode, Bin.Code, Quantity);
            ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
            ItemJournalLine.Validate("Bin Code", Bin.Code);
            ItemJournalLine.Validate("BET FN Valuation Price", 1);
            ItemJournalLine.Modify(false);
            Codeunit.Run(Codeunit::"Item Jnl.-Post Batch", ItemJournalLine);
        end;

        CreateSalesLine(SalesLine, SalesHeader, Item."No.", ItemVariant.Code, Quantity);
    end;

    /// <summary>
    /// Creates a sales return order with one fashion item line and a return reason.
    /// </summary>
    /// <param name="SalesHeader">The created sales header.</param>
    /// <param name="LocationCode">The location of the return order.</param>
    /// <param name="CustomerNo">The customer; a new one is created when blank.</param>
    procedure CreateSingleLineSalesReturnOrder(var SalesHeader: Record "Sales Header"; LocationCode: Code[10]; CustomerNo: Code[20])
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ReturnReason: Record "Return Reason";
        SalesLine: Record "Sales Line";
    begin
        CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::"Return Order", LocationCode, CustomerNo, '');

        FashionItemScenario.CreateItemWithSingleVariant(Item, ItemVariant);
        CreateRetailPriceList(Item."No.", '', '');

        LibraryERM.CreateReturnReasonCode(ReturnReason);
        CreateSalesLine(SalesLine, SalesHeader, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100));
        SalesLine.Validate("Return Reason Code", ReturnReason.Code);
        SalesLine.Modify(false);
    end;

    /// <summary>
    /// Creates a customer with the domestic Fashion VAT business posting group.
    /// </summary>
    /// <returns>The number of the created customer.</returns>
    procedure CreateCustomerNo(): Code[20]
    begin
        exit(LibrarySales.CreateCustomerWithVATBusPostingGroup('INLAND'));
    end;

    local procedure CreateSalesHeader(var SalesHeader: Record "Sales Header"; DocumentType: Enum "Sales Document Type"; LocationCode: Code[10]; CustomerNo: Code[20]; OrderTypeCode: Code[10])
    var
        CustomerPriceGroup: Record "Customer Price Group";
    begin
        if CustomerNo = '' then
            CustomerNo := CreateCustomerNo();

        CreateRetailCustomerPriceGroup(CustomerPriceGroup);
        SetRetailPriceGroup(CustomerPriceGroup.Code);

        SalesHeader.SetHideValidationDialog(true);
        LibrarySales.CreateSalesHeader(SalesHeader, DocumentType, CustomerNo);
#pragma warning disable PC0037 // Same as BE-terna Fashion Tests: order type is set without Fashion header revalidation.
        SalesHeader."BET FN Order Type Variable" := OrderTypeCode;
#pragma warning restore PC0037
        SalesHeader.Validate("Location Code", LocationCode);
        if SalesHeader."Customer Price Group" = '' then
            SalesHeader.Validate("Customer Price Group", GetRetailPriceGroup());
        SalesHeader.Modify(false);
    end;

    local procedure CreateSalesLine(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; ItemNo: Code[20]; VariantCode: Code[10]; Quantity: Decimal)
    begin
        LibrarySales.CreateSalesLineWithShipmentDate(SalesLine, SalesHeader, SalesLine.Type::Item, ItemNo, SalesHeader."Shipment Date", Quantity);
        SalesLine.Validate("Unit Price", 10);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Modify(false);
    end;

    local procedure CreateRetailCustomerPriceGroup(var CustomerPriceGroup: Record "Customer Price Group")
    begin
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup.Validate("VAT Bus. Posting Gr. (Price)", 'INLAND');
        CustomerPriceGroup.Validate("Price Includes VAT", true);
        CustomerPriceGroup.Validate("Allow Invoice Disc.", false);
        CustomerPriceGroup.Validate("Allow Line Disc.", true);
        CustomerPriceGroup.Modify(true);
    end;

    local procedure CreateRetailPriceList(ItemNo: Code[20]; VariantCode: Code[10]; UnitOfMeasureCode: Code[10])
    var
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
    begin
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();

        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, "Price Type"::Sale, "Price Source Type"::"Customer Price Group", GetRetailPriceGroup());
        LibraryPriceCalculation.CreateSalesPriceLine(
            PriceListLine, PriceListHeader.Code, "Price Source Type"::"Customer Price Group", GetRetailPriceGroup(), "Price Asset Type"::Item, ItemNo);
        PriceListLine.Validate("Variant Code", VariantCode);
        PriceListLine.Validate("Unit of Measure Code", UnitOfMeasureCode);
        PriceListLine.Validate("Unit Price", LibraryRandom.RandDecInRange(70, 100, 2));
        PriceListLine.Modify(true);

        PriceListHeader.Validate(Status, PriceListHeader.Status::Active);
        PriceListHeader.Modify(true);
    end;

    local procedure SetRetailPriceGroup(CustomerPriceGroupCode: Code[10])
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
#pragma warning disable PC0037 // Same direct write as the internal BET FN Helpers - Setup.SetRetailPriceGroup.
        BETFNFashionSetup."Retail Price Group" := CustomerPriceGroupCode;
#pragma warning restore PC0037
        BETFNFashionSetup.Modify(false);
    end;

    local procedure GetRetailPriceGroup(): Code[10]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.SetLoadFields("Retail Price Group");
        if not BETFNFashionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNFashionSetup.TableCaption(), '');
        exit(BETFNFashionSetup."Retail Price Group");
    end;
}
