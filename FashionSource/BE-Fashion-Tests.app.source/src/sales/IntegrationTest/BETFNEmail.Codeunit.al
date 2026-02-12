namespace BeTerna.Fashion.Test.Sales;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Sales.Customer;
using Microsoft.Sales.History;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Pricing.Calculation;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
codeunit 92031 "BET FN Email"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySales: Codeunit "Library - Sales";
        isInitialized: Boolean;

    #region invoice

    [Test]
    procedure PostInvoice()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        // [FEATURE] [email]
        // [SCENARIO] Ship & invoice sales order. Add 'Type of Send Invoice' = email to customer. Check that email entry does exist.

        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Add 'Type of Send Invoice' = email to customer
        Customer.Get(SalesHeader."Sell-to Customer No.");
        CreateTypeofSendDocument(BETFNTypeOfSendDocument, BETFNTypeOfSendDocument.Type::"Sales Invoice", true);
        Customer.Validate("BET FN Type Of Send Invoice", BETFNTypeOfSendDocument.Code);
        Customer.Modify();

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);

        // [THEN] E-Mail entry must exist.
        EMailDocumentEntryExisting(BETFNEmailDocumentEntry, Database::"Sales Invoice Header", SalesInvoiceHeader.SystemId, false);
    end;

    [Test]
    procedure PostInvoiceAndDontCreateEntry()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        // [FEATURE] [email]
        // [SCENARIO] Ship & invoice sales order. Add 'Type of Send Invoice' = no email to customer. Check that email entry does not exist.

        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Add 'Type of Send Invoice' = no email to customer
        Customer.Get(SalesHeader."Sell-to Customer No.");
        CreateTypeofSendDocument(BETFNTypeOfSendDocument, BETFNTypeOfSendDocument.Type::"Sales Invoice", false);
        Customer.Validate("BET FN Type Of Send Invoice", BETFNTypeOfSendDocument.Code);
        Customer.Modify();

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);

        // [THEN] E-Mail entry must not exist.
        EMailDocumentEntryNotExisting(BETFNEmailDocumentEntry, Database::"Sales Invoice Header", SalesInvoiceHeader.SystemId, false);
    end;

    [Test]
    procedure PostInvoiceAndDontCreateEntry2()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PostedSaleInvoiceNo: Code[20];
    begin
        // [FEATURE] [email]
        // [SCENARIO] Ship & invoice sales order. Do not add 'Type of Send Invoice' to customer. Check that email entry does not exist.

        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create sales order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [WHEN] Post sales order as ship and invoice.
        PostedSaleInvoiceNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesInvoiceHeader.Get(PostedSaleInvoiceNo);

        // [THEN] E-Mail entry must not exist.
        EMailDocumentEntryNotExisting(BETFNEmailDocumentEntry, Database::"Sales Invoice Header", SalesInvoiceHeader.SystemId, false);
    end;

    #endregion invoice

    #region crmemo

    [Test]
    procedure PostCrMemo()
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCrMemoNo: Code[20];
    begin
        // [FEATURE] [Credit Memo]
        // [SCENARIO] Ship & invoice sales return order. Add 'Type of Send Cr. Memo' = email to customer. Check that email entry does exist.

        Initialize();

        // [GIVEN] Create sales return order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Add 'Type of Send Invoice' = email to customer
        Customer.Get(SalesHeader."Sell-to Customer No.");
        CreateTypeofSendDocument(BETFNTypeOfSendDocument, BETFNTypeOfSendDocument.Type::"Sales Cr.Memo", true);
        Customer.Validate("BET FN Type Of Send Cr Memo", BETFNTypeOfSendDocument.Code);
        Customer.Modify();

        // [WHEN] Post sales return order as ship and invoice.
        PostedSalesCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesCrMemoHeader.Get(PostedSalesCrMemoNo);

        // [THEN] E-Mail entry must exist.
        EMailDocumentEntryExisting(BETFNEmailDocumentEntry, Database::"Sales Cr.Memo Header", SalesCrMemoHeader.SystemId, false);
    end;

    [Test]
    procedure PostCrMemoAndDontCreateEntry()
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCrMemoNo: Code[20];
    begin
        // [FEATURE] [Credit Memo]
        // [SCENARIO] Ship & invoice sales return order. Do not add 'Type of Send Cr. Memo' = no email to customer. Check that email entry does not exist.

        Initialize();

        // [GIVEN] Create sales return order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [GIVEN] Add 'Type of Send Invoice' = email to customer
        Customer.Get(SalesHeader."Sell-to Customer No.");
        CreateTypeofSendDocument(BETFNTypeOfSendDocument, BETFNTypeOfSendDocument.Type::"Sales Cr.Memo", false);
        Customer.Validate("BET FN Type Of Send Cr Memo", BETFNTypeOfSendDocument.Code);
        Customer.Modify();

        // [WHEN] Post sales return order as ship and invoice.
        PostedSalesCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesCrMemoHeader.Get(PostedSalesCrMemoNo);

        // [THEN] E-Mail entry must not exist.
        EMailDocumentEntryNotExisting(BETFNEmailDocumentEntry, Database::"Sales Cr.Memo Header", SalesCrMemoHeader.SystemId, false);
    end;

    [Test]
    procedure PostCrMemoAndDontCreateEntry2()
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PostedSalesCrMemoNo: Code[20];
    begin
        // [FEATURE] [Credit Memo]
        // [SCENARIO] Ship & invoice sales return order. Do not add 'Type of Send Cr. Memo' to customer. Check that email entry does not exist.

        Initialize();

        // [GIVEN] Create sales return order
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        BETFNLibrarySales.CreateSalesReturnOrder_FN(SalesHeader, Location.Code, '');

        // [WHEN] Post sales return order as ship and invoice.
        PostedSalesCrMemoNo := LibrarySales.PostSalesDocument(SalesHeader, true, true);
        SalesCrMemoHeader.Get(PostedSalesCrMemoNo);

        // [THEN] E-Mail entry must not exist.
        EMailDocumentEntryNotExisting(BETFNEmailDocumentEntry, Database::"Sales Cr.Memo Header", SalesCrMemoHeader.SystemId, false);
    end;

    #endregion crmemo

    #region helpers

    local procedure EMailDocumentEntryExisting(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; SourceType: Integer; SourceSystemID: GUID; Manual: Boolean)
    begin
        BETFNEmailDocumentEntry.SetRange("Source Type", SourceType);
        BETFNEmailDocumentEntry.Setrange("Source SystemId", SourceSystemID);
        BETFNEmailDocumentEntry.SetRange("Created Entry Manual", Manual);
        Assert.RecordIsNotEmpty(BETFNEmailDocumentEntry);
    end;

    local procedure EMailDocumentEntryNotExisting(var BETFNEmailDocumentEntry: Record "BET FN Email Document Entry"; SourceType: Integer; SourceSystemID: GUID; Manual: Boolean)
    begin
        BETFNEmailDocumentEntry.SetRange("Source Type", SourceType);
        BETFNEmailDocumentEntry.Setrange("Source SystemId", SourceSystemID);
        BETFNEmailDocumentEntry.SetRange("Created Entry Manual", Manual);
        Assert.RecordIsEmpty(BETFNEmailDocumentEntry);
    end;

    local procedure CreateTypeofSendDocument(var BETFNTypeOfSendDocument: Record "BET FN Type Of Send Document"; DocumentType: Enum "BET FN Document Delivery Types"; Email: Boolean)
    begin
        BETFNTypeOfSendDocument.Init();
        BETFNTypeOfSendDocument.Code := LibraryUtility.GenerateRandomCode(BETFNTypeOfSendDocument.FieldNo(Code), Database::"BET FN Type Of Send Document");
        BETFNTypeOfSendDocument.Validate(Type, DocumentType);
        BETFNTypeOfSendDocument."E-Mail" := Email;
        BETFNTypeOfSendDocument.Insert();
    end;

    #endregion

    #region handlers

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        LibrarySetupStorage.Save(Database::"Purchases & Payables Setup");
        isInitialized := true;
        Commit();
    end;
}
