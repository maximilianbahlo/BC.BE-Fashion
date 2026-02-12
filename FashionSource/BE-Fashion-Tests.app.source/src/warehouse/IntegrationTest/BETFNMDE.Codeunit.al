namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Inventory;
using System.TestLibraries.Utilities;
using Microsoft.Warehouse.Document;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Structure;
using BeTerna.Fashion.Test.LazySetup;
codeunit 92046 "BET FN MDE"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryWarehouse: Codeunit "BET FN Library - Warehouse";
        BETFNLibraryMDE: Codeunit "BET FN Library MDE";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        BETFNLibraryInventory: Codeunit "BET FN Library - Inventory";
        isInitialized: Boolean;
        SingleOrderPickSetupRun: Boolean;
        FieldOnTableTxt: Label '%1 on %2', Comment = '%1 is Field Name, %2 is Tablecaption';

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
        Location := BETFNLibraryMDE.GetBinMandatoryLocationForMDE();

        // [GIVEN] Setup Whse Journal
        BETFNLibraryWarehouse.InitMDEWhseJournal(Location.Code);

        // [GIVEN] Create Posted Whse. Receipt
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        BETFNLibraryPurchase.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        BETFNLibraryPurchase.SetQtyToReceive(WarehouseReceiptHeader);
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        PostedWhseReceiptHeader := BETFNLibraryPurchase.GetLastPostedWhseReceipt(WarehouseReceiptHeader."No.");

        // [GIVEN] Target Bin Code
        TargetBin := BETFNLibraryMDE.CreatePickingBin(Location.Code);

        // [WHEN] Put Away is processed
        BETFNLibraryMDE.ProcessPutAway(PostedWhseReceiptHeader, TargetBin.Code);

        // [THEN] 
        VerifyPutAway(PostedWhseReceiptHeader, TargetBin.Code);
    end;

    // [Test]
    // [HandlerFunctions('PickSingleOrderMessHandler')]
    // procedure SingleOrderPicking()
    // var
    //     Location: Record Location;
    //     SalesHeader: Record "Sales Header";
    //     WarehouseShipmentHeader: Record "Warehouse Shipment Header";
    //     WarehouseActivityHeader: Record "Warehouse Activity Header";
    //     OrdersCreatedMsg: Label 'Orders created';
    //     PickFinMsg: Label 'Picking finished';
    // begin
    //     // [FEATURE] [WAREHOUSE] [MDE]
    //     // [SCENARIO] [MDE Picking Process for Warehouse Shipment]

    //     // [GIVEN] Call neccessary Setups
    //     Initialize();
    //     CallMDESingleOrderPickingSetup();

    //     LibraryVariableStorage.Enqueue(OrdersCreatedMsg);
    //     LibraryVariableStorage.Enqueue(PickFinMsg);

    //     // [GIVEN] Location
    //     Location := BETFNLibraryMDE.GetBinMandatoryLocationForMDE();

    //     // [GIVEN] Setup Whse Journal
    //     BETFNLibraryWarehouse.InitMDEWhseJournal(Location.Code);

    //     // [GIVEN] Sales Order with Inventory
    //     BETFNLibrarySales.CreateSalesOrder_FN(SalesHeader, Location.Code, false, '');
    //     LibrarySales.ReleaseSalesDocument(SalesHeader);
    //     BETFNLibrarySales.PostInventorySalesOrder(SalesHeader);

    //     // [GIVEN] Warehouse Shipment for Sales Order
    //     WarehouseShipmentHeader := BETFNLibrarySales.AllocateSalesOrder(SalesHeader);

    //     // [GIVEN Picking Document]
    //     WarehouseActivityHeader := BETFNLibraryMDE.CreatePickingDoc(WarehouseShipmentHeader);

    //     // [WHEN] Process MDE (Single Order) Picking
    //     BETFNLibraryMDE.ProcessMDEPickingSingleOrder(WarehouseActivityHeader);

    //     // [THEN] Verify that all items (quantities) are in Shipment Zone
    //     VerifyPickingSingleOrder(WarehouseShipmentHeader);
    // end;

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

        Assert.AreEqual(PostedWhseReceiptLine.Quantity, BinContent.Quantity, StrSubstNo(FieldOnTableTxt, BinContent.FieldCaption(Quantity), BinContent.TableCaption));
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
            Assert.AreEqual(WarehouseShipmentLine.Quantity, BinContent.Quantity, StrSubstNo(FieldOnTableTxt, BinContent.Quantity, BinContent.TableCaption));
        until WarehouseShipmentLine.Next() = 0;
    end;
    #endregion Verify Functions

    #region Helper
    local procedure Initialize()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNShippingUnit: Record "BET FN Shipping Unit";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if isInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();  // Must be refactored, called from every Testcodeunit

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        // MDE Default Shipping Unit
        Clear(BETFNShippingUnit);
        BETFNLibraryInventory.CreateShippingUnit(BETFNShippingUnit);
        BETFNBEWarehouseSetup."MDE Default Shipping Unit" := BETFNShippingUnit.Code;
        BETFNBEWarehouseSetup.Modify();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();

        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        isInitialized := true;
        Commit();
    end;

    local procedure CallMDESingleOrderPickingSetup();
    begin
        if SingleOrderPickSetupRun then
            exit;

        BETFNLibraryMDE.MDESingleOrderPickingSetup();
        SingleOrderPickSetupRun := true;
    end;

    #endregion Helper

    #region Handlers
    [MessageHandler]
    procedure PickSingleOrderMessHandler(Message: Text[1024])
    begin
        Assert.ExpectedMessage(LibraryVariableStorage.DequeueText(), Message);
    end;

    #endregion Handlers
}