// [FEATURE] [Sales] [FN WHS] [Package]
codeunit 92018 "BET FN Package"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    [Test]
    procedure FillWhseShipmentWithManualPackageQty()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        EmptyLbl: Label '%1 empty', Comment = '%1';
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and propose quantites for manual package

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(FALSE);
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Propose quantites for manual package
        LibrarySalesFN.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        LibraryPackageFN.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);

        // [THEN] "Quantity for manual Package" must be filled
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            Assert.AreEqual(WarehouseShipmentLine.Quantity, WarehouseShipmentLine."BET FN Quantity For Manual Pkg", StrSubstNo(EmptyLbl, WarehouseShipmentLine.FieldCaption("BET FN Quantity For Manual Pkg")));
        until WarehouseShipmentLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure CreateWhseShipmentWithManualPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        EmptyLbl: Label '%1 empty', Comment = '%1';
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and create manual package

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(FALSE);
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Create manual package
        LibrarySalesFN.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        LibraryPackageFN.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        LibraryPackageFN.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

        // [THEN] "Quantity for manual Package" must be filled
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            WarehouseShipmentLine.CalcFields("BET FN Quantity In Package");
            Assert.AreEqual(WarehouseShipmentLine.Quantity, WarehouseShipmentLine."BET FN Quantity In Package", StrSubstNo(EmptyLbl, WarehouseShipmentLine.FieldCaption("BET FN Quantity For Manual Pkg")));
        until WarehouseShipmentLine.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure PostWhseShipmentWithManualPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        PackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Post whse. shipment and create manual package. Check if package archive does exist.

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(FALSE);
        LibraryWarehouse.CreateLocationWMS(Location, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN.CreateSalesOrder_FN(SalesHeader, Location.Code, FALSE, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Create manual package
        LibrarySalesFN.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        LibraryPackageFN.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        LibraryPackageFN.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

        // [WHEN] Post warehouse shipment
        LibrarySalesFN.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Package archive must exist
        PackageHeaderArchive.Reset();
        PackageHeaderArchive.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
        Assert.RecordIsNotEmpty(PackageHeaderArchive);
    end;

    #region handler

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
        // Handles Message
        ;
    end;

    #endregion handler

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion.DeleteItemJournalLines();

        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        LibrarySetupStorage.Save(DATABASE::"Purchases & Payables Setup");
        isInitialized := TRUE;
        Commit();
    end;

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibrarySales: Codeunit "Library - Sales";
        LibrarySalesFN: Codeunit "BET FN Library - Sales";
        LibraryPackageFN: Codeunit "BET FN Library - Package";
        isInitialized: Boolean;

}
