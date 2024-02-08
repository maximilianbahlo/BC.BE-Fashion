codeunit 92060 "BET FN Warehouse Shipment"
{

    Subtype = Test;
    TestPermissions = Disabled;

    var
        BETFNWarehouseShipment: Codeunit "BET FN Warehouse Shipment";
        Assert: Codeunit Assert;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        LibraryInventory: Codeunit "Library - Inventory";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryUtility: Codeunit "Library - Utility";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        LibraryPurchase: Codeunit "Library - Purchase";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        isInitialized: Boolean;

    [Test]
    procedure CheckWhseShipmentStatus()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // beterna SKe 25.01.2024
        // [FEATURE] [Sales]
        // [SCENARIO] Post an open warehouse shipment and check if fashion throws an error.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Activate Status = Release check in fashion setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := true;
        BETFNFashionSetup."Test Database" := true; // feature will only be available in test databases for now
        BETFNFashionSetup.Modify();

        // [WHEN] Post warehouse document
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        // [THEN] Expect error because posting of non-release warehouse shipments is not allowed
        asserterror BETFNLibrarySales.ShipWarehouseDocumentCronusWithoutRelease(SalesHeader."No.", 0, true);
    end;

    [Test]
    procedure CheckIfInvoiceWasCreatedAfterPostingWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        // beterna KCv 07.02.2024
        // [FEATURE] [Sales]
        // [SCENARIO] Post warehouse shipment and check if sales invoice was posted as well

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Activate test database check in fashion setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Test Database" := true; // feature will only be available in test databases for now
        BETFNFashionSetup.Modify();

        // [WHEN] Post warehouse document and check create/post invoice
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibrarySales.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice has been posted as well
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);
    end;

    [Test]
    procedure CheckIfInvoiceWasNotCreatedAfterPostingWhseShipment()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        // beterna KCv 07.02.2024
        // [FEATURE] [Sales]
        // [SCENARIO] Post warehouse shipment and check if sales invoice was not posted

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Activate test database check in fashion setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Test Database" := true; // feature will only be available in test databases for now
        BETFNFashionSetup.Modify();

        // [WHEN] Post warehouse document and don't create/post invoice
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibrarySales.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, false);

        // [THEN] Sales invoice has not been posted
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.RecordIsEmpty(SalesInvoiceHeader);
    end;

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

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

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

        // Do NOT use fashion warehouse posting codeunit
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Use FN Whse. Posting CODs" := false;
        BETFNFashionSetup.Modify();

        // Enable cronus whse shipment posting codeunit
        BETFNLibraryWhseShipment.EnableCronusWarehouseShipmentPosting();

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
