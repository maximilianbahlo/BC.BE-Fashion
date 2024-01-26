codeunit 92056 "BET FN EDI OUT SLSRPT"
{
    Subtype = Test;
    TestPermissions = Disabled;

    trigger OnRun()
    begin
    end;

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryRandom: Codeunit "Library - Random";
        BETFNLibraryEDI: Codeunit "BET FN Library - EDI";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibraryConsignment: Codeunit "BET FN Library - Consignment";
        isInitialized: Boolean;

    [Test]
    procedure CheckIfEDIExportEntryExistAfterPostingSale()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemCategory: Record "Item Category";
        Vendor: Record Vendor;
        Customer: Record Customer;
        VATPostingSetup: Record "VAT Posting Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNEDIPartner: Record "BET FN EDI Partner";
        BETFNVendorConsgtCondition: Record "BET FN Vendor Consgt Condition";
        BETFNEDIExportEntry: Record "BET FN EDI Export Entry";
        BETFNConsignmentMgt: Codeunit "BET FN Consignment Mgt";
    begin
        // [FEATURE] [edi]
        // [SCENARIO] Check if EDI Export Entry exists after posting Sales Invoice

        Initialize();

        // [GIVEN] EDI Partner
        BETFNLibraryEDI.CreateEDIPartner(BETFNEDIPartner);
        BETFNEDIPartner."Create OUT SLSRPT" := true;
        BETFNEDIPartner.Modify();

        // [GIVEN] Consignment Item
        BETFNLibraryConsignment.CreateConsignmentItem(Item, ItemCategory, ItemVariant);

        // [GIVEN] Consignment Vendor with Consignment Condition
        Vendor.Get(Item."Vendor No.");
        Vendor."BET FN EDI Partner Code" := BETFNEDIPartner.Code;
        Vendor."BET FN Retail Consignment Type" := Vendor."BET FN Retail Consignment Type"::"Consignment (Inventory)";
        Vendor.Modify();
        BETFNLibraryConsignment.CreateVendorConsgtCondition(BETFNVendorConsgtCondition, Vendor."No.", WorkDate(), CalcDate('<+CW>', WorkDate()), 0.3);
        BETFNConsignmentMgt.UpateItemsAssignedConsignment(Vendor, false);

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        Location."BET FN Allow SalesInv ItemShpt" := true;
        Location.Modify();

        // [GIVEN] Sales invoice
        LibrarySales.CreateSalesHeader(SalesHeader, SalesHeader."Document Type"::Invoice, '');
        SalesHeader.Validate("Location Code", Location.Code);
        SalesHeader.Modify();
        Customer.Get(SalesHeader."Sell-to Customer No.");
        BETFNLibraryInventory.CreateVATPostingSetup(VATPostingSetup, Customer."VAT Bus. Posting Group", Item."VAT Prod. Posting Group", 0, '');
        BETFNLibrarySales.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Item, Item."No.", ItemVariant.Code, LibraryRandom.RandInt(100), Item."Unit Price");

        // [GIVEN] Post sales order as ship and invoice.
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [THEN]  Check that OUT SLSRPT Entry is created in EDI Export List
        BETFNEDIExportEntry.SetRange("EDI Export Entry Type", BETFNEDIExportEntry."EDI Export Entry Type"::"OUT SLSRPT");
        BETFNEDIExportEntry.SetRange("Item No.", Item."No.");
        Assert.RecordIsNotEmpty(BETFNEDIExportEntry);
    end;

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        BETFNLibraryEDI.EnableEDIDocumentProcessing();
        BETFNLibraryEDI.SetEDICurrency();
        BETFNHelpersSetup.SetBTEEDIMessageNames();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        BETFNLibraryWarehouse.SetupCentralWarehouseWholeSale(false, false, false, false, false);

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;
}