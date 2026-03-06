namespace BeTerna.Fashion.Test.Pricing;

using Microsoft.Sales.Pricing;
using Microsoft.Pricing.PriceList;
using Microsoft.Finance.Currency;
using Microsoft.Pricing.Source;
using BeTerna.Fashion.Test.LazySetup;

codeunit 92116 "Price List UTest"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;
    Access = Internal;

    var
        Assert: Codeunit Assert;
        LibraryERM: Codeunit "Library - ERM";
        LibrarySales: Codeunit "Library - Sales";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        IsInitialized: Boolean;

    [Test]
    procedure CheckCurrencyFromCustPriceGroup()
    var
        Currency: Record "Currency";
        CustomerPriceGroup: Record "Customer Price Group";
        PriceListHeader: Record "Price List Header";
    begin
        // [SCENARIO] Verify that when a sales price list is created for a customer price group, the price list header inherits the group's default currency code.
        Initialize();

        // [GIVEN] Create a customer price group and add the default currency code.
        LibraryERM.CreateCurrency(Currency);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup."BET FN Currency Code" := Currency.Code;
        CustomerPriceGroup.Modify();

        // [WHEN] Create a sales price list.
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, Enum::"Price Type"::Sale, Enum::"Price Source Type"::"Customer Price Group", CustomerPriceGroup.Code);

        // [THEN] Currency code of the sales price list corresponds to the default currency code.
        Assert.Equal(PriceListHeader."Currency Code", CustomerPriceGroup."BET FN Currency Code");
    end;

    procedure CheckOverwriteCurrencyOnPricesHeaderIsNotAllowed()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Currency: Record "Currency";
        Currency2: Record "Currency";
        PriceListHeader: Record "Price List Header";
    begin
        // [SCENARIO] Ensure that attempting to overwrite the currency code on a price list header, which is derived from a customer price group, is not permitted.
        Initialize();

        // [GIVEN] Create a customer price group and add the default currency code
        LibraryERM.CreateCurrency(Currency);
        LibrarySales.CreateCustomerPriceGroup(CustomerPriceGroup);
        CustomerPriceGroup."BET FN Currency Code" := Currency.Code;
        CustomerPriceGroup.Modify();

        // [GIVEN] Create a sales price list
        LibraryPriceCalculation.CreatePriceHeader(PriceListHeader, Enum::"Price Type"::Sale, Enum::"Price Source Type"::"Customer Price Group", CustomerPriceGroup.Code);

        // [WHEN] Change currency code on price list header
        // [THEN] Expect error 
        LibraryERM.CreateCurrency(Currency2);
        asserterror PriceListHeader.Validate("Currency Code", Currency2.Code);
    end;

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
}
