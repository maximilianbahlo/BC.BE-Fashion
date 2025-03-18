codeunit 92036 "BET FN Scan Check"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit Assert;
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
        LibraryApplicationArea: Codeunit "Library - Application Area";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryScanCheck: Codeunit "BET FN Library Scan Check";
        IsInitialized: Boolean;
        StrMenuTransferOrderPostTypeHandlerChoice: Integer;

    [Test]
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler')]
    procedure CreateScanCheckForTransferOrderShipment()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";

    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan check document from transfer order

        // [GIVEN] FN Test Setup + Transferorder 

        Initialize(false, false);
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment

        // [WHEN] Create ScanCheck Document
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [THEN] ScanCheck Document Created
        LibraryScanCheck.TestScanCheckDocumentExists(ScanCheckHeader, ScanCheckHeader."Document No.");
        // [THEN] ScanCheckLines Created
        LibraryScanCheck.TestScanCheckLinesWithFullQtyExists(TransferHeader, ScanCheckHeader);
    end;

    [Test]
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler')]
    procedure CreateScanCheckForTransferOrderShipmentSingleIdent()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNLibraryIndent: Codeunit "BET FN Library Indent";

    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan chcck document from transfer order

        // [GIVEN] FN Test Setup + Trasferorder 

        Initialize(true, false);
        BETFNLibraryIndent.InitializeForTrackedItem(true, false);
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrderWithSerialNos(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment

        // [WHEN] Create ScanCheck Document
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [THEN] ScanCheck Document Created
        LibraryScanCheck.TestScanCheckDocumentExists(ScanCheckHeader, ScanCheckHeader."Document No.");
        // [THEN] ScanCheckLines Created
        LibraryScanCheck.TestScanCheckLinesWithFullQtyExists(TransferHeader, ScanCheckHeader);
    end;

    [Test]
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler')]
    procedure ScanAndPostForTransferOrderShipment()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";

        ScanCheckDocPosted: Boolean;
    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan check document from transfer order

        // [GIVEN] transfer order + scan document + qty. on stock

        Initialize(false, false);
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        LibraryScanCheck.CreateStockQtysForTransferLines(TransferHeader, FromLocation);
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [WHEN] Scan Lines
        LibraryScanCheck.CreateScanLinesForAllQty(ScanCheckHeader);

        // [THEN] ScanCheck Document can be posted
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.Equal(ScanCheckDocPosted, true);

    end;

    [Test]
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler')]
    procedure ScanAndPostForTransferOrderShipmentSingleIdent()
    var
        TransferHeader: Record "Transfer Header";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";


        ScanCheckDocPosted: Boolean;
    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan check document from transfer order

        // [GIVEN] transfer order + scan document + qty. on stock

        Initialize(true, false);

        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrderWithSerialNos(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        LibraryScanCheck.CreateStockQtysForTransferLines(TransferHeader, FromLocation);
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment

        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [WHEN] Scan Lines
        LibraryScanCheck.CreateScanLinesForAllQty(ScanCheckHeader);

        // [THEN] ScanCheck Document can be posted
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.Equal(ScanCheckDocPosted, true);

    end;

    local procedure Initialize(WithSerialNo: Boolean; WithLotNo: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNCreateFNDemoData: Codeunit "BET FN Create FN Demo Data";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLibraryIndent: Codeunit "BET FN Library Indent";
    begin
        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if IsInitialized then
            exit;

        // Create FN Demo Data
        BETFNCreateFNDemoData.Run();

        // No Series
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Scan Check Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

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

        // init scan check
        LibraryScanCheck.InitScanCheckMgt();
        BETFNLibraryIndent.InitializeForTrackedItem(WithSerialNo, WithLotNo);

        IsInitialized := true;
        Commit();
    end;


    [StrMenuHandler]
    procedure StrMenuTransferOrderPostTypeHandler(Options: Text[1024]; var Choice: Integer; Instruction: Text[1024])
    begin
        Choice := StrMenuTransferOrderPostTypeHandlerChoice;
    end;

    [PageHandler]
    procedure ScanCheckBrickPageHandler(var ScanCheckBrick: Page "BET FN Scan Check Brick")
    begin
    end;

}