namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Warehouse.Setup;
using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using Microsoft.Sales.Customer;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Request;
using BeTerna.Fashion.Test.LazySetup;
using BEterna.Core.FeatureKey;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
codeunit 92060 "BET FN Warehouse Shipment"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        Assert: Codeunit Assert;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        isInitialized: Boolean;

    [Test]
    procedure CheckWhseShipmentStatus()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Location: Record Location;
        SalesHeader: Record "Sales Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Post an open warehouse shipment and check if fashion throws an error.

        // [GIVEN] Setup FN demonstration data.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        BETFNLibraryWhseShipment.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryWhseShipment.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Activate Status = Release check in fashion setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := true;
        BETFNFashionSetup.Modify();

        // [WHEN] Post warehouse document
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        // [THEN] Expect error because posting of non-release warehouse shipments is not allowed
        asserterror BETFNLibraryWhseShipment.ShipWarehouseDocumentCronusWithoutRelease(SalesHeader."No.", 0, true);
    end;

    [Test]
    procedure CheckIfInvoiceWasCreatedAfterPostingWhseShipment()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Post warehouse shipment and check if sales invoice was posted as well

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        BETFNLibraryWhseShipment.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryWhseShipment.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse document and check create/post invoice
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice has been posted as well
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);
    end;

    [Test]
    procedure CheckIfInvoiceWasNotCreatedAfterPostingWhseShipment()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Post warehouse shipment and check if sales invoice was not posted

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create warehouse shipment
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        BETFNLibraryWhseShipment.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        BETFNLibraryWhseShipment.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Post warehouse document and don't create/post invoice
        BETFNLibrarySales.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        BETFNLibraryWhseShipment.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, false);

        // [THEN] Sales invoice has not been posted
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.RecordIsEmpty(SalesInvoiceHeader);
    end;

    [Test]
    procedure CheckOverwriteExtDocNo_Cronus()
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        BinContent: Record "Bin Content";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
    begin
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check if external doc. no was overwritten on sales orders

        Initialize();

        // [GIVEN] Fashion Setup Overwrite External Document No.
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" := true;
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        BETFNLibrarySales.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        WarehouseShipmentHeader."External Document No." := '56789';
        WarehouseShipmentHeader.Modify();
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // Post Shipment
        BETFNLibraryWhseShipment.PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] External Document No. on Sales Orders has been overwritten
        SalesHeader.Get(SalesHeader."Document Type"::Order, SalesHeader."No.");
        SalesHeader.TestField("External Document No.", WarehouseShipmentHeader."External Document No.");
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader2."No.");
        SalesHeader2.TestField("External Document No.", WarehouseShipmentHeader."External Document No.");

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure CheckDontOverwriteExtDocNo_Cronus()
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        BinContent: Record "Bin Content";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
    begin
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Post warehouse shipment and check if external doc. no was not overwritten on sales orders

        Initialize();

        // [GIVEN] Fashion Setup don't Overwrite External Document No.
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" := false;
        BETFNFashionSetup."Check Sales Doc. Unit Price" := false;
        BETFNFashionSetup.Modify();

        // [GIVEN] Location
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(BETFNLibrarySales.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        BETFNLibrarySales.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        WarehouseShipmentHeader."External Document No." := '56789';
        WarehouseShipmentHeader.Modify();
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

        // Set Bin to first Bin Content
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            BinContent.Reset();
            BinContent.SetRange("Location Code", WarehouseShipmentLine."Location Code");
            BinContent.SetRange("Item No.", WarehouseShipmentLine."Item No.");
            BinContent.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
            BinContent.FindFirst();
            WarehouseShipmentLine.Validate("Bin Code", BinContent."Bin Code");
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;

        // Post Shipment
        BETFNLibraryWhseShipment.PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] External Document No. on Sales Order has not been overwritten
        SalesHeader.Get(SalesHeader."Document Type"::Order, SalesHeader."No.");
        SalesHeader.TestField("External Document No.", '12345');
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader2."No.");
        SalesHeader2.TestField("External Document No.", '54321');

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    /// <summary>
    /// Returns true for confirm
    /// </summary>
    [ConfirmHandler]
    procedure ConfirmHandlerTrue(Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        FeatureKeyFacade: Codeunit "Feature Key Facade";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if isInitialized then
            exit;

        FeatureKeyFacade.EnableFeatureSilently(Enum::"Feature Key"::"BET FN Cronus Warehouse Posting", false);

        // use v16 price calculation
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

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
        BETFNFashionSetup.Validate(Allocations, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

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
