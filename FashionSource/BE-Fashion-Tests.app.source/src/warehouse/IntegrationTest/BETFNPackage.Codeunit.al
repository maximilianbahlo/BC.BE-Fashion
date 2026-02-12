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
codeunit 92018 "BET FN Package"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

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
        // [FEATURE] [Sales] [FN WHS] [Package]
        // [SCENARIO] Create whse. shipment and propose quantites for manual package

        Initialize();

        // [GIVEN] Create and release sales order, create warehouse shipment.        
        LibrarySales.SetStockoutWarning(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Propose quantites for manual package
        BETFNLibrarySales.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        BETFNLibraryPackage.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [WHEN] Create manual package
        BETFNLibrarySales.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        BETFNLibraryPackage.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        BETFNLibraryPackage.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, true); // Location with Shipment
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        LibraryWarehouse.CreateWhseShipmentFromSO(SalesHeader);

        // [GIVEN] Create manual package
        BETFNLibrarySales.GetFirstWhseShipmentForSalesOrder(SalesHeader."No.", WarehouseShipmentHeader);
        BETFNLibraryPackage.ProposeQuantitiesForManualPackage(WarehouseShipmentHeader);
        BETFNLibraryPackage.CreateManualPackageForWhseShipment(WarehouseShipmentHeader);

        // [WHEN] Post warehouse shipment
        BETFNLibraryWhseShipment.ShipWarehouseDocument(SalesHeader."No.", 0, false);

        // [THEN] Package archive must exist
        BETFNPackageHeaderArchive.Reset();
        BETFNPackageHeaderArchive.SetRange("Shipment No.", WarehouseShipmentHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackageHeaderArchive);
    end;

    #region handlers

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
        // Handles Message
        ;
    end;

    [ConfirmHandler]
    procedure ConfirmHandler(Question: Text[1024]; var Reply: Boolean)
    begin
        Reply := true;
    end;

    #endregion handlers

    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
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

    var
        Assert: Codeunit Assert;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryPackage: Codeunit "BET FN Library - Package";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        BETFNLibraryWhseShipment: Codeunit "BET FN Library - Whse Shipment";
        isInitialized: Boolean;

}
