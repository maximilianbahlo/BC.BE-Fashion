namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Sales;
using System.TestLibraries.Utilities;
using Microsoft.Sales.Document;
using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
// [FEATURE] [Sales] [freight-costs]
codeunit 92026 "Freight Costs ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        FreightCosts: Codeunit "FreightCostsFactory";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        DefaultShipmentLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure FreightCostsFromPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        ShipmentMethod: Record "Shipment Method";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        BETFNShippingCost: Record "BET FN Ship. Cost";
    begin
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment with calculated freight costs from packages.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Create new Shipping Agent with shipping costs = 10 for package with weight = 10.
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);
        FreightCosts.CreateShippingCosts(BETFNShippingCost, BETFNShippingCost."Type of Calculation"::Weight, ShippingAgent.Code, ShippingAgentServices.Code, '', SalesHeader."Ship-to Country/Region Code", 10, 10, BETFNShippingCost."Inland/Abroad"::Inland);

        // [GIVEN] Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader, ShipmentMethod);

        // [GIVEN] Create warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Create package with weight = 9 and post whse shipment.
        CreateSinglePackageForWhseShipment(SalesHeader."No.", 9, ShipmentMethod.Code);
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice must exist with freight costs = 10.
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", BETFNShippingCost.Costs);

        // [THEN] Posted Whse Additional Costs for 1 package with unit price = 10 must exist.
        FindPostedWhseAdditionalCosts(SalesHeader."No.", ShippingAgent."BET FN Resource No", 1, 10);
    end;

    [Test]
    procedure FreightCostsFromSalesOrder()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        BETFNShippingCost: Record "BET FN Ship. Cost";
        ShipmentMethod: Record "Shipment Method";
    begin
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create a sales order with freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Create new Shipping Agent with Resource No..
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);
        FreightCosts.CreateShippingCosts(BETFNShippingCost, BETFNShippingCost."Type of Calculation"::Weight, ShippingAgent.Code, ShippingAgentServices.Code, '', '', 10, 10, BETFNShippingCost."Inland/Abroad"::Inland);

        // [GIVEN] Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader, ShipmentMethod);

        // [GIVEN] Add freight cost sales line with unit pice = 10.
        Clear(SalesLine);
#pragma warning disable AL0603
        SalesScenario.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Resource, ShippingAgent."BET FN Resource No", '', 1, 10);
