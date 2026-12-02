namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Purchases.Document;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Pricing.Calculation;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Sales;
// [FEATURE] [Sales] [FN WHS] [Package]
codeunit 92018 "Package ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    [Test]
    procedure FillWhseShipmentWithManualPackageQty()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        EmptyLbl: Label '%1 empty', Comment = '%1';
    begin
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and propose quantites for manual package

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Propose quantites for manual package
        SalesScenario.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        Package.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);

        // [THEN] "Quantity for manual Package" must be filled
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source No.", SalesHeader."No.");
        WarehouseShipmentLine.FindSet();
        repeat
            Assert.AreEqual(WarehouseShipmentLine.Quantity, WarehouseShipmentLine."BET FN Quantity For Manual Pkg", StrSubstNo(EmptyLbl, WarehouseShipmentLine.FieldCaption("BET FN Quantity For Manual Pkg")));
        until WarehouseShipmentLine.Next() = 0;
    end;

    [Test]
    procedure CreateWhseShipmentWithManualPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        EmptyLbl: Label '%1 empty', Comment = '%1';
    begin
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and create manual package

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Create manual package
        SalesScenario.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        Package.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        Package.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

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
    procedure PostWhseShipmentWithManualPackage()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Post whse. shipment and create manual package. Check if package archive does exist.

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(false);
        Location.Get(GetDefaultShipmentLocationCode()); // Location with Shipment
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Create manual package
        SalesScenario.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        Package.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        Package.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

        // [WHEN] Post warehouse shipment
        WhseShipmentScenario.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Package archive must exist
        BETFNPackageHeaderArchive.Reset();
        BETFNPackageHeaderArchive.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackageHeaderArchive);
    end;

    [Test]
    [TransactionModel(TransactionModel::AutoRollback)]
    procedure PackageScanAddsAndCancelsPackage()
    var
        Location: Record Location;
        BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
        BETFNPackageScanHeader: Record "BET FN Package Scan Header";
        BETFNPackageScanLine: Record "BET FN Package Scan Line";
        TempScanDocumentBuffer: Record "BET FN Scan Document Buffer";
        BETFNPackageScanMgt: Codeunit "BET FN Package Scan Mgt.";
    begin
        LibraryWarehouse.CreateLocation(Location);
        BETFNPackageHeaderArchive."No." := CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(BETFNPackageHeaderArchive."No."));
        BETFNPackageHeaderArchive."BET FN Receiving Location Code" := Location.Code;
        BETFNPackageHeaderArchive.Insert(false);

        BETFNPackageScanHeader."No." := BETFNPackageHeaderArchive."No.";
        BETFNPackageScanHeader."Document Type" := BETFNPackageScanHeader."Document Type"::Receive;
        BETFNPackageScanHeader.Insert(false);

        TempScanDocumentBuffer."Scan Input" := BETFNPackageHeaderArchive."No.";
        TempScanDocumentBuffer.Barcode := BETFNPackageHeaderArchive."No.";
        BETFNPackageScanMgt.ProcessPackageScan(BETFNPackageScanHeader, TempScanDocumentBuffer);

        BETFNPackageScanHeader.TestField("Location Code", Location.Code);
        BETFNPackageScanLine.SetRange("Document No.", BETFNPackageScanHeader."No.");
        BETFNPackageScanLine.SetRange("Document Type", BETFNPackageScanHeader."Document Type");
        Assert.AreEqual(1, BETFNPackageScanLine.Count(), 'The scan must add exactly one package line.');
        Assert.IsTrue(BETFNPackageScanLine.FindFirst(), 'The scanned package line must exist.');
        BETFNPackageScanLine.TestField("Package No.", BETFNPackageHeaderArchive."No.");

        TempScanDocumentBuffer.Cancel := true;
        BETFNPackageScanMgt.ProcessPackageScan(BETFNPackageScanHeader, TempScanDocumentBuffer);

        Assert.RecordIsEmpty(BETFNPackageScanLine);
    end;

    #region handlers

    [MessageHandler]
    procedure MessageHandler(_Message: Text[1024])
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
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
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

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        Package: Codeunit "PackageScenario";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        WhseShipmentScenario: Codeunit "WhseShipmentScenario";
        DefaultShipmentLocationCode: Code[10];
        isInitialized: Boolean;

}



