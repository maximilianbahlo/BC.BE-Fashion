namespace BeTerna.Fashion.Test.Intercompany;

using Microsoft.Warehouse.Setup;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Location;
using Microsoft.Intercompany.Partner;
using Microsoft.Foundation.NoSeries;
using Microsoft.Intercompany.Inbox;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Sales.Document;
using Microsoft.Purchases.Document;
using Microsoft.Sales.History;
using Microsoft.Warehouse.Document;
using Microsoft.Intercompany.Journal;
using BeTerna.Fashion.Test.LazySetup;
using System.TestLibraries.Utilities;
using Microsoft.Pricing.Calculation;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
codeunit 92007 "BET FN IC Transfer"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;
    EventSubscriberInstance = Manual;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        LibraryAssert: Codeunit Assert;
        BETFNLibraryIntercompany: Codeunit "BET FN Library - Intercompany";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LIbPurchase: Codeunit "Lib Purchase";
        LIbSales: Codeunit "Lib Sales";
        GotFashionICSetup, GotFashionSetup, IsInitialized : Boolean;

    [Test]
    procedure CreateAndReleaseICTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        FromLocation, ToLocation, TransitLocation : Record Location;
        ICPartnerFrom, ICPartnerTo : Record "IC Partner";
        BETFNOrderTypeSales, BETFNOrderTypePurchase : Record "BET FN Order Type";
        NoSeries: Record "No. Series";
        BETFNICTransfer: Codeunit "BET FN IC Transfer";
    begin
        // [FEATURE] [Transfer] [Intercompany] 
        // [SCENARIO] Create and release a transfer order for an intercompany process 
        Initialize();
        BindSubscription(BETFNICTransfer);

        // [GIVEN] Initialize IC Setup
        InitializeICTransfer(
            FromLocation,
            ToLocation,
            TransitLocation,
            ICPartnerFrom,
            ICPartnerTo,
            BETFNOrderTypeSales,
            BETFNOrderTypePurchase,
            NoSeries);

        // [GIVEN] Create Transfer Order
        CreateTransferOrder(TransferHeader, FromLocation.Code, ToLocation.Code, TransitLocation.Code, true);

        // [WHEN] Release Transfer Order
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [THEN] Verify Transfer Order is IC Transfer
        VerifyIsICTransferOrder(TransferHeader);

        UnbindSubscription(BETFNICTransfer);
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure CheckCompanyFromDocumentsAfterPostICTransferOrder()
    var
        TransferHeader: Record "Transfer Header";
        FromLocation, ToLocation, TransitLocation : Record Location;
        ICPartnerFrom, ICPartnerTo : Record "IC Partner";
        BETFNOrderTypeSales, BETFNOrderTypePurchase : Record "BET FN Order Type";
        NoSeries: Record "No. Series";
        BETFNICTransfer: Codeunit "BET FN IC Transfer";
        BETFNTransferDocuments: Codeunit "BET FN Transfer Documents";
        TransferDocumentNo: Code[20];
    begin
        // [FEATURE] [Transfer] [Intercompany] 
        // [SCENARIO] Post the transfer order for an intercompany process and check if Transfer Shipment, -Receipt and Sales Order was created. 
        Initialize();
        BindSubscription(BETFNICTransfer);

        // [GIVEN] Initialize IC Setup
        InitializeICTransfer(
            FromLocation,
            ToLocation,
            TransitLocation,
            ICPartnerFrom,
            ICPartnerTo,
            BETFNOrderTypeSales,
            BETFNOrderTypePurchase,
            NoSeries);

        // [GIVEN] Create and Release Transfer Order
        CreateTransferOrder(TransferHeader, FromLocation.Code, ToLocation.Code, TransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        TransferDocumentNo := TransferHeader."No.";

        // [GIVEN] Transfer Order is IC Transfer
        VerifyIsICTransferOrder(TransferHeader);

        // [WHEN] Post Transfer Order (direct transfer)
        BETFNTransferDocuments.PostTransferOrderWithoutTransfer(TransferHeader);

        // [THEN] Transfer Shipment, -Receipt and Sales Order got created and are valid
        VerifyPostedTransferDocuments(TransferDocumentNo);
        VerifySalesOrder(TransferDocumentNo);

        UnbindSubscription(BETFNICTransfer);
    end;

    [Test]
    [HandlerFunctions('MessageHandler')]
    procedure CheckCompanyToDocumentsAfterPostICTransferOrder()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        TransferHeader: Record "Transfer Header";
        FromLocation, ToLocation, TransitLocation : Record Location;
        ICPartnerFrom, ICPartnerTo : Record "IC Partner";
        BETFNOrderTypeSales, BETFNOrderTypePurchase : Record "BET FN Order Type";
        NoSeries: Record "No. Series";
        HandledICInboxTrans: Record "Handled IC Inbox Trans.";
        ICInboxTransaction: Record "IC Inbox Transaction";
        BETFNICTransfer: Codeunit "BET FN IC Transfer";
        BETFNTransferDocuments: Codeunit "BET FN Transfer Documents";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        TransferDocumentNo: Code[20];
        HandledICTransactionNotFoundErr: Label 'Handled IC Inbox nicht gefunden';
        ICTransactionNotFoundErr: Label 'IC Inbox not found';
    begin
        // [FEATURE] [Transfer] [Intercompany] 
        // [SCENARIO] Post the transfer order for an intercompany process and check if Purchase Order and Warehouse Receipt were created. 
        Initialize();

        BETFNFashionSetup.Get();
        BETFNFashionSetup."Check Purch Direct Unit Cost" := false;
        BETFNFashionSetup.Modify();

        BindSubscription(BETFNICTransfer);

        // [GIVEN] Initialize IC Setup
        InitializeICTransfer(
            FromLocation,
            ToLocation,
            TransitLocation,
            ICPartnerFrom,
            ICPartnerTo,
            BETFNOrderTypeSales,
            BETFNOrderTypePurchase,
            NoSeries);

        // [GIVEN] Create and Release Transfer Order
        CreateTransferOrder(TransferHeader, FromLocation.Code, ToLocation.Code, TransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        TransferDocumentNo := TransferHeader."No.";

        // [GIVEN] Transfer Order is IC Transfer
        VerifyIsICTransferOrder(TransferHeader);

        // [WHEN] Post Transfer Order (direct transfer)
        BETFNTransferDocuments.PostTransferOrderWithoutTransfer(TransferHeader);

        // [WHEN] Process IC Inbox
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartnerTo.Code);
        if not FindICInboxTransaction(ICInboxTransaction, ICPartnerFrom.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentHeaderNo(TransferDocumentNo)) then
            Error(ICTransactionNotFoundErr);
        BETFNIntercompanyPostMgt.Run(ICInboxTransaction);

        // [THEN] Find Handled IC Inbox
        if not FindHandledInboxTransaction(HandledICInboxTrans, ICPartnerFrom.Code, Enum::"IC Transaction Document Type"::"BET FN Posted Shipment/Receipt", GetSalesShipmentHeaderNo(TransferDocumentNo)) then
            Error(HandledICTransactionNotFoundErr);

        // [THEN] Purchase Order and Warehouse Receipt got created and are valid
        VerifyPurchaseOrder(TransferDocumentNo);
        VerifyWarehouseReceipt(TransferDocumentNo);

        UnbindSubscription(BETFNICTransfer);
    end;

    procedure CreateTransferOrder(var TransferHeader: Record "Transfer Header"; FromLocation: Code[10]; ToLocation_P: Code[10]; InTransitLocation_P: Code[10]; PostTransfer_P: Boolean)
    var
        TransferLine: Record "Transfer Line";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemJournalLine: Record "Item Journal Line";
        LibraryRandom: Codeunit "Library - Random";
        Quantity: Decimal;
        Counter: Integer;
    begin
        LibraryWarehouse.CreateTransferHeader(TransferHeader, FromLocation, ToLocation_P, InTransitLocation_P);
        TransferHeader.Validate("In-Transit Code", '');
        TransferHeader.Validate("Direct Transfer", true);
        TransferHeader.Modify();

        for Counter := 1 to 2 + LibraryRandom.RandInt(8) do begin
            BETFNLibraryInventory.CreateItemWithVariant(Item, ItemVariant);
            Quantity := LibraryRandom.RandInt(100);
            if PostTransfer_P then
#pragma warning disable AL0603
                BETFNLibraryTransfer.CreateAndPostItemJrnlWithLocationAndCost_FN(ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", Quantity, LibraryRandom.RandIntInRange(10, 20), FromLocation, ItemVariant.Code);
#pragma warning restore AL0603
            BETFNLibraryTransfer.CreateTransferLines_FN(TransferLine, TransferHeader, Item."No.", ItemVariant.Code, Quantity);
        end;
    end;

    local procedure VerifyPostedTransferDocuments(TransferDocumentNo: Code[20])
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        TransferReceiptHeader: Record "Transfer Receipt Header";
        TransferReceiptLine: Record "Transfer Receipt Line";
    begin
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferShipmentHeader.FindFirst();

        TransferShipmentHeader.TestField("BET FN Transfer-from Company");
        TransferShipmentHeader.TestField("BET FN Transfer-to Company");
        TransferShipmentHeader.TestField("Transfer-from Code");
        TransferShipmentHeader.TestField("Transfer-to Code");
        TransferShipmentHeader.TestField("Direct Transfer", true);
        TransferShipmentHeader.TestField("In-Transit Code", '');

        TransferReceiptHeader.Reset();
        TransferReceiptHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferReceiptHeader.FindFirst();

        TransferReceiptHeader.TestField("BET FN Transfer-from Company");
        TransferReceiptHeader.TestField("BET FN Transfer-to Company");
        TransferReceiptHeader.TestField("Transfer-from Code");
        TransferReceiptHeader.TestField("Transfer-to Code");
        TransferReceiptHeader.TestField("Direct Transfer", true);
        TransferReceiptHeader.TestField("In-Transit Code", '');

        TransferShipmentLine.Reset();
        TransferShipmentLine.SetRange("Document No.", TransferShipmentHeader."No.");
        TransferShipmentLine.FindSet();
        repeat
            TransferShipmentLine.TestField("Item No.");
            TransferShipmentLine.TestField("BET FN Colour");
            TransferShipmentLine.TestField("BET FN Size Run");
            TransferShipmentLine.TestField("BET FN Size");
            TransferShipmentLine.TestField("Variant Code");
            TransferShipmentLine.TestField("BET FN GTIN Code");
            TransferShipmentLine.TestField("In-Transit Code", '');
            TransferShipmentLine.TestField(Quantity);
            TransferShipmentLine.TestField("Quantity (Base)");
            TransferShipmentLine.TestField("Transfer Order No.");
            TransferShipmentLine.TestField("Transfer-from Code");
            TransferShipmentLine.TestField("Transfer-to Code");
            TransferShipmentLine.TestField("Shipment Date");
        until TransferShipmentLine.Next() = 0;

        TransferReceiptLine.Reset();
        TransferReceiptLine.SetRange("Document No.", TransferReceiptHeader."No.");
        TransferReceiptLine.FindSet();
        repeat
            TransferReceiptLine.TestField("Item No.");
            TransferReceiptLine.TestField("BET FN Colour");
            TransferReceiptLine.TestField("BET FN Size Run");
            TransferReceiptLine.TestField("BET FN Size");
            TransferReceiptLine.TestField("Variant Code");
            TransferReceiptLine.TestField("BET FN GTIN Code");
            TransferReceiptLine.TestField("In-Transit Code", '');
            TransferReceiptLine.TestField(Quantity);
            TransferReceiptLine.TestField("Quantity (Base)");
            TransferReceiptLine.TestField("Transfer Order No.");
            TransferReceiptLine.TestField("Transfer-from Code");
            TransferReceiptLine.TestField("Transfer-to Code");
            TransferReceiptLine.TestField("Receipt Date");
        until TransferReceiptLine.Next() = 0;
    end;

    local procedure VerifySalesOrder(TransferDocumentNo: Code[20])
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferShipmentHeader.FindFirst();

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Source No", TransferShipmentHeader."No.");
        SalesHeader.SetRange("BET FN Source Type", Database::"Transfer Shipment Header");
        SalesHeader.FindFirst();

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindSet();

        // Check number series
        LibraryAssert.Equal(SalesHeader."No. Series", BETFNFashionSetup."IC Order Nos.");

        // Check order type 
        LibraryAssert.Equal(SalesHeader."BET FN Order Type Variable", BETFNFashionSetup."IC Order Type (Sale)");

        repeat
            TransferShipmentLine.Reset();
            TransferShipmentLine.Get(SalesLine."BET FN Source No", SalesLine."BET FN Source Line No");

            LibraryAssert.Equal(SalesLine."Location Code", TransferShipmentLine."Transfer-from Code");
            LibraryAssert.Equal(SalesLine."No.", TransferShipmentLine."Item No.");
            LibraryAssert.Equal(SalesLine."Variant Code", TransferShipmentLine."Variant Code");
            LibraryAssert.Equal(SalesLine."BET FN Colour", TransferShipmentLine."BET FN Colour");
            LibraryAssert.Equal(SalesLine."BET FN Size Run", TransferShipmentLine."BET FN Size Run");
            LibraryAssert.Equal(SalesLine."BET FN Size", TransferShipmentLine."BET FN Size");
            LibraryAssert.Equal(SalesLine.Quantity, TransferShipmentLine.Quantity);
            LibraryAssert.Equal(SalesLine."Quantity (Base)", TransferShipmentLine."Quantity (Base)");
            LibraryAssert.Equal(SalesLine."BET FN GTIN Code", TransferShipmentLine."BET FN GTIN Code");
            LibraryAssert.Equal(SalesLine."Bin Code", TransferShipmentLine."Transfer-from Bin Code");

            SalesLine.TestField("Unit Price");
        until SalesLine.Next() = 0;
    end;

    local procedure VerifyPurchaseOrder(TransferDocumentNo: Code[20])
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        TransferShipmentLine: Record "Transfer Shipment Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
    begin
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferShipmentHeader.FindFirst();

        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetRange("BET FN Source No", TransferShipmentHeader."No.");
        PurchaseHeader.SetRange("BET FN Source Type", Database::"Transfer Shipment Header");
        PurchaseHeader.FindFirst();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet();

        // Check number series
        LibraryAssert.Equal(PurchaseHeader."No. Series", BETFNFashionSetup."IC Order Nos.");

        // Check order type 
        LibraryAssert.Equal(PurchaseHeader."BET FN Order Type Variable", BETFNFashionSetup."IC Order Type (Purchase)");

        repeat
            TransferShipmentLine.Reset();
            TransferShipmentLine.Get(PurchaseLine."BET FN Source No", PurchaseLine."BET FN Source Line No");

            LibraryAssert.Equal(PurchaseLine."Location Code", TransferShipmentLine."Transfer-from Code");
            LibraryAssert.Equal(PurchaseLine."No.", TransferShipmentLine."Item No.");
            LibraryAssert.Equal(PurchaseLine."Variant Code", TransferShipmentLine."Variant Code");
            LibraryAssert.Equal(PurchaseLine."BET FN Colour", TransferShipmentLine."BET FN Colour");
            LibraryAssert.Equal(PurchaseLine."BET FN Size Run", TransferShipmentLine."BET FN Size Run");
            LibraryAssert.Equal(PurchaseLine."BET FN Size", TransferShipmentLine."BET FN Size");
            LibraryAssert.Equal(PurchaseLine.Quantity, TransferShipmentLine.Quantity);
            LibraryAssert.Equal(PurchaseLine."Quantity (Base)", TransferShipmentLine."Quantity (Base)");
            LibraryAssert.Equal(PurchaseLine."BET FN GTIN Code", TransferShipmentLine."BET FN GTIN Code");
            LibraryAssert.Equal(PurchaseLine."Bin Code", TransferShipmentLine."Transfer-from Bin Code");
        until PurchaseLine.Next() = 0;
    end;

    local procedure VerifyWarehouseReceipt(TransferDocumentNo: Code[20])
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferShipmentHeader.FindFirst();

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Source No", TransferShipmentHeader."No.");
        SalesHeader.SetRange("BET FN Source Type", Database::"Transfer Shipment Header");
        SalesHeader.FindFirst();

        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindFirst();

        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetRange("Location Code", TransferShipmentHeader."Transfer-to Code");
        WarehouseReceiptHeader.SetRange("Vendor Shipment No.", SalesShipmentHeader."No.");
        WarehouseReceiptHeader.SetRange("BET FN Shipment No", SalesShipmentHeader."No.");
        WarehouseReceiptHeader.FindFirst();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();

        repeat
            SalesShipmentLine.Reset();
            SalesShipmentLine.Get(SalesShipmentHeader."No.", WarehouseReceiptLine."Source Line No.");

            LibraryAssert.Equal(WarehouseReceiptLine."Location Code", SalesShipmentLine."Location Code");
            LibraryAssert.Equal(WarehouseReceiptLine."No.", SalesShipmentLine."No.");
            LibraryAssert.Equal(WarehouseReceiptLine."Variant Code", SalesShipmentLine."Variant Code");
            LibraryAssert.Equal(WarehouseReceiptLine."BET FN Colour", SalesShipmentLine."BET FN Colour");
            LibraryAssert.Equal(WarehouseReceiptLine."BET FN Size Run", SalesShipmentLine."BET FN Size Run");
            LibraryAssert.Equal(WarehouseReceiptLine."BET FN Size", SalesShipmentLine."BET FN Size");
            LibraryAssert.Equal(WarehouseReceiptLine.Quantity, SalesShipmentLine.Quantity);
            LibraryAssert.Equal(WarehouseReceiptLine."Qty. (Base)", SalesShipmentLine."Quantity (Base)");
            LibraryAssert.Equal(WarehouseReceiptLine."BET FN GTIN Code", SalesShipmentLine."BET FN GTIN Code");
            LibraryAssert.Equal(WarehouseReceiptLine."Bin Code", SalesShipmentLine."Bin Code");
        until WarehouseReceiptLine.Next() = 0;
    end;

    local procedure VerifyIsICTransferOrder(TransferHeader: Record "Transfer Header")
    var
        BETFNICTransferOrder: Codeunit "BET FN IC Transfer Order";
        NoICTransferErr: Label 'Company fields needs to be different.';
        CompanyEmptyErr: Label 'Company fields needs to be filled.';
        IsNotDirectTransferErr: Label 'Transfer needs to be direct.';
        HasTransitCodeErr: Label 'Transit code is not allowed.';
        SetupErr: Label 'Fashion IC Setup has wrong values.';
    begin
        if not BETFNICTransferOrder.IsIntercompanyTransfer(TransferHeader) then
            Error(NoICTransferErr);

        LibraryAssert.AreNotEqual(TransferHeader."BET FN Transfer-from Company", '', CompanyEmptyErr);
        LibraryAssert.AreNotEqual(TransferHeader."BET FN Transfer-to Company", '', CompanyEmptyErr);
        LibraryAssert.AreEqual(TransferHeader."In-Transit Code", '', HasTransitCodeErr);
        LibraryAssert.IsTrue(TransferHeader."Direct Transfer", IsNotDirectTransferErr);
        LibraryAssert.IsTrue(BETFNIntercompanySetup."Use Fashion IC", SetupErr);
        LibraryAssert.IsTrue(BETFNIntercompanySetup."Use IC Transfer Order", SetupErr);
    end;

    local procedure FindICInboxTransaction(var ICInboxTransaction: Record "IC Inbox Transaction"; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    begin
        ICInboxTransaction.Reset();
        ICInboxTransaction.SetRange("IC Partner Code", ICPartnerCode);
#pragma warning disable AL0603
        if DocumentType < 7 then
#pragma warning restore AL0603
            ICInboxTransaction.SetRange("Document Type", DocumentType)
        else
            ICInboxTransaction.SetRange("Document Type", DocumentType);
        ICInboxTransaction.SetRange("Document No.", DocumentNo);
        exit(ICInboxTransaction.FindFirst());
    end;

    local procedure FindHandledInboxTransaction(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICPartnerCode: Code[20]; DocumentType: Enum "IC Transaction Document Type"; DocumentNo: Code[20]): Boolean
    begin
        // Intercompany Inbox
        HandledICInboxTrans.SetRange("IC Partner Code", ICPartnerCode);
        HandledICInboxTrans.SetRange("Document Type", DocumentType);
        HandledICInboxTrans.SetRange("Document No.", DocumentNo);
        exit(HandledICInboxTrans.FindFirst());
    end;

    local procedure GetSalesShipmentHeaderNo(TransferDocumentNo: Code[20]): Code[20]
    var
        TransferShipmentHeader: Record "Transfer Shipment Header";
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
    begin
        TransferShipmentHeader.Reset();
        TransferShipmentHeader.SetRange("Transfer Order No.", TransferDocumentNo);
        TransferShipmentHeader.FindFirst();

        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Source No", TransferShipmentHeader."No.");
        SalesHeader.SetRange("BET FN Source Type", Database::"Transfer Shipment Header");
        SalesHeader.FindFirst();

        SalesShipmentHeader.Reset();
        SalesShipmentHeader.SetRange("Order No.", SalesHeader."No.");
        SalesShipmentHeader.FindFirst();

        exit(SalesShipmentHeader."No.")
    end;
    /// <summary>
    /// Create IC Partners and config them. 
    /// </summary>
    /// <param name="ICPartnerFrom"></param>
    /// <param name="ICPartnerTo"></param>
    /// <param name="LocationCode"></param>
    local procedure CreateICPartners(var ICPartnerFrom: Record "IC Partner"; var ICPartnerTo: Record "IC Partner"; LocationFromCode: Code[20]; LocationToCode: Code[20])
    var
        OwnICPartnerCode: Code[20];
        ExtICPartnerCode: Code[20];
        CustomerNo: Code[20];
        VendorNo: Code[20];
    begin
        OwnICPartnerCode := BETFNLibraryIntercompany.CreateICPartner();
        ExtICPartnerCode := BETFNLibraryIntercompany.CreateICPartner();
        ICPartnerFrom.Get(OwnICPartnerCode);
        ICPartnerTo.Get(ExtICPartnerCode);

        VendorNo := BETFNLibraryIntercompany.CreateVendor(0, ExtICPartnerCode, LocationToCode);
        CustomerNo := BETFNLibraryIntercompany.CreateCustomer(0, OwnICPartnerCode, LocationFromCode);

        ICPartnerFrom."Inbox Type" := ICPartnerFrom."Inbox Type"::Database;
        ICPartnerFrom."Inbox Details" := CopyStr(CompanyName(), 1, 250);
        ICPartnerFrom.Validate("Customer No.", CustomerNo);
        ICPartnerFrom.Validate("Vendor No.", VendorNo);
        ICPartnerFrom.Modify();

        ICPartnerTo."Inbox Type" := ICPartnerFrom."Inbox Type"::Database;
        ICPartnerTo."Inbox Details" := CopyStr(CompanyName(), 1, 250);
        ICPartnerTo.Validate("Customer No.", CustomerNo);
        ICPartnerTo.Validate("Vendor No.", VendorNo);
        ICPartnerTo.Modify();
    end;

    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryApplicationArea: Codeunit "Library - Application Area";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        LibraryPriceCalculation.EnableExtendedPriceCalculation();
        LibraryPriceCalculation.SetupDefaultHandler("Price Calculation Handler"::"BET FN BE-Fashion");

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DeleteItemJournalLines();

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdatePurchasesPayablesSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");

        IsInitialized := true;
        Commit();
    end;

    local procedure InitializeICTransfer(var FromLocation: Record Location; var ToLocation: Record Location; var TransitLocation: Record Location; var ICPartnerFrom: Record "IC Partner"; var ICPartnerTo: Record "IC Partner"; var BETFNOrderTypeSales: Record "BET FN Order Type"; var BETFNOrderTypePurchase: Record "BET FN Order Type"; var NoSeries: Record "No. Series")
    begin
        // Create Locations
        LibraryWarehouse.CreateLocationWMS(FromLocation, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, FromLocation.Code, false);
        LibraryWarehouse.CreateLocationWMS(ToLocation, false, false, false, true, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, ToLocation.Code, false);
        ToLocation.Validate("BET FN Direct Shipment", true);
        ToLocation.Modify();

        LibraryWarehouse.CreateInTransitLocation(TransitLocation);
        // Create IC Partners 
        CreateICPartners(ICPartnerFrom, ICPartnerTo, FromLocation.Code, ToLocation.Code); // ICPartnerFrom = Own Code, ICPartnerTo = Partner Code
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartnerFrom.Code);
        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartnerTo.Code);

        // Set Company on Location
        FromLocation.Validate("BET FN Attached To Company", CopyStr(CompanyName(), 1, MaxStrLen(FromLocation."BET FN Attached To Company")));
        ToLocation.Validate("BET FN Attached To Company", CopyStr(CompanyName(), 1, MaxStrLen(ToLocation."BET FN Attached To Company")));
        FromLocation.Modify();
        ToLocation.Modify();

        // set Fashion Intercompany Setup
        GetICFashionSetup();
        BETFNIntercompanySetup."Use Fashion IC" := true;
        BETFNIntercompanySetup."Use IC Transfer Order" := true;
        // BETFNIntercompanySetup."Post Whse. Receipts" := true;
        // BETFNIntercompanySetup."Post Purchase Invoice" := true;
        // BETFNIntercompanySetup."Post Purchase Credit Memo" := true;
        BETFNIntercompanySetup.Modify();

        LIbPurchase.CreateOrderType(BETFNOrderTypePurchase, false, false);
        LIbSales.CreateOrderType(BETFNOrderTypeSales, false, false);

        BETFNLibraryInventory.CreateNoSeriesCode(NoSeries, 'IC', 'IC Transfer Orders', true, true, 'IC00010', 'IC99990');

        // Set Fashion Setup
        GetFashionSetup();
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
        BETFNFashionSetup."Non Gross Sales Price necess." := true;
        BETFNFashionSetup."Post direct Transfer with FN" := true;
        BETFNFashionSetup.Validate("IC Order Type (Purchase)", BETFNOrderTypePurchase.Code);
        BETFNFashionSetup.Validate("IC Order Type (Sale)", BETFNOrderTypeSales.Code);
        BETFNFashionSetup.Validate("IC Order Nos.", NoSeries.Code);
        BETFNFashionSetup.Modify();

        BETFNLibraryIntercompany.UpdateICPartnerInICSetup(ICPartnerFrom.Code);
    end;

    local procedure GetICFashionSetup()
    begin
        if GotFashionICSetup then
            exit;

        BETFNIntercompanySetup.Get();
        GotFashionICSetup := true;
    end;

    local procedure GetFashionSetup()
    begin
        if GotFashionICSetup then
            exit;

        BETFNFashionSetup.Get();
        GotFashionICSetup := true;
    end;

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN IC Transfer Order", OnBeforeIsIntercompanyTransfer, '', true, true)]
    local procedure OnBeforeIsIntercompanyTransfer(var IsHandled: Boolean; var Result: Boolean);
    begin
        IsHandled := true;
        Result := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Header", OnBeforeVerifyNoInboundWhseHandlingOnLocation, '', false, false)]
    local procedure OnBeforeVerifyNoInboundWhseHandlingOnLocation(LocationCode: Code[10]; var IsHandled: Boolean);
    begin
        IsHandled := true;
    end;
}