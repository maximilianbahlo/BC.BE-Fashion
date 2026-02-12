namespace BeTerna.Fashion.Test.Purchase;

using BeTerna.Fashion.Test.Warehouse;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Purchases.Document;
using System.TestLibraries.Utilities;
using Microsoft.Purchases.Vendor;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
using Microsoft.Foundation.NoSeries;

codeunit 92037 "BET FN Supplier Portal"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        PurchaseLine: Record "Purchase Line";
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryAdvice: Codeunit "BET FN Library - Advice";
        BETFNLibrarySPortal: Codeunit "BET FN Library - S. Portal";
        Assert: Codeunit Assert;
        IsInitialized: Boolean;

    [Test]
    procedure CreatePackagePreacquisitionScan()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
        QuantityFactor: Integer;
    begin
        // [FEATURE] [PURCHASE] [SUPPLIER PORTAL]
        // [SCENARIO] Create and release a purchase order and use one of it's items in a new package preacquisition document with scan input

        // [GIVEN] Initialize and create purchase order for advice location
        Initialize();
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        BETFNLibrarySPortal.SetVendorNoInUserSetup(Vendor);
        Location.Get(Vendor."Location Code");
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        BETFNLibrarySPortal.PreparePurchaseOrderForPackagePre(PurchaseHeader);  // There will be only one line/item in the purchase order, so no selection dialog is needed
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        BETFNLibrarySPortal.GetFirstPurchLine(PurchaseHeader, PurchaseLine);
        PurchaseLine.TestField("BET FN GTIN Code");  // Must be given
        QuantityFactor := 1;

        // [WHEN] Create package preacquisition, assign item no. and purchase order, scan one EAN of packed item and create whse. rcpt. package
        BETFNLibrarySPortal.CreatePackagePreacquisition(BETFNPackagePreacquHeader, false);
        BETFNLibrarySPortal.AssignItemAndPurchaseOrderToPackagePre(BETFNPackagePreacquHeader, PurchaseHeader);
        BETFNLibrarySPortal.ScanItemEANInPackagePreAndCreatePackage(BETFNPackagePreacquHeader, PurchaseHeader, QuantityFactor, PurchaseLine);

        // [THEN] Lines in Package Pre must be created, Whse. Reciept package must exist
        BETFNPackagePreacquHeader.TestField("Input by Scanning");
        BETFNPackagePreacquHeader.TestField(Status, BETFNPackagePreacquHeader.Status::"Processing Packages");

        BETFNPackagePrePurchO.Reset();
        BETFNPackagePrePurchO.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePrePurchO.FindFirst();
        BETFNPackagePrePurchO.TestField("Purchase Order No.", PurchaseHeader."No.");

        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreacquUnit);

        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreacquLine);

        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreVariant);

        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreIntP);

        BETFNWhseReceiptPHeader.Reset();
        BETFNWhseReceiptPHeader.SetRange("Package Preacquisition No.", BETFNPackagePreacquHeader."No.");
        BETFNWhseReceiptPHeader.FindFirst();
        BETFNWhseReceiptPHeader.TestField("Allow Overship", BETFNPackagePreacquHeader."Allow Overship");
        BETFNWhseReceiptPHeader.TestField("Vendor No.", Vendor."No.");

        BETFNWhseReceiptPLine.Reset();
        BETFNWhseReceiptPLine.SetRange("Document No.", BETFNWhseReceiptPHeader."No.");
        BETFNWhseReceiptPLine.FindFirst();
        BETFNWhseReceiptPLine.TestField("Item No.", PurchaseLine."No.");
        BETFNWhseReceiptPLine.TestField("Variant Code", PurchaseLine."Variant Code");
        BETFNWhseReceiptPLine.TestField("Purchase Order No.", PurchaseHeader."No.");
        BETFNWhseReceiptPLine.TestField(Quantity, QuantityFactor);
    end;

    [Test]
    [HandlerFunctions('PackagePreConfirmHandler')]
    procedure CreatePackagePreacquisitionMatrix()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
        BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
        BETFNPackagePrePurchO: Record "BET FN Package Pre. Purch. O.";
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseReceiptPLine: Record "BET FN Whse. Receipt P. Line";
    begin
        // [FEATURE] [PURCHASE] [SUPPLIER PORTAL]
        // [SCENARIO] Create and release a purchase order and use one of it's items in a new package preacquisition document with matrix input

        // [GIVEN] Initialize and create purchase order for advice location
        Initialize();
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        BETFNLibrarySPortal.SetVendorNoInUserSetup(Vendor);
        Location.Get(Vendor."Location Code");
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        BETFNLibrarySPortal.PreparePurchaseOrderForPackagePre(PurchaseHeader);  // There will be only one line/item in the purchase order, so no selection dialog is needed
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        BETFNLibrarySPortal.GetFirstPurchLine(PurchaseHeader, PurchaseLine);

        // [WHEN] Create package preacquisition, assign item no. and purchase order, scan one EAN of packed item and create whse. rcpt. package
        BETFNLibrarySPortal.CreatePackagePreacquisition(BETFNPackagePreacquHeader, false);
        BETFNLibrarySPortal.AssignItemAndPurchaseOrderToPackagePre(BETFNPackagePreacquHeader, PurchaseHeader);
        BETFNLibrarySPortal.SimulateMatrixInputAndDisbandMatrix(BETFNPackagePreacquHeader, PurchaseLine);
        BETFNLibrarySPortal.CreateWhseRcptPackages(BETFNPackagePreacquHeader);

        // [THEN] Lines in Package Pre must be created, Whse. Reciept package must exist
        BETFNPackagePreacquHeader.TestField("Input by Scanning", false);
        BETFNPackagePreacquHeader.TestField(Status, BETFNPackagePreacquHeader.Status::Finished);

        BETFNPackagePrePurchO.Reset();
        BETFNPackagePrePurchO.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePrePurchO.FindFirst();
        BETFNPackagePrePurchO.TestField("Purchase Order No.", PurchaseHeader."No.");

        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreacquUnit);

        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreacquLine);

        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreVariant);

        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        Assert.RecordIsNotEmpty(BETFNPackagePreIntP);

        BETFNWhseReceiptPHeader.Reset();
        BETFNWhseReceiptPHeader.SetRange("Package Preacquisition No.", BETFNPackagePreacquHeader."No.");
        BETFNWhseReceiptPHeader.FindFirst();
        BETFNWhseReceiptPHeader.TestField("Allow Overship", BETFNPackagePreacquHeader."Allow Overship");
        BETFNWhseReceiptPHeader.TestField("Vendor No.", Vendor."No.");

        BETFNWhseReceiptPLine.Reset();
        BETFNWhseReceiptPLine.SetRange("Document No.", BETFNWhseReceiptPHeader."No.");
        BETFNWhseReceiptPLine.FindFirst();
        BETFNWhseReceiptPLine.TestField("Item No.", PurchaseLine."No.");
        BETFNWhseReceiptPLine.TestField("Variant Code", PurchaseLine."Variant Code");
        BETFNWhseReceiptPLine.TestField("Purchase Order No.", PurchaseHeader."No.");
        BETFNWhseReceiptPLine.TestField(Quantity, 1);
    end;

    [Test]
    [HandlerFunctions('PackagePreConfirmHandler')]
    procedure CreateWhseRcptFreightList()
    var
        Vendor: Record Vendor;
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
        BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.";
    begin
        // [FEATURE] [PURCHASE] [SUPPLIER PORTAL]
        // [SCENARIO] Create and release a purchase order and use one of it's items in a new package preacquisition document with matrix input
        // [SCENARIO] Create Whse. Receipt Freight Document, scan one Whse. Receipt Package and create a warehouse receipt

        // [GIVEN] Initialize and create purchase order for advice location, create a package preacquisition and a warehouse receipt package
        Initialize();
        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        BETFNLibrarySPortal.SetVendorNoInUserSetup(Vendor);
        Location.Get(Vendor."Location Code");
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        BETFNLibrarySPortal.PreparePurchaseOrderForPackagePre(PurchaseHeader);  // There will be only one line/item in the purchase order, so no selection dialog is needed
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        BETFNLibrarySPortal.GetFirstPurchLine(PurchaseHeader, PurchaseLine);

        BETFNLibrarySPortal.CreatePackagePreacquisition(BETFNPackagePreacquHeader, false);
        BETFNLibrarySPortal.AssignItemAndPurchaseOrderToPackagePre(BETFNPackagePreacquHeader, PurchaseHeader);
        BETFNLibrarySPortal.SimulateMatrixInputAndDisbandMatrix(BETFNPackagePreacquHeader, PurchaseLine);
        BETFNLibrarySPortal.CreateWhseRcptPackages(BETFNPackagePreacquHeader);

        BETFNWhseReceiptPHeader.Reset();
        BETFNWhseReceiptPHeader.SetRange("Package Preacquisition No.", BETFNPackagePreacquHeader."No.");
        BETFNWhseReceiptPHeader.FindFirst();

        // [WHEN] Create warehouse reciept freight list, assign warehouse receipt package and create warehouse receipt
        BETFNLibrarySPortal.CreateWhseRcptFreightList(BETFNWhseRcptFreightH);
        BETFNLibrarySPortal.ScanWhseRcptPackage(BETFNWhseRcptFreightH, BETFNWhseReceiptPHeader);
        BETFNLibrarySPortal.ReleaseWhseRcptFreightList(BETFNWhseRcptFreightH);
        BETFNLibrarySPortal.FinishWhseRcptFreightList(BETFNWhseRcptFreightH);

        // [THEN] Whse. Receipt Freight List must be finished, warehouse receipt should exist
        BETFNWhseRcptFreightH.TestField(Status, BETFNWhseRcptFreightH.Status::Finished);

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("BET FN Whse. Rcpt. Freight No.", BETFNWhseRcptFreightH."No.");
        Assert.RecordIsNotEmpty(WarehouseReceiptLine);
    end;

    local procedure Initialize()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyVendorAddressNotificationId());
        PurchaseHeader.DontNotifyCurrentUserAgain(PurchaseHeader.GetModifyPayToVendorAddressNotificationId());

        // Lazy Setup.
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Setup package preacquisition
        EnableDefaultPackagePreSetup();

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

    local procedure EnableDefaultPackagePreSetup()
    var
        BETFNPackagePreSetup: Record "BET FN Package Pre. Setup";
        PackagePreTxt: Label 'PackagePre';
        WhseRcptPackageTxt: Label 'WhseRcptPack';
        WhseRcptFreightTxt: Label 'WhseRcptFreight';
    begin
        if not BETFNPackagePreSetup.Get() then begin
            BETFNPackagePreSetup.Init();
            BETFNPackagePreSetup.Insert();
        end;
        // Package Pre Setup
        // No. Series
        BETFNPackagePreSetup."Package Preacquisition Nos." := PackagePreTxt;
        CreateNoSeries(PackagePreTxt, true, false, 'PP0000000001');

        BETFNPackagePreSetup."Whse. Receipt Package Nos." := WhseRcptPackageTxt;
        CreateNoSeries(WhseRcptPackageTxt, true, false, 'WP0000000001');

        BETFNPackagePreSetup."Whse. Receipt Freight Nos." := WhseRcptFreightTxt;
        CreateNoSeries(WhseRcptFreightTxt, true, false, 'WF0000000001');

        // Other settings
        BETFNPackagePreSetup."Print Package Label" := false;
        BETFNPackagePreSetup.Modify();
    end;

    local procedure CreateNoSeries(NoSeriesNameTxt: Text[20]; DefaultNos: Boolean; ManualNos: Boolean; StartingNo: Code[20])
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
        NoSeriesTxt: Label 'No. Series';
    begin
        if not NoSeries.Get(NoSeriesNameTxt) then begin
            NoSeries.Init();
            NoSeries.Code := NoSeriesNameTxt;
            NoSeries.Description := NoSeriesTxt + ' ' + NoSeriesNameTxt;
            NoSeries."Default Nos." := DefaultNos;
            NoSeries."Manual Nos." := ManualNos;
            NoSeries.Insert();

            NoSeriesLine.Init();
            NoSeriesLine."Series Code" := NoSeriesNameTxt;
            NoSeriesLine."Line No." := 10000;
            NoSeriesLine."Starting No." := StartingNo;
            NoSeriesLine."Increment-by No." := 1;
            NoSeriesLine.Insert();
        end;
    end;

    [ConfirmHandler]
    procedure PackagePreConfirmHandler(Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;
}