// [FEATURE] [Sales] [freight-costs]
codeunit 92026 "BET FN Freight Costs"
{
    Subtype = Test;

    trigger OnRun()
    begin
    end;

    var
        LibrarySales: Codeunit "Library - Sales";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryFreightCosts: Codeunit "BET FN Library - Freight Costs";
        isInitialized: Boolean;

    [Test]
    [HandlerFunctions('PackageMsgHandler')]
    procedure FreightCostsFromPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        ShipmentMethod: Record "Shipment Method";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        ShippingCost: Record "BET FN Shipping Cost";
    begin
        // beterna SKe 01.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment with calculated freight costs from packages.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Create new Shipping Agent with shipping costs = 10 for package with weight = 10.
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);
        LibraryFreightCosts.CreateShippingCosts(ShippingCost, ShippingCost."Type of Calculation"::Weight, ShippingAgent.Code, ShippingAgentServices.Code, '', '', 10, 10, ShippingCost."Inland/Abroad"::Inland);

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
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", ShippingCost.Costs);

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
        ShippingCost: Record "BET FN Shipping Cost";
        ShipmentMethod: Record "Shipment Method";
    begin
        // beterna SKe 01.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create a sales order with freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // [GIVEN] Create new Shipping Agent with Resource No..
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);
        LibraryFreightCosts.CreateShippingCosts(ShippingCost, ShippingCost."Type of Calculation"::Weight, ShippingAgent.Code, ShippingAgentServices.Code, '', '', 10, 10, ShippingCost."Inland/Abroad"::Inland);

        // [GIVEN] Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader, ShipmentMethod);

        // [GIVEN] Add freight cost sales line with unit pice = 10.
        Clear(SalesLine);
        LibrarySalesFN.CreateSalesLine_FN(SalesLine, SalesHeader, SalesLine.Type::Resource, ShippingAgent."BET FN Resource No", '', 1, 10);

        // [WHEN] Post sales order with warehouse shipment.
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", ShippingCost.Costs);
    end;

    [Test]
    procedure FreightCostsFromWhseShipment()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentServices: Record "Shipping Agent Services";
        WhseAdditionalCosts: Record "BET FN Warehouse Add Cst";
        ShipmentMethod: Record "Shipment Method";
    begin
        // beterna SKe 02.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment and add freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with whse shipment.
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true);
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

        // Create new Shipping Agent with Resource No.
        AddShippingAgentToSalesOrder(SalesHeader, ShippingAgent, ShippingAgentServices);

        // Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader, ShipmentMethod);

        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Add whse additional cost for whse shipment.
        LibraryFreightCosts.CreateWhseAdditionalCost(WhseAdditionalCosts, FindLastWhseShipmentNo(SalesHeader."No."), ShippingAgent."BET FN Resource No", 1, 10);

        // [WHEN] Post warehouse document as ship.
        FillQtyToShipInWarehouseDocument(SalesHeader."No.", 0);
        ShipWarehouseDocument(SalesHeader."No.", 0, true);

        // [THEN] Posted Whse Additional Costs with unit price = 10 must exist.
        FindPostedWhseAdditionalCosts(SalesHeader."No.", ShippingAgent."BET FN Resource No", 1, 10);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent."BET FN Resource No", 10);
    end;

    #region helpers

    local procedure AddShipmentMethodToSalesOrder(var SalesHeader: Record "Sales Header"; var ShipmentMethod: Record "Shipment Method");
    begin
        LibraryFreightCosts.CreateShipmentMethod(ShipmentMethod);
        SalesHeader.VALIDATE("Shipment Method Code", ShipmentMethod.Code);
        SalesHeader.Modify();
    end;

    local procedure AddShippingAgentToSalesOrder(var SalesHeader: Record "Sales Header"; var ShippingAgent: Record "Shipping Agent"; var ShippingAgentServices: Record "Shipping Agent Services")
    var
        ShippingTime: DateFormula;
    begin
        LibraryFreightCosts.CreateNewShippingAgentWithResourceNo(ShippingAgent);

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
        PackageHeader: Record "BET FN Package Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        GeneralScanMgt: Codeunit "BET FN General Scan Mgt";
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

        GeneralScanMgt.CreateManualPackage(WarehouseShipmentHeader, false, false);

        PackageHeader.Reset();
        PackageHeader.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
        PackageHeader.FindFirst();
        PackageHeader.Weight := Weight_P;
        PackageHeader.Modify();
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
        PostedWhseAdditionalCosts: Record "BET FN Posted Whse Add Cst";
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
    begin
        // Find posted additional costs.
        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("Source Document", PostedWhseShipmentLine."Source Document"::"Sales Order");
        PostedWhseShipmentLine.SetRange("Source No.", SalesOrderNo);
        PostedWhseShipmentLine.FindFirst();
        PostedWhseAdditionalCosts.Reset();
        PostedWhseAdditionalCosts.SetRange("Posted Warehouse Shipment No.", PostedWhseShipmentLine."No.");
        PostedWhseAdditionalCosts.FindFirst();
        PostedWhseAdditionalCosts.TestField("Is Freight", true);
        PostedWhseAdditionalCosts.TestField(Quantity, Qty_P);
        PostedWhseAdditionalCosts.TestField(Resource, ResourceNo);
        PostedWhseAdditionalCosts.TestField("Unit Price", UnitPrice_P);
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
        WhsePostShipmentFN: Codeunit "BET FN Warehouse Post Shpt";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // WA buchen
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        if LineNo_P > 0 then
            WarehouseShipmentLine.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine.FindFirst();

        WarehouseShipmentHeader.Get(WarehouseShipmentLine."No.");
        WhseShipmentRelease.Release(WarehouseShipmentHeader);

        WhsePostShipmentFN.BETFNSetCreateInvoice(CreateInvoice_P);
        WhsePostShipmentFN.Run(WarehouseShipmentLine);  // FN Buchungsfunktion
    end;

    #endregion helpers

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        InitializeBeFashion.EnableCompleteWhseShipment();
        InitializeBeFashion.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        InitializeBeFashion.DisableUniqueBinCode();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        isInitialized := true;
        Commit();
    end;

    [MessageHandler]
    procedure PackageMsgHandler(Message: Text)
    begin
    end;
}