#pragma warning restore AL0603

        // [WHEN] Post sales order with warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", BETFNShippingCost.Costs);
    end;

    [Test]
    procedure FreightCostsFromWhseShipment()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        BETFNWarehouseAddCst: Record "BET FN Warehouse Add Cst";
        ShipmentMethod: Record "Shipment Method";
    begin
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment and add freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with whse shipment.
        Location.Get(GetDefaultShipmentLocationCode());
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // Create new Shipping Agent with Resource No.
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);

        // Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader, ShipmentMethod);

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Add whse additional cost for whse shipment.
        FreightCosts.CreateWhseAdditionalCost(BETFNWarehouseAddCst, FindLastWhseShipmentNo(SalesHeader."No."), ShippingAgent."BET FN Resource No", 1, 10);

        // [WHEN] Post warehouse document as ship.
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Posted Whse Additional Costs with unit price = 10 must exist.
        FindPostedWhseAdditionalCosts(SalesHeader."No.", ShippingAgent."BET FN Resource No", 1, 10);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", 10);
    end;

    #region helpers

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

    local procedure AddShipmentMethodToSalesOrder(var SalesHeader: Record "Sales Header"; var ShipmentMethod: Record "Shipment Method");
    begin
        FreightCosts.CreateShipmentMethod(ShipmentMethod);
        SalesHeader.Validate("Shipment Method Code", ShipmentMethod.Code);
        SalesHeader.Modify();
    end;

    local procedure AddShippingAgentToSalesOrder(var SalesHeader: Record "Sales Header"; var ShippingAgent: Record "Shipping Agent"; var ShippingAgentServices: Record "Shipping Agent Services")
    var
        ShippingTime: DateFormula;
    begin
        FreightCosts.CreateNewShippingAgentWithResourceNo(ShippingAgent);

        Evaluate(ShippingTime, '<1d>');
        LibraryInventory.CreateShippingAgentService(ShippingAgentServices, ShippingAgent.Code, ShippingTime);
        SalesHeader.Validate("Shipping Agent Code", ShippingAgent.Code);
        SalesHeader.Validate("Shipping Agent Service Code", ShippingAgentServices.Code);
        SalesHeader.Modify();
    end;

    local procedure FindLastWhseShipmentNo(SalesOrderNo: Code[20]): Code[20]
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
        WarehouseShipmentLine.SetRange("Source No.", SalesOrderNo);
        WarehouseShipmentLine.FindLast();
        exit(WarehouseShipmentLine."No.");
    end;

    local procedure CreateSinglePackageForWhseShipment(SalesOrderNo: Code[20]; Weight_P: Decimal; ShipMethodCode_P: Code[10])
    var
        BETFNPackageHeader: Record "BET FN Package Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNGeneralScanMgt: Codeunit "BET FN General Scan Mgt";
    begin
        // Create a single package for a warehouse shipment.
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Document", WarehouseShipmentLine."Source Document"::"Sales Order");
        WarehouseShipmentLine.SetRange("Source No.", SalesOrderNo);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("BET FN Quantity For Manual Pkg", WarehouseShipmentLine.Quantity);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WarehouseShipmentHeader.Validate("Shipment Method Code", ShipMethodCode_P);

        BETFNGeneralScanMgt.CreateManualPackage(WarehouseShipmentHeader, false, false);

        BETFNPackageHeader.Reset();
        BETFNPackageHeader.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
        BETFNPackageHeader.FindFirst();
        BETFNPackageHeader.Weight := Weight_P;
        BETFNPackageHeader.Modify();
    end;

    local procedure FindFreightCostsSalesLine(ResourceNo: Code[20]; UnitPrice_P: Decimal)
    var
        SalesLine: Record "Sales Line";
    begin
        // Find freight cost sales line.
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Invoice);
        SalesLine.SetRange(Type, SalesLine.Type::Resource);
        SalesLine.SetRange("No.", ResourceNo);
        SalesLine.FindFirst();
        SalesLine.TestField("Unit Price", UnitPrice_P);
    end;

    local procedure FindPostedWhseAdditionalCosts(SalesOrderNo: Code[20]; ResourceNo: Code[20]; Qty_P: Decimal; UnitPrice_P: Decimal)
    var
        BETFNPostedWhseAddCst: Record "BET FN Posted Whse Add Cst";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        // Find posted additional costs.
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Document", PostedWhseShipmentLine."Source Document"::"Sales Order");
        PostedWhseShipmentLine.SetRange("Source No.", SalesOrderNo);
        PostedWhseShipmentLine.FindFirst();
        BETFNPostedWhseAddCst.Reset();
        BETFNPostedWhseAddCst.SetRange("Posted Warehouse Shipment No.", PostedWhseShipmentLine."No.");
        BETFNPostedWhseAddCst.FindFirst();
        BETFNPostedWhseAddCst.TestField("Is Freight", true);
        BETFNPostedWhseAddCst.TestField(Quantity, Qty_P);
        BETFNPostedWhseAddCst.TestField(Resource, ResourceNo);
        BETFNPostedWhseAddCst.TestField("Unit Price", UnitPrice_P);
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.Validate("Qty. to Ship", WarehouseShipmentLine.Quantity);
            WarehouseShipmentLine.Modify();
        until WarehouseShipmentLine.Next() = 0;
    end;

    local procedure ShipWarehouseDocument(DocumentNo: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETFNWarehousePostShpt: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // WA buchen
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        BETFNWarehousePostShpt.BETFNSetCreateInvoice(CreateInvoice_P);
        BETFNWarehousePostShpt.Run(WarehouseShipmentLine);  // FN Buchungsfunktion
    end;

    #endregion helpers

    #region handlers

    [MessageHandler]
    procedure PackageMsgHandler(_Message: Text)
    begin
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(_Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        SalesHeader: Record "Sales Header";
        LibraryERM: Codeunit "Library - ERM";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // use v16 price calculation
        LibraryPriceCalculation.AllowEditingActiveSalesPrice();
        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No. Series
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate(Packages, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        BETFNHelpersSetup.EnableCompleteWhseShipment();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        BETFNHelpersSetup.DeleteItemJournalLines();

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




