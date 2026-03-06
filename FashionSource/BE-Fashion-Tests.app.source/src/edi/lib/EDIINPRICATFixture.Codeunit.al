namespace BeTerna.Fashion.Test.EDI;

using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Pricing;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;

codeunit 92132 EDIINPRICATFixture
{
    Access = Public;

    var
        EDIFactory: Codeunit "EDIFactory";

    procedure SetPriceListOption(NewValue: Enum "BET FN Item Creation Pr Lt Typ")
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
    begin
        BETFNEDISetup.Get();
        BETFNEDISetup."Sales Price List Type" := NewValue;
        BETFNEDISetup."Purchase Price List Type" := NewValue;
        BETFNEDISetup.Modify();
    end;

    procedure Initialize(var IsInitialized: Boolean)
    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        PurchaseHeader: Record "Purchase Header";
        CustomerPriceGroup: Record "Customer Price Group";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryERM: Codeunit "Library - ERM";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        SalesFactory: Codeunit "SalesFactory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series
        BETFNEDISetup.Get();
        BETFNEDISetup.Validate("IN PRICAT-Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNEDISetup.Modify();

        // Create Customer Price Group and assign to Fashion Setup
        SalesFactory.CreateCustomerPriceGroup(CustomerPriceGroup, '', false, true, true);
        BETFNHelpersSetup.SetRetailPriceGroup(CustomerPriceGroup.Code);

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        EDIFactory.EnableEDIDocumentProcessing();
        EDIFactory.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        BETFNHelpersSetup.EnableEDIMasterDataCreation();
        BETFNHelpersSetup.DisableUseVendorColourAsInternal();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        // Clear item journal. FN tests post with the 1st journal and post any captured lines with it
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        IsInitialized := true;
    end;
}
