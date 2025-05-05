codeunit 92048 "BET FN Warehouse Receipt"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        LibraryPurchase: Codeunit "Library - Purchase";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryVariableStorage: Codeunit "Library - Variable Storage";
        LibrarySetupStorage: Codeunit "Library - Setup Storage";
        BETFNLibraryPurchase: Codeunit "BET FN Library - Purchase";
        BETFNLibraryWhseReceipt: Codeunit "BET FN Library Whse. Receipt";
        Assert: Codeunit Assert;
        BETFNOverReceiptHelper: Codeunit "BET FN Over Receipt Helper";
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
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        BETFNLibraryWhseReceipt.SetWhseQtyToReceive(Database::"Purchase Line", PurchaseHeader."No.", false, WarehouseReceiptHeader);

        // [WHEN] Post Whse. Receipt
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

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
    procedure FashionOverReceipt()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        // [FEATURE] [PURCHASE] [WAREHOUSE]
        // [SCENARIO] Create, process and post warehouse receipt from purchase order with over-receipt
        // [GIVEN] FN Test Setup
        Initialize();

        // [GIVEN] Purchase Order for location that requires whse. receipt
        BETFNOverReceiptHelper.ClearBuffer();
        BETFNOverReceiptHelper.SetOverReceiptEnabled(false);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        BETFNLibraryWhseReceipt.SetWhseQtyToReceive(Database::"Purchase Line", PurchaseHeader."No.", true, WarehouseReceiptHeader);

        // [WHEN] Post Whse. Receipt
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

        // [THEN] Check that Overreceipt quantity exists in Purchase Order 
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
#pragma warning disable AL0432
        PurchaseLine.SetRange("BET FN Quantity Overshipped", 0);
#pragma warning restore AL0432
        Assert.RecordIsEmpty(PurchaseLine);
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
        BETFNOverReceiptHelper.ClearBuffer();
        BETFNOverReceiptHelper.SetOverReceiptEnabled(true);
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, true, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, '');
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.CalcSums("Quantity");
        QuantityBeforeOverReceipt := PurchaseLine.Quantity;
        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);
        BETFNLibraryWhseReceipt.SetWhseQtyToReceive(Database::"Purchase Line", PurchaseHeader."No.", true, WarehouseReceiptHeader);

        // [WHEN] Post Whse. Receipt
        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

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
        BETFNLibraryAdvice: Codeunit "BET FN Library - Advice";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
        QuantityBeforeOverReceipt: Decimal;
        QuantityAfterOverReceipt: Decimal;
        OverreceiptTxt: Label 'Overreceipt quantity not updated in Purchase Order';
    begin
        // [FEATURE] [Purchase] [ADVICE]
        // [SCENARIO] Create purchase order for advice location, create warehouse receipt, post created advice.
        // [GIVEN] FN Test Setup.
        Initialize();
        BETFNOverReceiptHelper.ClearBuffer();
        BETFNOverReceiptHelper.SetOverReceiptEnabled(false);
        BETFNLibraryAdvice.SetupAdviceProcess();

        // [GIVEN] The code creates a vendor, purchase order, and warehouse employees, releases the purchase order, creates a warehouse receipt from the purchase order, 
        // processes the receipt lines, receives the warehouse document, creates and modifies warehouse receipt headers, sets and finds warehouse requests, and 
        // calculates the purchase line quantity.

        BETFNLibraryAdvice.CreateVendorWithAdviceLocation(Vendor);
        Location.Get(Vendor."Location Code");

        BETFNLibraryPurchase.CreatePurchaseOrder_FN(PurchaseHeader, Location.Code, Vendor."No.");
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location."BET FN Advice Def Target Loc", false);
        LibraryPurchase.ReleasePurchaseDocument(PurchaseHeader);


        LibraryWarehouse.CreateWhseReceiptFromPO(PurchaseHeader);

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("Source No.", PurchaseHeader."No.");
        WarehouseReceiptLine.FindSet();

        WarehouseReceiptHeader.Get(WarehouseReceiptLine."No.");
        WarehouseReceiptHeader."BET FN Create Advice" := true;
        WarehouseReceiptHeader."BET FN Expected Receipt Date" := WorkDate();
        WarehouseReceiptHeader.Modify();
        repeat
            WarehouseReceiptLine.Validate("Qty. to Receive", WarehouseReceiptLine.Quantity);
            WarehouseReceiptLine.Modify();
        until WarehouseReceiptLine.Next() = 0;

        BETFNLibraryPurchase.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);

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
        BETFNLibraryWhseReceipt.SetWhseQtyToReceive(Database::"BET FN Advice Line", BETFNAdviceHeader."No.", true, WarehouseReceiptHeader);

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
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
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
}
