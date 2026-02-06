namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Ledger;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Sales.Setup;
using Microsoft.Finance.GeneralLedger.Setup;
codeunit 92036 "BET FN Scan Check"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNLibraryTransfer: Codeunit "BET FN Library - Transfer";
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
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler,MessageHandler')]
    procedure CreateAndPostTransferOrderWithoutTransit()
    var
        TransferHeader: Record "Transfer Header";
        FromLocation: Record Location;
        ToLocation: Record Location;
        InTransitLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ScanCheckDocPosted: Boolean;
    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan check document from transfer order without transit

        // [GIVEN] transfer order + scan document + qty. on stock

        Initialize(false, false);

        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, '', false);
        LibraryScanCheck.CreateStockQtysForTransferLines(TransferHeader, FromLocation);
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [WHEN] Scan Lines
        LibraryScanCheck.CreateScanLinesForAllQty(ScanCheckHeader);

        // [THEN] ScanCheck Document can be posted
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.Equal(ScanCheckDocPosted, true);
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

        // [GIVEN] FN Test Setup + Transferorder 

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
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment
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
        Initialize(true, false);

        // [GIVEN] transfer order + scan document + qty. on stock
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrderWithSerialNos(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        LibraryScanCheck.CreateStockQtysForTransferLines(TransferHeader, FromLocation);
        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment

        // [GIVEN] Scan Document exists
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [WHEN] Scan Lines
        LibraryScanCheck.CreateScanLinesForAllQty(ScanCheckHeader);

        // [THEN] ScanCheck Document can be posted
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.Equal(ScanCheckDocPosted, true);
    end;

    [Test]
    [HandlerFunctions('StrMenuTransferOrderPostTypeHandler,ScanCheckBrickPageHandler')]
    procedure ScanAndPostForTransferOrderShipmentOverShipment()
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        InTransitLocation: Record Location;
        FromLocation: Record Location;
        ToLocation: Record Location;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        BETFNScanCheckLine: Record "BET FN Scan Check Line";
        ScanCheckSourceTable: Record "BET FN Scan Check Source Table";
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ScanCheckDocPosted: Boolean;
        TotalQtyOnScanCheck, TotalQtyOnTransferOrder : Decimal;
    begin
        // [FEATURE] [Scan Check Mgt.]
        // [SCENARIO] create scan check document from transfer order, post it and assert over shipment
        Initialize(false, false);

        // [GIVEN] Setup for over shipment
        ScanCheckSourceTable.Get(Database::"Transfer Header");
        ScanCheckSourceTable."Allow Overship" := true;
        ScanCheckSourceTable.Modify();

        // [GIVEN] transfer order + scan document + qty. on stock
        LibraryWarehouse.CreateTransferLocations(FromLocation, ToLocation, InTransitLocation);
        BETFNLibraryTransfer.CreateTransferOrder_FN(TransferHeader, FromLocation.Code, ToLocation.Code, InTransitLocation.Code, false);
        LibraryScanCheck.CreateStockQtysForTransferLines(TransferHeader, FromLocation);

        StrMenuTransferOrderPostTypeHandlerChoice := 1; // shipment
        LibraryScanCheck.CreateScanDocument(TransferHeader, ScanCheckHeader);

        // [WHEN] Scan Lines
        LibraryScanCheck.CreateScanLinesForAllQty(ScanCheckHeader);
        OvershipForAllScanCheckLines(ScanCheckHeader, 2);

        // [THEN] Scan Check Document can be posted with approval and quantity is equal between transfer order and scan check
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.AreEqual(ScanCheckDocPosted, false, 'Expected Approvment'); // has to be approved

        BETFNScanCheckLine.Reset();
        BETFNScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        BETFNScanCheckLine.SetRange("Scan Line Type", BETFNScanCheckLine."Scan Line Type"::SKU);
        BETFNScanCheckLine.CalcSums("Qty. Recorded");
        TotalQtyOnScanCheck := BETFNScanCheckLine."Qty. Recorded";

        ScanCheckMgt.ApproveScanCheck(ScanCheckHeader, false);
        ScanCheckDocPosted := ScanCheckMgt.FinishScanPostDocDeleteScan(ScanCheckHeader, false);
        Assert.AreEqual(ScanCheckDocPosted, true, 'Expected Posted'); // was posted

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.CalcSums("Quantity");
        TotalQtyOnTransferOrder := TransferLine.Quantity;

        Assert.AreEqual(TotalQtyOnScanCheck, TotalQtyOnTransferOrder, 'Expected equal Qty');
    end;

    local procedure OvershipForAllScanCheckLines(var ScanCheckHeader: Record "BET FN Scan Check Header"; OverShipQty: Integer)
    var
        ScanCheckLine: Record "BET FN Scan Check Line";
        BETFNLibraryScanCheck: Codeunit "BET FN Library Scan Check";
        LineNo, Index : Integer;
    begin
        ScanCheckLine.Reset();
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Scan Line Type", ScanCheckLine."Scan Line Type"::SKU);
        if ScanCheckLine.FindSet(true) then
            repeat
#pragma warning disable AL0603
                BETFNLibraryTransfer.CreateAndPostItemJrnlWithLocationAndCost_FN(Enum::"Item Ledger Entry Type"::"Positive Adjmt.", ScanCheckLine."Item No.", OverShipQty, 0.0, ScanCheckHeader."Document Location Code", ScanCheckLine."Variant Code");
#pragma warning restore AL0603

                for Index := 1 to OverShipQty do
                    BETFNLibraryScanCheck.ScanLine(ScanCheckHeader, false, ScanCheckLine."GTIN Code", LineNo);
            until ScanCheckLine.Next() = 0;
    end;

    local procedure Initialize(WithSerialNo: Boolean;
WithLotNo: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNLibraryIndent: Codeunit "BET FN Library Indent";
    begin

        LibraryVariableStorage.Clear();
        LibrarySetupStorage.Restore();

        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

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

    [MessageHandler]
    procedure MessageHandler(Message: Text[1024])
    begin
    end;

}