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
codeunit 92060 "Warehouse Shipment ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        WarehouseEmployee: Record "Warehouse Employee";
        Assert: Codeunit Assert;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        SalesScenario: Codeunit "SalesScenario";
        WhseShipmentScenario: Codeunit "WhseShipmentScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        DefaultShipmentLocationCode: Code[10];
        DefaultBinMandatoryShipmentLocationCode: Code[10];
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
        CreateReleasedWarehouseShipmentScenario(SalesHeader, Location);

        // [GIVEN] Activate Status = Release check in fashion setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Whse. Ship. Status" := true;
        BETFNFashionSetup.Modify();

        // [WHEN] Post warehouse document
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);

        // [THEN] Expect error because posting of non-release warehouse shipments is not allowed
        asserterror WhseShipmentScenario.ShipWarehouseDocumentCronusWithoutRelease(SalesHeader."No.", 0, true);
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
        CreateReleasedWarehouseShipmentScenario(SalesHeader, Location);

        // [WHEN] Post warehouse document and check create/post invoice
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice has been posted as well
        SalesInvoiceHeader.SetRange("Order No.", SalesHeader."No.");
        Assert.RecordIsNotEmpty(SalesInvoiceHeader);
    end;

    [Test]
    procedure CheckIfInvoiceWasCreatedAfterPostingWhseShipmentWithMultipleSourceDocuments()
    var
        Location: Record Location;
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        SalesHeader2: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        BinContent: Record "Bin Content";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseSourceFilter: Record "Warehouse Source Filter";
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Post warehouse shipment with multiple source sales orders and create invoices for all included orders.

        // [GIVEN] Setup FN demonstration data
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Two released sales orders for the same customer on a bin mandatory shipment location
        Location.Get(GetDefaultBinMandatoryShipmentLocationCode());
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        Customer.Get(SalesScenario.CreateCustomerNo());

        SalesHeader.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader2.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, Customer."No.");
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);

        // [GIVEN] One warehouse shipment containing both source orders
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
        LibraryWarehouse.CreateWarehouseSourceFilter(WarehouseSourceFilter, WarehouseSourceFilter.Type::Outbound);
        WarehouseSourceFilter.Validate("Source No. Filter", SalesHeader."No." + '|' + SalesHeader2."No.");
        WarehouseSourceFilter.Modify();
        LibraryWarehouse.GetSourceDocumentsShipment(WarehouseShipmentHeader, WarehouseSourceFilter, SalesHeader."Location Code");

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

        // [WHEN] Post warehouse shipment and create invoices
        WhseShipmentScenario.PostWarehouseShipment(WarehouseShipmentHeader."No.", true);

        // [THEN] Both source orders have been shipped and invoiced
        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetFilter("Order No.", SalesHeader."No." + '|' + SalesHeader2."No.");
        Assert.RecordCount(SalesShipmentHeader, 2);
        SalesShipmentHeader.FindSet();
        repeat
            SalesShipmentHeader.CalcFields("BET FN Not Complete In Invoice");
            SalesShipmentHeader.TestField("BET FN Not Complete In Invoice", false);

            SalesShipmentLine.Reset();
            SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
            SalesShipmentLine.FindSet();
            repeat
                SalesShipmentLine.TestField("BET FN Complete In Invoice", true);
            until SalesShipmentLine.Next() = 0;
        until SalesShipmentHeader.Next() = 0;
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
        CreateReleasedWarehouseShipmentScenario(SalesHeader, Location);

        // [WHEN] Post warehouse document and don't create/post invoice
        SalesScenario.FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        WhseShipmentScenario.ShipWarehouseDocumentCronus(SalesHeader."No.", 0, false);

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
        Location.Get(GetDefaultBinMandatoryShipmentLocationCode());
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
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
        WhseShipmentScenario.PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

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
        Location.Get(GetDefaultBinMandatoryShipmentLocationCode());
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);

        // [GIVEN] Customer
        Customer.Get(SalesScenario.CreateCustomerNo());

        // [GIVEN] Sales Orders for the same Customer on same location with different external document nos.
        SalesHeader.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, true, Customer."No.");
        SalesHeader."External Document No." := '12345';
        SalesHeader.Modify();
        SalesHeader2.SetHideValidationDialog(true);
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader2, Location.Code, true, Customer."No.");
        SalesHeader2."External Document No." := '54321';
        SalesHeader2.Modify();

        // [WHEN] Create and Post Warehouse Shipment for multiple Sales Orders with different External Document No.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader2);
        SalesScenario.CreateWarehouseShipmentHeader_FN(WarehouseShipmentHeader, SalesHeader."Location Code");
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
        WhseShipmentScenario.PostWarehouseShipment(WarehouseShipmentHeader."No.", false);

        // [THEN] External Document No. on Sales Order has not been overwritten
        SalesHeader.Get(SalesHeader."Document Type"::Order, SalesHeader."No.");
        SalesHeader.TestField("External Document No.", '12345');
        SalesHeader2.Get(SalesHeader2."Document Type"::Order, SalesHeader2."No.");
        SalesHeader2.TestField("External Document No.", '54321');

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
        BETFNHelpersSetup.DisableFNWhseEntryPosting();
    end;

    [Test]
    procedure CreateWhseShipmentFromSalesOrderPage_FiltersFutureShipmentDate()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNPickingProposalLine: Record "BET FN Picking Proposal Line";
        BETFNPickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
        EligibleLineNo: Integer;
        IneligibleLineNo: Integer;
        SalesLineCountErr: Label 'Expected exactly 2 item sales lines for sales order %1.', Comment = '%1';
    begin
        // [FEATURE] [Sales] [FN WHS]
        // [SCENARIO] Create warehouse shipment from sales order page method and verify only lines with Shipment Date <= WorkDate are allocated and shipped.

        // [GIVEN] Setup and a released sales order with two item lines
        Initialize();
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '', 2);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        Assert.RecordCount(SalesLine, 2);

        SalesLine.FindFirst();
        EligibleLineNo := SalesLine."Line No.";
        SalesLine.Validate("Shipment Date", WorkDate());
        SalesLine.Modify();

        SalesLine.FindLast();
        IneligibleLineNo := SalesLine."Line No.";
        SalesLine.Validate("Shipment Date", WorkDate() + 1);
        SalesLine.Modify();

        if EligibleLineNo = IneligibleLineNo then
            Error(SalesLineCountErr, SalesHeader."No.");

        WhseShipmentScenario.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);

        // [WHEN] Create picking proposal/warehouse shipment from the sales order page-specific method
        BETFNPickingProposalMgt.CreatePickingPropFromSalesOrderFromSalesOrderPage(SalesHeader, false, false, false);

        // [THEN] Only the line with Shipment Date <= WorkDate is allocated
        BETFNPickingProposalLine.Reset();
        BETFNPickingProposalLine.SetRange("Source Type", Database::"Sales Line");
        BETFNPickingProposalLine.SetRange("Source Subtype", SalesHeader."Document Type");
        BETFNPickingProposalLine.SetRange("Source No.", SalesHeader."No.");
        BETFNPickingProposalLine.SetRange("Source Line No.", EligibleLineNo);
        Assert.RecordIsNotEmpty(BETFNPickingProposalLine);

        BETFNPickingProposalLine.SetRange("Source Line No.", IneligibleLineNo);
        Assert.RecordIsEmpty(BETFNPickingProposalLine);

        // [THEN] Only the line with Shipment Date <= WorkDate is added to warehouse shipment
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source Subtype", SalesHeader."Document Type");
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        Assert.RecordCount(WarehouseShipmentLine, 1);

        WarehouseShipmentLine.SetRange("Source Line No.", EligibleLineNo);
        Assert.RecordIsNotEmpty(WarehouseShipmentLine);

        WarehouseShipmentLine.SetRange("Source Line No.", IneligibleLineNo);
        Assert.RecordIsEmpty(WarehouseShipmentLine);

        // [TEARDOWN]
        LibrarySales.SetStockoutWarning(true);
    end;

    /// <summary>
    /// Returns true for confirm
    /// </summary>
    [ConfirmHandler]
    procedure ConfirmHandlerTrue(_Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;

    local procedure CreateReleasedWarehouseShipmentScenario(var SalesHeader: Record "Sales Header"; var Location: Record Location)
    begin
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        WhseShipmentScenario.CreateInventory(SalesHeader);
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        WhseShipmentScenario.CreateWhseShipmentFromSO(SalesHeader);
    end;

    local procedure GetDefaultShipmentLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultShipmentLocationCode <> '' then
            exit(DefaultShipmentLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        DefaultShipmentLocationCode := Location.Code;
        exit(DefaultShipmentLocationCode);
    end;

    local procedure GetDefaultBinMandatoryShipmentLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultBinMandatoryShipmentLocationCode <> '' then
            exit(DefaultBinMandatoryShipmentLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, true);
        DefaultBinMandatoryShipmentLocationCode := Location.Code;
        exit(DefaultBinMandatoryShipmentLocationCode);
    end;

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNLazySetup: Codeunit "LazySetupFixture";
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

        BETFNFashionSetup.Get();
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


