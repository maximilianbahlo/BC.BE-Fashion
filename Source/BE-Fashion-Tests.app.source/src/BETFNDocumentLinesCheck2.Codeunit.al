codeunit 92040 "BET FN Document Lines Check 2"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryPurchase: Codeunit "Library - Purchase";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        LibrarySales: Codeunit "Library - Sales";
        BETFNLibrarySales: Codeunit "BET FN Library - Sales";
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        LibraryPriceCalculation: Codeunit "Library - Price Calculation";
        IsInitialized: Boolean;
    #region test funcs
    [Test]
    [HandlerFunctions('ConfirmHandlerTrue')]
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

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
    [HandlerFunctions('ConfirmHandlerTrue')]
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Sales Order.
        BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Purchase Order.
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');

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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);

        // [GIVEN] Create Purchase Order.
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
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
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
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
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, true);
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

    local procedure Initialize()
    var
        SalesHeader: Record "Sales Header";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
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

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // FN Standardeinrichtung aktivieren
        BETFNFashionInitialize.EnableDefaultFNChecks();
        BETFNHelpersSetup.DisableInitQtyToShipInWhseShipment();

        // No unique bin codes
        BETFNHelpersSetup.DisableUniqueBinCode();

        BETFNHelpersSetup.EnableCompleteWhseShipment();

        // Keine VK-Preis-Prüfung für Zugänge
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
    procedure ConfirmHandlerTrue(Question: Text; var Reply: Boolean)
    begin
        Reply := true;
    end;
    #endregion
}