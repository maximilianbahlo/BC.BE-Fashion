namespace BeTerna.Fashion.Test.Pricing;


using Microsoft.Inventory.Item;
using Microsoft.Pricing.PriceList;
using Microsoft.Pricing.Source;
using Microsoft.Sales.Pricing;
using Microsoft.Purchases.Vendor;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92109 "Price Calculation Basic ITest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    Access = Internal;

    var
        LibInventoryItem: Codeunit "InventoryItemFactory";
        PriceListFactory: Codeunit "PriceListFactory";
        SalesFactory: Codeunit "SalesFactory";
        PurchaseScenario: Codeunit "PurchaseScenario";
        LibraryRandom: Codeunit "Library - Random";
        Assert: Codeunit Assert;
        IsInitialized: Boolean;

    [Test]
    procedure CreateDefaultFashionItemWithSalesAndPurchasePrices()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Vendor: Record Vendor;
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        CustomerPriceGroupRetail, CustomerPriceGroupWS : Record "Customer Price Group";
        UnitPrices, SuggestedUnitPrice : List of [Decimal];
    begin
        // [SCENARIO] Create one default Fashion Item with a random price for purchase and sales in retail and wholesale.
        Initialize();

        // [GIVEN] Create new Default Fashion Item and with Variant, Size Run, Size and Colour.
        LibInventoryItem.CreateDefaultFashionItem(Item, ItemVariant);

        // [GIVEN] Create Customer Price Groups
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroupRetail, true, true, false);
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroupWS, true, true, false);

        // [GIVEN] Create Vendor
        Vendor.Get(PurchaseScenario.CreateVendorNo());

        // [WHEN] Create a random price for sales in retail and wholesale.
        UnitPrices.Add(LibraryRandom.RandDecInRange(60, 80, 2));
        SuggestedUnitPrice.Add(LibraryRandom.RandDecInRange(80, 100, 2));

        CreateSalesPriceForCustomerPriceGroup(
            PriceListHeader,
            PriceListLine,
            CustomerPriceGroupRetail.Code,
            Item."No.",
            ItemVariant.Code,
            UnitPrices.Get(1),
            SuggestedUnitPrice.Get(1)
        );

        Clear(PriceListHeader);
        Clear(PriceListLine);

        UnitPrices.Add(LibraryRandom.RandDecInRange(50, 70, 2));
        SuggestedUnitPrice.Add(LibraryRandom.RandDecInRange(70, 100, 2));

        CreateSalesPriceForCustomerPriceGroup(
            PriceListHeader,
            PriceListLine,
            CustomerPriceGroupWS.Code,
            Item."No.",
            ItemVariant.Code,
            UnitPrices.Get(2),
            SuggestedUnitPrice.Get(2)
        );

        Clear(PriceListHeader);
        Clear(PriceListLine);

        // [WHEN] Create a random price for purchase in retail and wholesale.
        CreatePurchasePriceForVendor(
            PriceListHeader,
            PriceListLine,
            Vendor."No.",
            Item."No.",
            ItemVariant.Code
        );

        Clear(PriceListHeader);
        Clear(PriceListLine);

        CreatePurchasePriceForVendor(
            PriceListHeader,
            PriceListLine,
            Vendor."No.",
            Item."No.",
            ItemVariant.Code
        );

        // [THEN] Sales Prices must be created.
        CheckSalesPriceList(
            PriceListHeader,
            PriceListLine,
            Item."No.",
            ItemVariant.Code,
            CustomerPriceGroupRetail.Code,
            UnitPrices.Get(1),
            SuggestedUnitPrice.Get(1)
        );

        CheckSalesPriceList(
            PriceListHeader,
            PriceListLine,
            Item."No.",
            ItemVariant.Code,
            CustomerPriceGroupWS.Code,
            UnitPrices.Get(2),
            SuggestedUnitPrice.Get(2)
        );

        // [THEN] Purchase Prices must be created.
        CheckPurchasePriceList(
            PriceListHeader,
            PriceListLine,
            Item."No.",
            ItemVariant.Code,
            Vendor."No."
        );
        CheckPurchasePriceList(
            PriceListHeader,
            PriceListLine,
            Item."No.",
            ItemVariant.Code,
            Vendor."No."
        );
    end;

    local procedure CheckSalesPriceList(
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        ItemNo: Code[20];
        VariantCode: Code[10];
        SourceNo: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal
    )
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Sale);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::"Customer Price Group");
        PriceListLine.SetRange("Source No.", SourceNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);

        Assert.RecordIsNotEmpty(PriceListLine);

        PriceListLine.FindFirst();

        Assert.AreEqual(PriceListLine."Unit Price", UnitPrice, 'Sales price should match the expected unit price');
        Assert.AreEqual(PriceListLine."BET FN Suggested Retail Price", SuggestedUnitPrice, 'Sales price should match the expected suggested unit price');

        Assert.AreEqual(PriceListLine."Asset No.", ItemNo, 'Sales price should match the expected item number');
        Assert.AreEqual(PriceListLine."Variant Code", VariantCode, 'Sales price should match the expected variant code');
        Assert.AreEqual(PriceListLine."Source No.", SourceNo, 'Sales price should match the expected customer price group code');
    end;

    local procedure CheckPurchasePriceList(
        PriceListHeader: Record "Price List Header";
        PriceListLine: Record "Price List Line";
        ItemNo: Code[20];
        VariantCode: Code[10];
        SourceNo: Code[10]
    )
    begin
        PriceListLine.Reset();
        PriceListLine.SetRange("Price Type", PriceListLine."Price Type"::Purchase);
        PriceListLine.SetRange("Source Type", PriceListLine."Source Type"::Vendor);
        PriceListLine.SetRange("Source No.", SourceNo);
        PriceListLine.SetRange("Asset Type", PriceListLine."Asset Type"::Item);
        PriceListLine.SetRange("Asset No.", ItemNo);

        Assert.RecordIsNotEmpty(PriceListLine);

        PriceListLine.FindFirst();

        Assert.AreEqual(PriceListLine."Asset No.", ItemNo, 'Sales price should match the expected item number');
        Assert.AreEqual(PriceListLine."Variant Code", VariantCode, 'Sales price should match the expected variant code');
        Assert.AreEqual(PriceListLine."Source No.", SourceNo, 'Sales price should match the expected customer price group code');
    end;

    local procedure CreateSalesPriceForCustomerPriceGroup(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        CustomerPriceGroupCode: Code[10];
        ItemNo: Code[20];
        VariantCode: Code[10];
        UnitPrice: Decimal;
        SuggestedUnitPrice: Decimal)
    begin
        PriceListFactory.CreateSalesPriceListForItem(
            PriceListHeader,
            PriceListLine,
            Enum::"Price Source Type"::"Customer Price Group",
            CustomerPriceGroupCode,
            ItemNo,
            VariantCode,
            '',
            '',
            UnitPrice,
            SuggestedUnitPrice
        );
    end;

    local procedure CreatePurchasePriceForVendor(
        var PriceListHeader: Record "Price List Header";
        var PriceListLine: Record "Price List Line";
        VendorNo: Code[20];
        ItemNo: Code[20];
        VariantCode: Code[10])
    begin
        PriceListFactory.CreatePurchasePriceListForItemWithRandomPrices(
            PriceListHeader,
            PriceListLine,
            Enum::"Price Source Type"::Vendor,
            VendorNo,
            ItemNo,
            VariantCode,
            '',
            ''
        );
    end;

    #region local
    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        IsInitialized := true;
        Commit();
    end;
    #endregion
}

