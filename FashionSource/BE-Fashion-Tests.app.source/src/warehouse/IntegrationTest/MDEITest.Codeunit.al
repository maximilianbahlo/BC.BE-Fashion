namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Structure;
using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Warehouse.Activity;
codeunit 92046 "MDE ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        PurchaseScenario: Codeunit "PurchaseScenario";
        WarehouseHelper: Codeunit "WarehouseHelper";
        MDEScenario: Codeunit "MDEScenario";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        InventoryScenario: Codeunit "InventoryScenario";
        LibrarySales: Codeunit "Library - Sales";
        SalesScenario: Codeunit "SalesScenario";
        isInitialized: Boolean;
        SingleOrderPickSetupRun: Boolean;
        FieldOnTableTxt: Label '%1 on %2', Comment = '%1 is Field Name, %2 is Tablecaption';
        UnexpectedMessageErr: Label 'Unexpected message. Expected token: %1. Actual message: %2', Comment = '%1 expected token %2 actual message';
        OrdersCreatedEnLbl: Label 'Orders created';
        OrdersCreatedDeLbl: Label 'Orders erstellt';
        PickFinishedEnLbl: Label 'Picking finished';
        PickFinishedDeLbl: Label 'Kommissionierung abgeschlossen';

    [Test]
    procedure PutAway()
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        TargetBin: Record Bin;
    begin
        // [FEATURE] [WAREHOUSE] [MDE]
        // [SCENARIO] [Put Away Items from a posted Warehouse Receipt]

        // [GIVEN] Fashion Demo Setup
        Initialize();

        // [GIVEN] Bin Mandatory Location
        Location := MDEScenario.GetBinMandatoryLocationForMDE();

        // [GIVEN] Setup Whse Journal
        WarehouseHelper.InitMDEWhseJournal(Location.Code);

        // [GIVEN] Create Posted Whse. Receipt
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        PurchaseScenario.SetQtyToReceive(WarehouseReceiptHeader);
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        PostedWhseReceiptHeader := PurchaseScenario.GetLastPostedWhseReceipt(WarehouseReceiptHeader."No.");

        // [GIVEN] Target Bin Code
        TargetBin := MDEScenario.CreatePickingBin(Location.Code);

        // [WHEN] Put Away is processed
        MDEScenario.ProcessPutAway(PostedWhseReceiptHeader, TargetBin.Code);

        // [THEN] 
        VerifyPutAway(PostedWhseReceiptHeader, TargetBin.Code);
    end;

    [Test]
    [HandlerFunctions('PickSingleOrderMessHandler')]
    procedure SingleOrderPicking()
    var
        Location: Record Location;
        SalesHeader: Record "Sales Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        OrdersCreatedMsg: Label 'Orders created';
        PickFinMsg: Label 'Picking finished';
    begin
        // [FEATURE] [WAREHOUSE] [MDE]
        // [SCENARIO] [MDE Picking Process for Warehouse Shipment]

        // [GIVEN] Call neccessary Setups
        Initialize();
        CallMDESingleOrderPickingSetup();

        LibraryVariableStorage.Enqueue(OrdersCreatedMsg);
        LibraryVariableStorage.Enqueue(PickFinMsg);

        // [GIVEN] Location
        Location := MDEScenario.GetBinMandatoryLocationForMDE();

        // [GIVEN] Setup Whse Journal
        WarehouseHelper.InitMDEWhseJournal(Location.Code);

        // [GIVEN] Sales Order with Inventory
        SalesScenario.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
        LibrarySales.ReleaseSalesDocument(SalesHeader);
        SalesScenario.PostInventorySalesOrder(SalesHeader);

        // [GIVEN] Warehouse Shipment for Sales Order
        WarehouseShipmentHeader := SalesScenario.AllocateSalesOrder(SalesHeader);

        // [GIVEN Picking Document]
        WarehouseActivityHeader := MDEScenario.CreatePickingDoc(WarehouseShipmentHeader);

        // [WHEN] Process MDE (Single Order) Picking
        MDEScenario.ProcessMDEPickingSingleOrder(WarehouseActivityHeader);

        // [THEN] Verify that all items (quantities) are in Shipment Zone
        VerifyPickingSingleOrder(WarehouseShipmentHeader);
    end;

    #region Verify Functions
    local procedure VerifyPutAway(PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; TargeBinCode: Code[20])
    var
        Location: Record Location;
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
    begin
        Location.Get(PostedWhseReceiptHeader."Location Code");
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");

        PostedWhseReceiptLine.FindSet(false);
        repeat
            VerifyBinContentForPutAway(PostedWhseReceiptLine, Location, TargeBinCode);
        until PostedWhseReceiptLine.Next() = 0;
    end;

    local procedure VerifyBinContentForPutAway(PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; Location: Record Location; TargetBinCode: Code[20])
    var
        BinContent: Record "Bin Content";
    begin
        BinContent.Reset();
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetRange("Bin Code", TargetBinCode);
        BinContent.SetRange("Item No.", PostedWhseReceiptLine."Item No.");
        BinContent.SetRange("Variant Code", PostedWhseReceiptLine."Variant Code");

        Assert.RecordIsNotEmpty(BinContent);

        BinContent.FindLast();

        BinContent.CalcFields(Quantity);

        Assert.AreEqual(PostedWhseReceiptLine.Quantity, BinContent.Quantity, StrSubstNo(FieldOnTableTxt, BinContent.FieldCaption(Quantity), BinContent.TableCaption()));
    end;

    local procedure VerifyPickingSingleOrder(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BinContent: Record "Bin Content";
        Location: Record Location;
    begin
        Location.Get(WarehouseShipmentHeader."Location Code");

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.FindSet(false);
        repeat
            BinContent.Get(WarehouseShipmentLine."Location Code", Location."Shipment Bin Code", WarehouseShipmentLine."Item No.", WarehouseShipmentLine."Variant Code", WarehouseShipmentLine."Unit of Measure Code");

            BinContent.CalcFields(Quantity);
            Assert.AreEqual(WarehouseShipmentLine.Quantity, BinContent.Quantity, StrSubstNo(FieldOnTableTxt, BinContent.Quantity, BinContent.TableCaption()));
        until WarehouseShipmentLine.Next() = 0;
    end;
    #endregion Verify Functions

    #region Helper
    local procedure Initialize()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNShippingUnit: Record "BET FN Shipping Unit";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        LibraryERM: Codeunit "Library - ERM";
    begin
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();  // Must be refactored, called from every Testcodeunit

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // Required by picking proposal creation in newer app versions.
        BETFNFashionSetup.Get();
        if BETFNFashionSetup.Allocations = '' then begin
            BETFNFashionSetup.Validate(Allocations, LibraryERM.CreateNoSeriesCode());
            BETFNFashionSetup.Modify();
        end;

        // MDE Default Shipping Unit
        Clear(BETFNShippingUnit);
        InventoryScenario.CreateShippingUnit(BETFNShippingUnit);
        BETFNBEWarehouseSetup."MDE Default Shipping Unit" := BETFNShippingUnit.Code;
        BETFNBEWarehouseSetup.Modify();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        isInitialized := true;
        Commit();
    end;

    local procedure CallMDESingleOrderPickingSetup()
    begin
        if SingleOrderPickSetupRun then
            exit;

        MDEScenario.MDESingleOrderPickingSetup();
        SingleOrderPickSetupRun := true;
    end;

    #endregion Helper

    #region Handlers
    [MessageHandler]
    procedure PickSingleOrderMessHandler(Message: Text[1024])
    var
        ExpectedMessageToken: Text;
    begin
        ExpectedMessageToken := LibraryVariableStorage.DequeueText();

        case ExpectedMessageToken of
            OrdersCreatedEnLbl:
                Assert.IsTrue(
                    ContainsTextIgnoreCase(Message, OrdersCreatedEnLbl) or ContainsTextIgnoreCase(Message, OrdersCreatedDeLbl),
                    StrSubstNo(UnexpectedMessageErr, ExpectedMessageToken, Message));
            PickFinishedEnLbl:
                Assert.IsTrue(
                    ContainsTextIgnoreCase(Message, PickFinishedEnLbl) or ContainsTextIgnoreCase(Message, PickFinishedDeLbl),
                    StrSubstNo(UnexpectedMessageErr, ExpectedMessageToken, Message));
            else
                Assert.ExpectedMessage(ExpectedMessageToken, Message);
        end;
    end;

    local procedure ContainsTextIgnoreCase(SourceText: Text; SearchText: Text): Boolean
    begin
        exit(StrPos(UpperCase(SourceText), UpperCase(SearchText)) > 0);
    end;

    #endregion Handlers
}

