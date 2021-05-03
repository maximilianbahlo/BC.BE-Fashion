// [FEATURE] [price-calculation]
codeunit 92058 "BET FN Pr Calculation"
{

    Subtype = Test;
    TestPermissions = NonRestrictive;

    var
        Assert: Codeunit Assert;
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibrarySales: Codeunit "Library - Sales";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        isInitialized: Boolean;

    [Test]
    procedure CheckCurrCodeFromCustPriceGroup()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Currency: Record "Currency";
        PriceListHeader: Record "Price List Header";
    begin
        // beterna SKe 17.03.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if default currency code of a customer price group is copied to a sales price list header.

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

    [Test]
    procedure CheckCurrCodeCorrespondsToCustPriceGroup()
    var
        CustomerPriceGroup: Record "Customer Price Group";
        Currency: Record "Currency";
        Currency2: Record "Currency";
        PriceListHeader: Record "Price List Header";
    begin
        // beterna SKe 17.03.2021
        // [FEATURE] [price-calculation]
        // [SCENARIO] Check if the currency code of the price list header corresponds to the currency code of the customer price group.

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
        ASSERTERROR PriceListHeader.Validate("Currency Code", Currency2.Code);
    end;

    local procedure Initialize()
    var
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // FN Preisfindung aktivieren
        LibraryPriceCalculation.SetupDefaultHandler(Enum::"Price Calculation Handler"::"BE-Fashion");

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := TRUE;
        Commit();
    end;

}
