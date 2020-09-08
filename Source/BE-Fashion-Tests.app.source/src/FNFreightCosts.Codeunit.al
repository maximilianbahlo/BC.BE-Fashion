codeunit 92026 "FN Freight Costs"
{
    Subtype = Test;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [freight-costs]
    end;

    var
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryInventory_GC: Codeunit "Library - Inventory";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryFreightCosts_GC: Codeunit "Library - Freight Costs";
        isInitialized: Boolean;

    [Test]
    [HandlerFunctions('PackageMsgHandler')]
    procedure FreightCostsFromPackage()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        ShipmentMethod_LT: Record "Shipment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        ShippingCost_LT: Record "Shipping Cost";
    begin
        // beterna SKe 01.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment with calculated freight costs from packages.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // [GIVEN] Create new Shipping Agent with shipping costs = 10 for package with weight = 10.
        AddShippingAgentToSalesOrder(SalesHeader_LT, ShippingAgent_LT, ShippingAgentServices_LT);
        LibraryFreightCosts_GC.CreateShippingCosts(ShippingCost_LT, ShippingCost_LT."Type of Calculation"::Weight, ShippingAgent_LT.Code, ShippingAgentServices_LT.Code, '', '', 10, 10, ShippingCost_LT."Inland/Abroad"::Inland);

        // [GIVEN] Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader_LT, ShipmentMethod_LT);

        // [GIVEN] Create warehouse shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Create package with weight = 9 and post whse shipment.
        CreateSinglePackageForWhseShipment(SalesHeader_LT."No.", 9, ShipmentMethod_LT.Code);
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, true);

        // [THEN] Sales invoice must exist with freight costs = 10.
        FindFreightCostsSalesLine(ShippingAgent_LT."Resource No.", ShippingCost_LT.Costs);

        // [THEN] Posted Whse Additional Costs for 1 package with unit price = 10 must exist.
        FindPostedWhseAdditionalCosts(SalesHeader_LT."No.", ShippingAgent_LT."Resource No.", 1, 10);
    end;

    [Test]
    procedure FreightCostsFromSalesOrder()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        ShippingCost_LT: Record "Shipping Cost";
        ShipmentMethod_LT: Record "Shipment Method";
    begin
        // beterna SKe 01.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create a sales order with freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // [GIVEN] Create new Shipping Agent with Resource No..
        AddShippingAgentToSalesOrder(SalesHeader_LT, ShippingAgent_LT, ShippingAgentServices_LT);
        LibraryFreightCosts_GC.CreateShippingCosts(ShippingCost_LT, ShippingCost_LT."Type of Calculation"::Weight, ShippingAgent_LT.Code, ShippingAgentServices_LT.Code, '', '', 10, 10, ShippingCost_LT."Inland/Abroad"::Inland);

        // [GIVEN] Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader_LT, ShipmentMethod_LT);

        // [GIVEN] Add freight cost sales line with unit pice = 10.
        Clear(SalesLine_LT);
        LibrarySalesFN_GC.CreateSalesLine_FN(SalesLine_LT, SalesHeader_LT, SalesLine_LT.Type::Resource, ShippingAgent_LT."Resource No.", '', 1, 10);

        // [WHEN] Post sales order with warehouse shipment.
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, true);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent_LT."Resource No.", ShippingCost_LT.Costs);
    end;

    [Test]
    procedure FreightCostsFromWhseShipment()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        ShippingAgent_LT: Record "Shipping Agent";
        ShippingAgentServices_LT: Record "Shipping Agent Services";
        WhseAdditionalCosts_LT: Record "Whse. Additional Costs";
        ShipmentMethod_LT: Record "Shipment Method";
    begin
        // beterna SKe 02.09.2020
        // [FEATURE] [Sales] [freight-costs]
        // [SCENARIO] Create whse shipment and add freight costs.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create sales order with whse shipment.
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, false, false, false, false, true);
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, false, '');

        // Create new Shipping Agent with Resource No.
        AddShippingAgentToSalesOrder(SalesHeader_LT, ShippingAgent_LT, ShippingAgentServices_LT);

        // Create shipment method with "Calculate Freight".
        AddShipmentMethodToSalesOrder(SalesHeader_LT, ShipmentMethod_LT);

        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [GIVEN] Add whse additional cost for whse shipment.
        LibraryFreightCosts_GC.CreateWhseAdditionalCost(WhseAdditionalCosts_LT, FindLastWhseShipmentNo(SalesHeader_LT."No."), ShippingAgent_LT."Resource No.", 1, 10);

        // [WHEN] Post warehouse document as ship.
        FillQtyToShipInWarehouseDocument(SalesHeader_LT."No.", 0);
        ShipWarehouseDocument(SalesHeader_LT."No.", 0, true);

        // [THEN] Posted Whse Additional Costs with unit price = 10 must exist.
        FindPostedWhseAdditionalCosts(SalesHeader_LT."No.", ShippingAgent_LT."Resource No.", 1, 10);

        // [THEN] Sales invoice line with freight costs = 10 must exist.
        FindFreightCostsSalesLine(ShippingAgent_LT."Resource No.", 10);
    end;

    // helpers

    [Normal]
    local procedure AddShipmentMethodToSalesOrder(var SalesHeader_PT: Record "Sales Header"; var ShipmentMethod_PT: Record "Shipment Method");
    begin
        LibraryFreightCosts_GC.CreateShipmentMethod(ShipmentMethod_PT);
        SalesHeader_PT.VALIDATE("Shipment Method Code", ShipmentMethod_PT.Code);
        SalesHeader_PT.Modify();
    end;

    [Normal]
    local procedure AddShippingAgentToSalesOrder(var SalesHeader_PT: Record "Sales Header"; var ShippingAgent_PT: Record "Shipping Agent"; var ShippingAgentServices_PT: Record "Shipping Agent Services")
    var
        ShippingTime_L: DateFormula;
    begin
        LibraryFreightCosts_GC.CreateNewShippingAgentWithResourceNo(ShippingAgent_PT);

        Evaluate(ShippingTime_L, '<1d>');
        LibraryInventory_GC.CreateShippingAgentService(ShippingAgentServices_PT, ShippingAgent_PT.Code, ShippingTime_L);
        SalesHeader_PT.Validate("Shipping Agent Code", ShippingAgent_PT.Code);
        SalesHeader_PT.Validate("Shipping Agent Service Code", ShippingAgentServices_PT.Code);
        SalesHeader_PT.Modify();
    end;

    [Normal]
    local procedure FindLastWhseShipmentNo(SalesOrderNo_P: Code[20]): Code[20]
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesOrderNo_P);
        WarehouseShipmentLine_LT.FindLast();
        exit(WarehouseShipmentLine_LT."No.");
    end;

    [Normal]
    local procedure CreateSinglePackageForWhseShipment(SalesOrderNo_P: Code[20]; Weight_P: Decimal; ShipMethodCode_P: Code[10])
    var
        PackageHeader_LT: Record "Package Header";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        ScanMgt_LC: Codeunit "General Scan Mgt.";
    begin
        // Create a single package for a warehouse shipment.
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source Document", WarehouseShipmentLine_LT."Source Document"::"Sales Order");
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesOrderNo_P);
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Validate("Quantity for manual Package", WarehouseShipmentLine_LT.Quantity);
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;
        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WarehouseShipmentHeader_LT.Validate("Shipment Method Code", ShipMethodCode_P);

        ScanMgt_LC.CreateManualPackage(WarehouseShipmentHeader_LT, false, false);

        PackageHeader_LT.Reset();
        PackageHeader_LT.SetRange("Shipment No.", WarehouseShipmentHeader_LT."No.");
        PackageHeader_LT.FindFirst();
        PackageHeader_LT.Weight := Weight_P;
        PackageHeader_LT.Modify();
    end;

    [Normal]
    local procedure FindFreightCostsSalesLine(ResourceNo_P: Code[20]; UnitPrice_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Find freight cost sales line.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Invoice);
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Resource);
        SalesLine_LT.SetRange("No.", ResourceNo_P);
        SalesLine_LT.FindFirst();
        SalesLine_LT.TestField("Unit Price", UnitPrice_P);
    end;

    [Normal]
    local procedure FindPostedWhseAdditionalCosts(SalesOrderNo_P: Code[20]; ResourceNo_P: Code[20]; Qty_P: Decimal; UnitPrice_P: Decimal)
    var
        PostedWhseAdditionalCosts_LT: Record "Posted Whse. Additional Costs";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        // Find posted additional costs.
        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("Source Document", PostedWhseShipmentLine_LT."Source Document"::"Sales Order");
        PostedWhseShipmentLine_LT.SetRange("Source No.", SalesOrderNo_P);
        PostedWhseShipmentLine_LT.FindFirst();
        PostedWhseAdditionalCosts_LT.Reset();
        PostedWhseAdditionalCosts_LT.SetRange("Posted Warehouse Shipment No.", PostedWhseShipmentLine_LT."No.");
        PostedWhseAdditionalCosts_LT.FindFirst();
        PostedWhseAdditionalCosts_LT.TestField("Is Freight", true);
        PostedWhseAdditionalCosts_LT.TestField(Quantity, Qty_P);
        PostedWhseAdditionalCosts_LT.TestField(Resource, ResourceNo_P);
        PostedWhseAdditionalCosts_LT.TestField("Unit Price", UnitPrice_P);
    end;

    local procedure FillQtyToShipInWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // Menge zu liefern füllen - FN initialisiert diese im Gegensatz zu CRONUS mit 0
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        if LineNo_P > 0 then
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.Validate("Qty. to Ship", WarehouseShipmentLine_LT.Quantity);
            WarehouseShipmentLine_LT.Modify();
        until WarehouseShipmentLine_LT.Next() = 0;
    end;

    local procedure ShipWarehouseDocument(DocumentNo_P: Code[20]; LineNo_P: Integer; CreateInvoice_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WhsePostShipmentFN_LC: Codeunit "Whse.-Post Shipment FN";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        // WA buchen
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        if LineNo_P > 0 then
            WarehouseShipmentLine_LT.SetRange("Source Line No.", LineNo_P);
        WarehouseShipmentLine_LT.FindFirst();

        WarehouseShipmentHeader_LT.Get(WarehouseShipmentLine_LT."No.");
        WhseShipmentRelease.Release(WarehouseShipmentHeader_LT);

        WhsePostShipmentFN_LC.SetCreateInvoice_FN(CreateInvoice_P);
        WhsePostShipmentFN_LC.Run(WarehouseShipmentLine_LT);  // FN Buchungsfunktion
    end;

    local procedure Initialize()
    var
        FashionSetup_LT: Record "Fashion Setup";
        SalesHeader: Record "Sales Header";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if isInitialized then
            exit;

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        FashionSetup_LT.Get();
        FashionSetup_LT."Complete Whse. Shipment" := false;
        FashionSetup_LT.Modify();
        InitializeBeFashion_LC.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        InitializeBeFashion_LC.DisableUniqueBinCode();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines();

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

