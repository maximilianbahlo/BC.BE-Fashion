namespace BeTerna.Fashion.Test.FnCore;

using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using BeTerna.Fashion.Test.Inventory;
using Microsoft.Sales.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Inventory.Transfer;
using Microsoft.Pricing.Calculation;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
codeunit 92040 "Document Lines Check T ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPurchase: Codeunit "Library - Purchase";
        PurchaseScenario: Codeunit PurchaseScenario;
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit SalesScenario;
        TransferScenario: Codeunit TransferScenario;
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        DefaultSimpleLocationCode: Code[10];
        IsInitialized: Boolean;
    #region test funcs
    [Test]
    procedure SalesOrderValidateAfterReopenShip()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Ship and reopen Fashion sales order. Try to change variant releated fields on line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Ship sales order (post).
        LibrarySales.PostSalesDocument(SalesHeader, true, false);

        // [WHEN] Reopen Sales Document
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [THEN] Verify Item releated fields on Sales Lines are not allowed to modify.
        GetFirstSalesLine(SalesHeader, SalesLine);

        asserterror SalesLine.Validate("Variant Code", '');
        asserterror SalesLine.Validate("BET FN Size Run", '');
        asserterror SalesLine.Validate("BET FN Size", '');
        asserterror SalesLine.Validate("BET FN Colour", '');
    end;

    [Test]
    procedure SalesOrderValidateAfterReopenShipAndInvoice()
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Location: Record Location;
    begin
        // [FEATURE] [Sales]
        // [SCENARIO] Ship, invoice and reopen Fashion sales order. Try to change variant releated fields on line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Sales Order.
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');

        // [GIVEN] Ship and invoice sales order (post).
        LibrarySales.PostSalesDocument(SalesHeader, true, true);

        // [WHEN] Reopen Sales Document
        LibrarySales.ReopenSalesDocument(SalesHeader);

        // [THEN] Verify Item releated fields on Sales Lines are not allowed to modify.
        GetFirstSalesLine(SalesHeader, SalesLine);

        asserterror SalesLine.Validate("Variant Code", '');
        asserterror SalesLine.Validate("BET FN Size Run", '');
        asserterror SalesLine.Validate("BET FN Size", '');
        asserterror SalesLine.Validate("BET FN Colour", '');
    end;

    [Test]
    procedure PurchaseOrderValidateAfterReopenShip()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Location: Record Location;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Ship and reopen Fashion purchase order. Try to change variant releated fields on line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Purchase Order.
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');

        // [GIVEN] Ship Purchase order (post).
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, false);

        // [WHEN] Reopen Purchase Document
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] Verify Item releated fields on Purchase Lines are not allowed to modify.
        GetFirstPurchaseLine(PurchaseHeader, PurchaseLine);

        asserterror PurchaseLine.Validate("Variant Code", '');
        asserterror PurchaseLine.Validate("BET FN Size Run", '');
        asserterror PurchaseLine.Validate("BET FN Size", '');
        asserterror PurchaseLine.Validate("BET FN Colour", '');
    end;

    [Test]
    procedure PurchaseOrderValidateAfterReopenShipAndInvoice()
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Location: Record Location;
    begin
        // [FEATURE] [Purchase]
        // [SCENARIO] Ship, invoice and reopen Fashion purchase order. Try to change variant releated fields on line.

        // [GIVEN] Setup FN demonstration data.
        Initialize();

        // [GIVEN] Create Location.
        Location.Get(GetDefaultSimpleLocationCode());

        // [GIVEN] Create Purchase Order.
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        GetFirstPurchaseLine(PurchaseHeader, PurchaseLine);
        PurchaseLine.Quantity += 1; // so the Purchase Order will not get deleted
        PurchaseLine.Modify();

        // [GIVEN] Ship and invoice Purchase order (post).
        LibraryPurchase.PostPurchaseDocument(PurchaseHeader, true, true);

        // [WHEN] Reopen Purchase Document
        LibraryPurchase.ReopenPurchaseDocument(PurchaseHeader);

        // [THEN] Verify Item releated fields on Purchase Lines are not allowed to modify.
        GetFirstPurchaseLine(PurchaseHeader, PurchaseLine);
        asserterror PurchaseLine.Validate("Variant Code", '');
        asserterror PurchaseLine.Validate("BET FN Size Run", '');
        asserterror PurchaseLine.Validate("BET FN Size", '');
        asserterror PurchaseLine.Validate("BET FN Colour", '');
    end;

    [Test]
    procedure TransferOrderValidateAfterReopenShip()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
    begin
        // [FEATURE] [Transfer]
        // [SCENARIO]  Ship and reopen Fashion transfer order. Try to change variant releated fields on line.

        // [GIVEN] Setup.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [GIVEN] Transfer order ship (post)
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [WHEN] Reopen Transfer Order
        LibraryWarehouse.ReopenTransferOrder(TransferHeader);

        // [THEN] Verify Item releated fields on Transfer Lines are not allowed to modify.
        GetFirstTransferLine(TransferHeader, TransferLine);
        asserterror TransferLine.Validate("Variant Code", '');
        asserterror TransferLine.Validate("BET FN Size Run", '');
        asserterror TransferLine.Validate("BET FN Size", '');
        asserterror TransferLine.Validate("BET FN Colour", '');

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(true);
    end;

    [Test]
    procedure TransferOrderValidateAfterReopenShipAndReceive()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
    begin
        // [FEATURE] [Transfer]
        // [SCENARIO]  Ship, receive and reopen Fashion transfer order. Try to change variant releated fields on line.

        // [GIVEN] Setup.
        Initialize();
        LibrarySales.SetStockoutWarning(false);

        // [GIVEN] Create Transfer Order
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        TransferScenario.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);

        // [GIVEN] Transfer order ship and receive (post)
        LibraryWarehouse.PostTransferOrder(TransferHeader, true, false);

        // [WHEN] Reopen Transfer Order
        LibraryWarehouse.ReopenTransferOrder(TransferHeader);

        // [THEN] Verify Item releated fields on Transfer Lines are not allowed to modify.
        GetFirstTransferLine(TransferHeader, TransferLine);
        asserterror TransferLine.Validate("Variant Code", '');
        asserterror TransferLine.Validate("BET FN Size Run", '');
        asserterror TransferLine.Validate("BET FN Size", '');
        asserterror TransferLine.Validate("BET FN Colour", '');

        // Tear Down: Cleanup of Setup Done
        LibrarySales.SetStockoutWarning(true);
    end;

    #endregion

    #region helpers and handlers

    local procedure GetDefaultSimpleLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultSimpleLocationCode = '' then begin
            LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
            DefaultSimpleLocationCode := Location.Code;
        end;

        exit(DefaultSimpleLocationCode);
    end;

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyBillToCustomerAddressNotificationId());
        SalesHeader.DontNotifyCurrentUserAgain(SalesHeader.GetModifyCustomerAddressNotificationId());

        if IsInitialized then
            exit;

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

        LibraryApplicationArea.EnableFoundationSetup();
        LibraryERMCountryData.CreateVATData();
        LibraryERMCountryData.UpdateGeneralLedgerSetup();
        LibraryERMCountryData.UpdateSalesReceivablesSetup();
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibrarySetupStorage.Save(Database::"Sales & Receivables Setup");
        LibrarySetupStorage.Save(Database::"General Ledger Setup");
        IsInitialized := true;
        Commit();
    end;

    local procedure GetFirstSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
        SalesHeader.Get(SalesHeader."Document Type", SalesHeader."No.");
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.FindFirst();
    end;

    local procedure GetFirstPurchaseLine(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseHeader.Get(PurchaseHeader."Document Type", PurchaseHeader."No.");
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
    end;

    local procedure GetFirstTransferLine(TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line")
    begin
        TransferHeader.Get(TransferHeader."No.");
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.FindFirst();
    end;


    /// <summary>
    /// Returns true for confirm
    /// </summary>
    [ConfirmHandler]
    procedure ConfirmHandlerTrue(_Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;
    #endregion
}

