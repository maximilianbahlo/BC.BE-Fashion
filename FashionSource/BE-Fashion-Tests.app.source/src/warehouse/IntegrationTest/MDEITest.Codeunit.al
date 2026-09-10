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
        MDEFixtureLib: Codeunit MDEFixture;
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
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

        // Guard against leaked queue values from a previous test.
        LibraryVariableStorage.Clear();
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

        // [THEN] Both expected messages fired exactly once
        LibraryVariableStorage.AssertEmpty();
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
    begin
        if isInitialized then
            exit;

        // Shared setup, centralized in MDEFixture (Fixture role: baseline test
        // context/preconditions, see docs/Test-Library-Types-and-Test-Levels.md)
        // so it is not duplicated across every MDE test codeunit (previously
        // duplicated verbatim in "FreeTakeProcessDefITest", including a latent
        // bug where BETFNBEWarehouseSetup.Modify() was called without a
        // preceding Get()).
        MDEFixtureLib.InitializeMDETestEnvironment();

        isInitialized := true;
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

