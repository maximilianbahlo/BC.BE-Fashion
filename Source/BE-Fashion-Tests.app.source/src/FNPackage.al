codeunit 92018 "FN Package"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
        // [FEATURE] [Sales] [FN WHS] [Package]
    end;

    [Test]
    procedure FillWhseShipmentWithManualPackageQty()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and propose quantites for manual package

        Initialize;

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales_GC.SetStockoutWarning(FALSE);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Propose quantites for manual package
        LibrarySalesFN_GC.GetFirstWhseShipmentForSalesOrder(SalesHeader_LT."No.", WarehouseShipmentHeader_LT);
        LibraryPackageFN_GC.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader_LT);

        // [THEN] "Quantity for manual Package" must be filled
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.FindSet();
        repeat
            Assert_GC.AreEqual(WarehouseShipmentLine_LT.Quantity, WarehouseShipmentLine_LT."Quantity for manual Package", StrSubstNo('%1 empty', WarehouseShipmentLine_LT.FieldCaption("Quantity for manual Package")));
        until WarehouseShipmentLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure CreateWhseShipmentWithManualPackage()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and create manual package

        Initialize;

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales_GC.SetStockoutWarning(FALSE);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [WHEN] Create manual package
        LibrarySalesFN_GC.GetFirstWhseShipmentForSalesOrder(SalesHeader_LT."No.", WarehouseShipmentHeader_LT);
        LibraryPackageFN_GC.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader_LT);
        LibraryPackageFN_GC.CreateManualPackageForWhseShipment(WarehouseShipmentHeader_LT);

        // [THEN] "Quantity for manual Package" must be filled
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
        WarehouseShipmentLine_LT.FindSet();
        repeat
            WarehouseShipmentLine_LT.CalcFields("Quantity in Package");
            Assert_GC.AreEqual(WarehouseShipmentLine_LT.Quantity, WarehouseShipmentLine_LT."Quantity in Package", StrSubstNo('%1 empty', WarehouseShipmentLine_LT.FieldCaption("Quantity for manual Package")));
        until WarehouseShipmentLine_LT.Next() = 0;
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure PostWhseShipmentWithManualPackage()
    var
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PackageHeaderArchive_LT: Record "Package Header Archive";
        PostedSaleShipmentNo_L: Code[20];
    begin
        // beterna SKe 29.05.2019
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Post whse. shipment and create manual package. Check if package archive does exist.

        Initialize;

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales_GC.SetStockoutWarning(FALSE);
        LibraryWarehouse_GC.CreateLocationWMS(Location_LT, FALSE, FALSE, FALSE, FALSE, TRUE); // Location with Shipment
        LibrarySalesFN_GC.CreateSalesOrder_FN(SalesHeader_LT, Location_LT.Code, FALSE, '');
        LibrarySales_GC.ReleaseSalesDocument(SalesHeader_LT);
        LibraryWarehouse_GC.CreateWhseShipmentFromSO(SalesHeader_LT);

        // [GIVEN] Create manual package
        LibrarySalesFN_GC.GetFirstWhseShipmentForSalesOrder(SalesHeader_LT."No.", WarehouseShipmentHeader_LT);
        LibraryPackageFN_GC.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader_LT);
        LibraryPackageFN_GC.CreateManualPackageForWhseShipment(WarehouseShipmentHeader_LT);

        // [WHEN] Post warehouse shipment
        LibrarySalesFN_GC.ShipWarehouseDocument(SalesHeader_LT."No.", 0, false);

        // [THEN] Package archive must exist
        PackageHeaderArchive_LT.Reset();
        PackageHeaderArchive_LT.SetRange("Shipment No.", WarehouseShipmentHeader_LT."No.");
        if not PackageHeaderArchive_LT.FindFirst() then
            Assert_GC.AssertNothingInsideFilter();
    end;

    local procedure Initialize()
    var
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        PurchaseHeader: Record "Purchase Header";
    begin
        LibraryVariableStorage.Clear;
        LibrarySetupStorage.Restore;
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId);
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId);

        // Lazy Setup.
        IF isInitialized THEN
            EXIT;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks;

        // Keine VK-Preis-Prüfung für Zugänge
        InitializeBeFashion_LC.EnableNonGrossSalesPricenecess();

        // Artikel-Buchblätter leeren. FN-Tests buchen mit dem 1. Buchblatt und buchen evtl. erfasste Zeilen mit
        InitializeBeFashion_LC.DeleteItemJournalLines;

        LibraryERMCountryData.CreateVATData;
        LibraryERMCountryData.UpdateGeneralLedgerSetup;
        LibraryERMCountryData.UpdateSalesReceivablesSetup;
        LibraryERMCountryData.UpdatePurchasesPayablesSetup;
        LibraryERMCountryData.UpdateGeneralPostingSetup;
        LibrarySetupStorage.Save(DATABASE::"General Ledger Setup");
        LibrarySetupStorage.Save(DATABASE::"Purchases & Payables Setup");
        isInitialized := TRUE;
        COMMIT;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
        // Handles Message
        ;
    end;

    var
        TempDocumentEntry2: Record "Document Entry" temporary;
        Assert_GC: Codeunit Assert;
        LibraryTestInitialize: Codeunit "Library - Test Initialize";
        LibraryERM: Codeunit "Library - ERM";
        LibraryPurchase_GC: Codeunit "Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        LibraryWarehouse_GC: Codeunit "Library - Warehouse";
        LibraryUtility_GC: Codeunit "Library - Utility";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryService: Codeunit "Library - Service";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryDimension: Codeunit "Library - Dimension";
        LibraryFixedAsset: Codeunit "Library - Fixed Asset";
        LibraryRandom: Codeunit "Library - Random";
        LibraryJob: Codeunit "Library - Job";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryPurchaseFN_GC: Codeunit "Library - Purchase FN";
        LibraryEDIFN_GC: Codeunit "Library - EDI FN";
        LibraryInventoryFN_GC: Codeunit "Library - Inventory FN";
        LibraryCosting_GC: Codeunit "Library - Costing";
        LibrarySales_GC: Codeunit "Library - Sales";
        LibrarySalesFN_GC: Codeunit "Library - Sales FN";
        LibraryPackageFN_GC: Codeunit "Library - Package FN";
        isInitialized: Boolean;

}