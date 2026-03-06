namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.History;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Request;
using BeTerna.Fashion.Test.LazySetup;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Purchases.Setup;
codeunit 92048 "Warehouse Receipt ITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        PurchaseScenario: Codeunit "PurchaseScenario";
        WhseReceipt: Codeunit "WhseReceiptFactory";
        Assert: Codeunit Assert;
        DefaultReceiveLocationCode: Code[10];
        isInitialized: Boolean;

    [Test]
    procedure CreateWhseReceiptFromPurchOrder()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptHeader2: Record "Warehouse Receipt Header";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        // [FEATURE] [PURCHASE] [WAREHOUSE]
        // [SCENARIO] Create, process and post warehouse receipt from purchase order

        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Purchase Order for location that requires whse. receipt
        Location.Get(GetDefaultReceiveLocationCode());
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        WhseReceipt.SetWhseQtyToReceive(Database::"Purchase Line", PurchaseHeader."No.", false, WarehouseReceiptHeader);

        // [WHEN] Post Whse. Receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Check that whse. receipt doc. doesn't exist anymore and the purchase order is completely posted
        WarehouseReceiptHeader2.Reset();
        WarehouseReceiptHeader2.SetRange("No.", WarehouseReceiptHeader."No.");
        Assert.RecordIsEmpty(WarehouseReceiptHeader2);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindSet(false);
        repeat
            Assert.AreEqual(PurchaseLine.Quantity, PurchaseLine."Quantity Received", '');
        until PurchaseLine.Next() = 0;
    end;

    [Test]
    procedure CronusOverReceipt()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
        QuantityBeforeOverReceipt: Decimal;
        QuantityAfterOverReceipt: Decimal;
        OverreceiptTxt: Label 'Overreceipt quantity not updated in Purchase Order';
    begin
        // [FEATURE] [PURCHASE] [WAREHOUSE]
        // [SCENARIO] Create, process and post warehouse receipt from purchase order with over-receipt
        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Purchase Order for location that requires whse. receipt
        Location.Get(GetDefaultReceiveLocationCode());
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, '');
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.CalcSums("Quantity");
        QuantityBeforeOverReceipt := PurchaseLine.Quantity;
        WhseReceipt.SetWhseQtyToReceive(Database::"Purchase Line", PurchaseHeader."No.", true, WarehouseReceiptHeader);

        // [WHEN] Post Whse. Receipt
        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Check that Overreceipt quantity exists in Purchase Order
        PurchaseLine.CalcSums("Quantity");
        QuantityAfterOverReceipt := PurchaseLine.Quantity;
        if not (QuantityAfterOverReceipt > QuantityBeforeOverReceipt) then
            Assert.Fail(OverreceiptTxt);
    end;

    [Test]
    procedure FashionOverReceiptWithAdvice()
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        Location: Record Location;
        PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Vendor: Record Vendor;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseRequest: Record "Warehouse Request";
        WarehouseEmployee: Record "Warehouse Employee";
        BETFNGetSourceAdvices: Report "BET FN Get Source Advices";
        Advice: Codeunit "AdviceScenario";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        QuantityBeforeOverReceipt: Decimal;
        QuantityAfterOverReceipt: Decimal;
        OverreceiptTxt: Label 'Overreceipt quantity not updated in Purchase Order';
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Create purchase order for advice location, create warehouse receipt, post created advice.
        // [GIVEN] FN Test Setup.
        Initialize();
        Advice.SetupAdviceProcess();

        // [GIVEN] The code creates a vendor, purchase order, and warehouse employees, releases the purchase order, creates a warehouse receipt from the purchase order, 
        // processes the receipt lines, receives the warehouse document, creates and modifies warehouse receipt headers, sets and finds warehouse requests, and 
        // calculates the purchase line quantity.

        Advice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        PurchaseScenario.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, Vendor."No.");
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);
        PurchaseScenario.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        PurchaseScenario.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetRange("Whse. Receipt No.", WarehouseReceiptHeader."No.");
        BETFNAdviceHeader.FindFirst();

        Location.Get(PurchaseHeader."Location Code");

        Clear(WarehouseReceiptHeader);
        LibraryWarehouse.CreateWarehouseReceiptHeader(WarehouseReceiptHeader);
        WarehouseReceiptHeader.Validate("BET FN Destination Type", WarehouseReceiptHeader."BET FN Destination Type"::Vendor);
        WarehouseReceiptHeader.Validate("BET FN Destination No", PurchaseHeader."Buy-from Vendor No.");
        WarehouseReceiptHeader.Validate("Location Code", Location."BET FN Advice Def Target Loc");
        WarehouseReceiptHeader.Modify();

        WarehouseRequest.SetRange(Type, WarehouseRequest.Type::Inbound);
        WarehouseRequest.SetRange("Source No.", BETFNAdviceHeader."No.");
        WarehouseRequest.SetRange("Document Status", WarehouseRequest."Document Status"::Released);
        WarehouseRequest.SetRange("Destination Type", WarehouseRequest."Destination Type"::Vendor);
        WarehouseRequest.SetRange("Destination No.", WarehouseReceiptHeader."BET FN Vendor No");
        WarehouseRequest.SetRange("Location Code", WarehouseReceiptHeader."Location Code");
        WarehouseRequest.SetRange("BET FN Currency Code", WarehouseReceiptHeader."BET FN Currency Code");
        WarehouseRequest.SetRange("Completely Handled", false);
        WarehouseRequest.FindFirst();

        BETFNGetSourceAdvices.SetOneCreatedReceiptHeader(WarehouseReceiptHeader);
        BETFNGetSourceAdvices.UseRequestPage(false);
        BETFNGetSourceAdvices.SetTableView(WarehouseRequest);
        BETFNGetSourceAdvices.RunModal();

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.CalcSums("Quantity");
        QuantityBeforeOverReceipt := PurchaseLine.Quantity;

        // [WHEN] Overreceipt is set in Warehouse Receipt Line
        WhseReceipt.SetWhseQtyToReceive(Database::"BET FN Advice Line", BETFNAdviceHeader."No.", true, WarehouseReceiptHeader);

        // [THEN] Posts warehouse receipt lines, calculates the total quantity of posted lines, asserts that the quantity after over-receipt is greater than before
        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindSet();
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);

        PostedWhseReceiptHeader.Reset();
        PostedWhseReceiptHeader.SetRange("Whse. Receipt No.", WarehouseReceiptLine."No.");
        PostedWhseReceiptHeader.FindFirst();
        PostedWhseReceiptLine.Reset();
        PostedWhseReceiptLine.SetRange("No.", PostedWhseReceiptHeader."No.");
        PostedWhseReceiptLine.CalcSums(Quantity);
        QuantityAfterOverReceipt := PostedWhseReceiptLine.Quantity;
        if not (QuantityAfterOverReceipt > QuantityBeforeOverReceipt) then
            Assert.Fail(OverreceiptTxt);
    end;


    local procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseHeader: Record "Purchase Header";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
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

        // No Series 
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate(Advices, LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Validate("Posted Advice Nos.", LibraryERM.CreateNoSeriesCode());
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

    local procedure GetDefaultReceiveLocationCode(): Code[10]
    var
        Location: Record Location;
    begin
        if DefaultReceiveLocationCode <> '' then
            exit(DefaultReceiveLocationCode);

        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        DefaultReceiveLocationCode := Location.Code;
        exit(DefaultReceiveLocationCode);
    end;
}



