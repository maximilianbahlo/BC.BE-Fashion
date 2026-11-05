namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.LazySetup;
using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Tracking;
using Microsoft.Purchases.Document;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Structure;
using System.Security.User;
using System.TestLibraries.Utilities;

/// <summary>
/// This codeunit provides the common Fashion test environment baseline required
/// by MDE integration tests.
///
/// Per the TempFixture role documented in
/// docs/Test-Library-Types-and-Test-Levels.md ("prepares baseline test context
/// and reusable preconditions"), this setup belongs here rather than in
/// MDEScenario - a *Scenario codeunit orchestrates business flows, it is not
/// meant to hold shared baseline/precondition setup.
///
/// Used by both "MDE ITest" and "FreeTakeProcessDefITest" so this common setup
/// is implemented once instead of duplicated per test codeunit.
///
/// [FEATURE] [mde]
/// </summary>
codeunit 92141 MDEFixture
{
    Access = Public;

    var
        TestEnvironmentInitialized: Boolean;

    /// <summary>
    /// Performs the common Fashion test environment setup shared by MDE
    /// integration tests: standard lazy setup data, default Fashion checks, the
    /// Allocations no. series required for picking proposal creation, the MDE
    /// Default Shipping Unit, and the sales price checks needed for posted pos.
    /// adjustments. Idempotent per test run - safe to call from every [Test]
    /// procedure/Initialize() across MDE test codeunits instead of each one
    /// duplicating this setup.
    /// </summary>
    procedure InitializeMDETestEnvironment()
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNShippingUnit: Record "BET FN Shipping Unit";
        BETFNLazySetup: Codeunit "LazySetupFixture";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryERM: Codeunit "Library - ERM";
    begin
        if TestEnvironmentInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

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
        InventoryScenarioLib.CreateShippingUnit(BETFNShippingUnit);
        BETFNBEWarehouseSetup.Get();
        BETFNBEWarehouseSetup."MDE Default Shipping Unit" := BETFNShippingUnit.Code;
        BETFNBEWarehouseSetup.Modify();

        // No sales price check for posted pos. adjustments
        BETFNHelpersSetup.EnableNonGrossSalesPricenecess();
        BETFNHelpersSetup.DisableUnitPriceCheckInSalesDocument();

        TestEnvironmentInitialized := true;
        Commit();
    end;

    #region Identification Test Data

    procedure CreateScanItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant"; SerialTracking: Boolean; LotTracking: Boolean; StandardItem: Boolean)
    var
        FashionSetup: Record "BET FN Fashion Setup";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        ItemTrackingCode: Record "Item Tracking Code";
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        SizeRunsAssigned: Record "BET FN Size Runs Assigned";
        SizeRunsTotal: Record "BET FN Size Runs Total";
        SizesTotal: Record "BET FN Sizes Total";
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryERM: Codeunit "Library - ERM";
        LibraryItemTracking: Codeunit "Library - Item Tracking";
    begin
        InitializeMDETestEnvironment();
        WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
        WarehouseSetup.Get();
        WarehouseSetup."Main ScanPage enable Ident No." := true;
        WarehouseSetup."Main ScanPage enable Ref. No." := true;
        WarehouseSetup.Modify();
        if StandardItem then begin
            CreateStandardScanItemFN(Item, ItemVariant);
            exit;
        end;
        if not SerialTracking and not LotTracking then begin
            InventoryScenarioLib.CreateItemWithSingleVariant(Item, ItemVariant);
            exit;
        end;
        LibraryItemTracking.CreateItemTrackingCode(ItemTrackingCode, SerialTracking, LotTracking);
        ItemTrackingCode.Validate("SN Warehouse Tracking", SerialTracking);
        ItemTrackingCode.Validate("Lot Warehouse Tracking", LotTracking);
        ItemTrackingCode.Modify(true);
        FashionSetup.ReadIsolation(IsolationLevel::UpdLock);
        FashionSetup.Get();
        FashionSetup."Single Ident Allowed" := true;
        if FashionSetup."Single Ident Nos." = '' then
            FashionSetup."Single Ident Nos." := LibraryERM.CreateNoSeriesCode();
        if FashionSetup."Group Ident Nos." = '' then
            FashionSetup."Group Ident Nos." := LibraryERM.CreateNoSeriesCode();
        if SerialTracking then
            FashionSetup."Tracking Code Single Ident" := ItemTrackingCode.Code
        else
            FashionSetup."Tracking Code Group Ident" := ItemTrackingCode.Code;
        FashionSetup.Modify(true);
        if SerialTracking then
            InventoryScenarioLib.CreateItemFN(Item, ItemVariant, Item."BET FN Ident Nos Type Enum"::"Single Ident")
        else
            InventoryScenarioLib.CreateItemFN(Item, ItemVariant, Item."BET FN Ident Nos Type Enum"::"Group Ident");
        if SerialTracking and LotTracking then begin
            Item.Validate("Lot Nos.", FashionSetup."Group Ident Nos.");
            Item.Modify(true);
        end;
        InventoryScenarioLib.CreateFullSizeRun(SizesTotal, SizeRunsTotal);
        SizeRunsAssigned.Init();
        SizeRunsAssigned."Size Run" := SizeRunsTotal.Code;
        SizeRunsAssigned."Item No." := Item."No.";
        SizeRunsAssigned.Insert(true);
        InventoryScenarioLib.CreateColour(Colour);
        InventoryScenarioLib.CreateAssignedColour(ColoursAssigned, Item, Colour);
        InventoryScenarioLib.CreateItemVariantFN(ItemVariant, Item."No.", Colour.Code, SizeRunsTotal.Code, SizesTotal.Code);
    end;

    procedure CreateStandardScanItemFN(var Item: Record Item; var ItemVariant: Record "Item Variant")
    var
        Assert: Codeunit Assert;
        InventoryScenarioLib: Codeunit InventoryScenario;
    begin
        InitializeMDETestEnvironment();
        InventoryScenarioLib.CreateItemFN(Item, ItemVariant, Item."BET FN Ident Nos Type Enum"::Default);
        Item.Validate("Item Tracking Code", '');
        Item.Modify(true);
        Assert.AreEqual(Item."BET FN Ident Nos Type Enum"::Default, Item."BET FN Ident Nos Type Enum", 'The Standard item fixture must retain its default identification type.');
        Assert.AreEqual('', Item."Item Tracking Code", 'The Standard item fixture must not have item tracking.');
        Assert.IsTrue(Item."Last Direct Cost" > 0, 'The Standard item fixture must provide a positive purchase cost before document release.');
        Assert.AreNotEqual('', Item."BET FN Division", 'The Standard item fixture must provide its mandatory division before stock posting.');
        ItemVariant.SetRange("Item No.", Item."No.");
        Assert.IsTrue(ItemVariant.IsEmpty(), 'The Standard item fixture must not contain an Item Variant record.');
        Clear(ItemVariant);
    end;

    procedure CreateReceiptFixtureFN(var Item: Record Item; var ItemVariant: Record "Item Variant"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var TempFixture: Record "BET FN MDE Process" temporary; SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; PostReceipt: Boolean; StandardItem: Boolean; var ScanValue: Code[50])
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        ReservationEntry: Record "Reservation Entry";
        IdentCard: Record "BET FN Identification Card";
        Assert: Codeunit Assert;
        MDEScenarioLib: Codeunit MDEScenario;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        PurchaseScenarioLib: Codeunit PurchaseScenario;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryItemTracking: Codeunit "Library - Item Tracking";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        IdentificationNo: Code[20];
    begin
        Clear(ScanValue);
        CreateScanItemFN(Item, ItemVariant, SerialTracking, LotTracking, StandardItem);
        Location := MDEScenarioLib.GetBinMandatoryLocationForMDE();
        WarehouseHelperLib.InitMDEWhseJournal(Location.Code);
        WarehouseHelperLib.InitScanCheckMgtForWhseReceipt();
        if not WarehouseEmployee.Get(UserId(), Location.Code) then
            LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        LibraryInventory.UpdateInventoryPostingSetup(Location, Item."Inventory Posting Group");
        TempFixture."Location Code" := Location.Code;
        TempFixture."Item No." := Item."No.";
        TempFixture."Variant Code" := ItemVariant.Code;
        TempFixture.Colour := ItemVariant."BET FN Colour";
        TempFixture."Size Run" := ItemVariant."BET FN Size Run";
        TempFixture.Size := ItemVariant."BET FN Size";
        TempFixture.Quantity := 3;
        if SerialTracking then begin
            TempFixture.Quantity := 1;
            TempFixture."Serial No." := CopyStr('SN' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, 20);
            ScanValue := TempFixture."Serial No.";
            IdentificationNo := CopyStr(TempFixture."Serial No.", 1, MaxStrLen(IdentificationNo));
        end;
        if LotTracking then begin
            TempFixture."Lot No." := CopyStr('LOT' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, 20);
            if not SerialTracking then begin
                ScanValue := TempFixture."Lot No.";
                IdentificationNo := CopyStr(TempFixture."Lot No.", 1, MaxStrLen(IdentificationNo));
            end;
        end;
        if ScanReference then
            ScanValue := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant)
        else
            if not SerialTracking and not LotTracking then
                ScanValue := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        PurchaseScenarioLib.CreateSingleLinePurchaseOrder(PurchaseHeader, Location.Code, Item."Vendor No.");
        PurchaseLine.ReadIsolation(IsolationLevel::UpdLock);
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.FindFirst();
        PurchaseLine.Validate("No.", Item."No.");
        PurchaseLine.Validate("Variant Code", ItemVariant.Code);
        PurchaseLine.Validate(Quantity, TempFixture.Quantity);
        PurchaseLine.Modify(true);
        if SerialTracking or LotTracking then begin
            LibraryItemTracking.CreatePurchOrderItemTracking(ReservationEntry, PurchaseLine, CopyStr(TempFixture."Serial No.", 1, 20), CopyStr(TempFixture."Lot No.", 1, 20), TempFixture.Quantity);
            Assert.IsTrue(IdentCard.Get(IdentificationNo), 'Regular purchase tracking must create the mandatory card.');
            Assert.AreEqual(Item."No.", IdentCard."Item No.", 'The purchase card must identify the fixture item.');
            Assert.AreEqual(ItemVariant.Code, IdentCard."Variant Code", 'The purchase card must identify the fixture variant.');
            Assert.AreEqual(TempFixture."Lot No.", IdentCard."Main Ident No.", 'The purchase card must retain its associated lot.');
        end;
        PurchaseScenarioLib.CreateWarehouseReceiptFromPurchOrder(WarehouseReceiptHeader, PurchaseHeader);
        if PostReceipt then begin
            PurchaseScenarioLib.SetQtyToReceive(WarehouseReceiptHeader);
            PurchaseScenarioLib.ReceiveWarehouseDocument_FN(PurchaseHeader."No.", 0, false);
        end else begin
            PurchaseLine.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.");
            PurchaseLine.Validate("Qty. to Receive", 0);
            PurchaseLine.Modify(true);
            WarehouseReceiptLine.ReadIsolation(IsolationLevel::UpdLock);
            WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
            WarehouseReceiptLine.FindFirst();
            WarehouseReceiptLine.Validate("Qty. to Receive", 0);
            WarehouseReceiptLine.Modify(true);
            ReservationEntry.ReadIsolation(IsolationLevel::UpdLock);
            ReservationEntry.SetRange("Source Type", Database::"Purchase Line");
            ReservationEntry.SetRange("Source Subtype", PurchaseLine."Document Type".AsInteger());
            ReservationEntry.SetRange("Source ID", PurchaseLine."Document No.");
            ReservationEntry.SetRange("Source Ref. No.", PurchaseLine."Line No.");
            ReservationEntry.DeleteAll(true);
            Assert.IsTrue(ReservationEntry.IsEmpty(), 'An incoming-scan fixture must not prepopulate the target purchase tracking.');
            if SerialTracking or LotTracking then
                Assert.IsTrue(IdentCard.Get(IdentificationNo), 'The existing mandatory card must remain available independently of target purchase tracking.');
        end;
    end;

    procedure CreateTrackedStockFN(var Item: Record Item; var ItemVariant: Record "Item Variant"; var Location: Record Location; SerialTracking: Boolean; LotTracking: Boolean; var SerialNo: Code[20]; var LotNo: Code[20]; StandardItem: Boolean)
    var
        ItemTrackingCode: Record "Item Tracking Code";
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ReservationEntry: Record "Reservation Entry";
        IdentCard: Record "BET FN Identification Card";
        Assert: Codeunit Assert;
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryItemTracking: Codeunit "Library - Item Tracking";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        StockQuantity: Decimal;
    begin
        CreateScanItemFN(Item, ItemVariant, SerialTracking, LotTracking, StandardItem);
        if StandardItem then
            if SerialTracking or LotTracking then begin
                LibraryItemTracking.CreateItemTrackingCode(ItemTrackingCode, SerialTracking, LotTracking);
                ItemTrackingCode.Validate("SN Warehouse Tracking", SerialTracking);
                ItemTrackingCode.Validate("Lot Warehouse Tracking", LotTracking);
                ItemTrackingCode.Modify(true);
                Item.Validate("Item Tracking Code", ItemTrackingCode.Code);
                Item.Modify(true);
            end;
        LibraryWarehouse.CreateLocation(Location);
        LibraryInventory.UpdateInventoryPostingSetup(Location, Item."Inventory Posting Group");
        Clear(SerialNo);
        Clear(LotNo);
        StockQuantity := 3;
        if SerialTracking then begin
            SerialNo := CopyStr('SN' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SerialNo));
            StockQuantity := 1;
        end;
        if LotTracking then
            LotNo := CopyStr('LOT' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(LotNo));
        LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
        LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);
        LibraryInventory.CreateItemJournalLine(ItemJournalLine, ItemJournalTemplate.Name, ItemJournalBatch.Name, ItemJournalLine."Entry Type"::"Positive Adjmt.", Item."No.", StockQuantity);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate("Location Code", Location.Code);
        ItemJournalLine.Modify(true);
        if (SerialNo <> '') or (LotNo <> '') then
            LibraryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, SerialNo, LotNo, StockQuantity);
        LibraryInventory.PostItemJnlLineWithCheck(ItemJournalLine);
        if not SerialTracking and not LotTracking then
            exit;
        if SerialTracking then
            Assert.IsTrue(IdentCard.Get(SerialNo), 'Regular serial tracking must create the mandatory identification card.')
        else
            Assert.IsTrue(IdentCard.Get(LotNo), 'Regular lot tracking must create the mandatory identification card.');
        Assert.AreEqual(Item."No.", IdentCard."Item No.", 'The automatically created card must identify the fixture item.');
        Assert.AreEqual(ItemVariant.Code, IdentCard."Variant Code", 'The automatically created card must identify the fixture variant.');
        Assert.AreEqual(Item."BET FN Ident Nos Type Enum", IdentCard."Ident Numbers Type Enum", 'The regular card creation must retain the actual article-wide identification type, including Default for standard items.');
        Assert.AreEqual(LotNo, IdentCard."Main Ident No.", 'The automatically created card must retain the associated lot.');
    end;

    procedure PostCorrectionStockFN(Item: Record Item; ItemVariant: Record "Item Variant"; Location: Record Location; SerialNo: Code[20]; LotNo: Code[20]; StockQuantity: Decimal)
    var
        ItemJournalTemplate: Record "Item Journal Template";
        ItemJournalBatch: Record "Item Journal Batch";
        ItemJournalLine: Record "Item Journal Line";
        ReservationEntry: Record "Reservation Entry";
        LibraryInventory: Codeunit "Library - Inventory";
        LibraryItemTracking: Codeunit "Library - Item Tracking";
    begin
        LibraryInventory.UpdateInventoryPostingSetup(Location, Item."Inventory Posting Group");
        LibraryInventory.CreateItemJournalTemplate(ItemJournalTemplate);
        LibraryInventory.CreateItemJournalBatch(ItemJournalBatch, ItemJournalTemplate.Name);
        if StockQuantity < 0 then
            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Negative Adjmt."
        else
            ItemJournalLine."Entry Type" := ItemJournalLine."Entry Type"::"Positive Adjmt.";
        StockQuantity := Abs(StockQuantity);
        LibraryInventory.CreateItemJournalLine(ItemJournalLine, ItemJournalTemplate.Name, ItemJournalBatch.Name, ItemJournalLine."Entry Type", Item."No.", StockQuantity);
        ItemJournalLine.Validate("Variant Code", ItemVariant.Code);
        ItemJournalLine.Validate("Location Code", Location.Code);
        ItemJournalLine.Modify(true);
        LibraryItemTracking.CreateItemJournalLineItemTracking(ReservationEntry, ItemJournalLine, SerialNo, LotNo, StockQuantity);
        LibraryInventory.PostItemJnlLineWithCheck(ItemJournalLine);
    end;

    procedure CreateDirectedCorrectionLocationFN(var Location: Record Location; var Bin: Record Bin)
    var
        AdjustmentBin: Record Bin;
        Zone: Record Zone;
        AdjustmentZone: Record Zone;
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        SourceCode: Record "Source Code";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        LibraryERM: Codeunit "Library - ERM";
        TemplateNameTok: Label 'MDECORR', Locked = true;
        BatchNameTok: Label 'MDECORR', Locked = true;
    begin
        LibraryWarehouse.CreateLocationWMS(Location, true, true, false, false, false);
        Location.Validate("Directed Put-away and Pick", true);
        Location.Modify(true);
        LibraryWarehouse.CreateZone(Zone, 'STOCK', Location.Code, LibraryWarehouse.SelectBinType(false, false, true, true), '', '', 1, false);
        LibraryWarehouse.CreateBin(Bin, Location.Code, 'STOCK', Zone.Code, Zone."Bin Type Code");
        LibraryWarehouse.CreateZone(AdjustmentZone, 'ADJUST', Location.Code, LibraryWarehouse.SelectBinType(false, false, false, false), '', '', 1, false);
        LibraryWarehouse.CreateBin(AdjustmentBin, Location.Code, 'ADJUST', AdjustmentZone.Code, AdjustmentZone."Bin Type Code");
        Location.Validate("Adjustment Bin Code", AdjustmentBin.Code);
        Location.Modify(true);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        if not WarehouseJournalTemplate.Get(TemplateNameTok) then begin
            LibraryERM.CreateSourceCode(SourceCode);
            WarehouseJournalTemplate.Init();
            WarehouseJournalTemplate.Validate(Name, TemplateNameTok);
            WarehouseJournalTemplate.Validate(Type, WarehouseJournalTemplate.Type::Item);
            WarehouseJournalTemplate.Validate("No. Series", LibraryERM.CreateNoSeriesCode());
            WarehouseJournalTemplate.Insert(true);
            WarehouseJournalTemplate.Validate("Source Code", SourceCode.Code);
            WarehouseJournalTemplate.Modify(true);
        end;
        WarehouseJournalBatch.Init();
        WarehouseJournalBatch.Validate("Journal Template Name", TemplateNameTok);
        WarehouseJournalBatch.Validate(Name, BatchNameTok);
        WarehouseJournalBatch.Validate("Location Code", Location.Code);
        WarehouseJournalBatch.Insert(true);
        WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
        WarehouseSetup.Get();
        WarehouseSetup.Validate("Whse. Cor. J. Template", TemplateNameTok);
        WarehouseSetup.Validate("Whse. Cor. J. Batch Name", BatchNameTok);
        WarehouseSetup.Modify(true);
    end;

    procedure AddCorrectionWarehouseStockFN(Item: Record Item; ItemVariant: Record "Item Variant"; Location: Record Location; Bin: Record Bin; SerialNo: Code[20]; LotNo: Code[20]; StockQuantity: Decimal)
    var
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
    begin
        WarehouseSetup.Get();
        WarehouseJournalTemplate.Get(WarehouseSetup."Whse. Cor. J. Template");
        WarehouseJournalBatch.Get(WarehouseSetup."Whse. Cor. J. Template", WarehouseSetup."Whse. Cor. J. Batch Name", Location.Code);
        WarehouseJournalLine.Init();
        WarehouseJournalLine."Journal Template Name" := WarehouseSetup."Whse. Cor. J. Template";
        WarehouseJournalLine."Journal Batch Name" := WarehouseSetup."Whse. Cor. J. Batch Name";
        WarehouseJournalLine."Line No." := 1;
        WarehouseJournalLine."Location Code" := Location.Code;
        WarehouseJournalLine."Source Code" := WarehouseJournalTemplate."Source Code";
        WarehouseJournalLine."Registering No. Series" := WarehouseJournalBatch."Registering No. Series";
        WarehouseJournalLine."Entry Type" := WarehouseJournalLine."Entry Type"::"Positive Adjmt.";
        WarehouseJournalLine."Registering Date" := WorkDate();
        WarehouseJournalLine."Whse. Document Type" := WarehouseJournalLine."Whse. Document Type"::"Whse. Journal";
        WarehouseJournalLine.SetUpAdjustmentBin();
        WarehouseJournalLine.Validate("Item No.", Item."No.");
        WarehouseJournalLine.Validate("Variant Code", ItemVariant.Code);
        WarehouseJournalLine.Validate("Unit of Measure Code", Item."Base Unit of Measure");
        WarehouseJournalLine.Validate(Quantity, StockQuantity);
        WarehouseJournalLine.Validate("To Bin Code", Bin.Code);
        if SerialNo <> '' then
            WarehouseJournalLine.Validate("Serial No.", SerialNo);
        WarehouseJournalLine.Validate("Lot No.", LotNo);
        WhseJnlRegisterLine.Run(WarehouseJournalLine);
    end;

    procedure SetupCorrectionPostingFN(var ReasonCode: Record "Reason Code")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        GenBusinessPostingGroup: Record "Gen. Business Posting Group";
        UserSetup: Record "User Setup";
        LibraryERM: Codeunit "Library - ERM";
        LibraryERMCountryData: Codeunit "Library - ERM Country Data";
    begin
        LibraryERM.CreateReasonCode(ReasonCode);
        LibraryERMCountryData.UpdateGeneralPostingSetup();
        LibraryERM.FindGenBusinessPostingGroup(GenBusinessPostingGroup);
        FashionSetup.ReadIsolation(IsolationLevel::UpdLock);
        FashionSetup.Get();
        FashionSetup.Validate("Logistic Corr. Reason Code", ReasonCode.Code);
        FashionSetup.Validate("Logistic Corr. PostingGroup", GenBusinessPostingGroup.Code);
        if FashionSetup."Logistic Corr. Nos." = '' then
            FashionSetup.Validate("Logistic Corr. Nos.", LibraryERM.CreateNoSeriesCode());
        if FashionSetup."Posted Logistic Corr. Nos." = '' then
            FashionSetup.Validate("Posted Logistic Corr. Nos.", LibraryERM.CreateNoSeriesCode());
        FashionSetup.Modify(true);
        UserSetup.ReadIsolation(IsolationLevel::UpdLock);
        if not UserSetup.Get(UserId()) then begin
            UserSetup.Init();
            UserSetup."User ID" := CopyStr(UserId(), 1, MaxStrLen(UserSetup."User ID"));
            UserSetup.Insert(true);
        end;
        UserSetup.Validate("BET FN Allowance Post Log Cor", true);
        UserSetup.Modify(true);
    end;

    procedure CreatePhysInventoryRecordingFN(Item: Record Item; ItemVariant: Record "Item Variant"; Location: Record Location; var OrderHeader: Record "Phys. Invt. Order Header"; var OrderLine: Record "Phys. Invt. Order Line"; var RecordingHeader: Record "Phys. Invt. Record Header")
    var
        WarehouseEmployee: Record "Warehouse Employee";
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
    begin
        if not WarehouseEmployee.Get(UserId(), Location.Code) then
            LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        InventoryScenarioLib.CreatePhysInvtOrderHeader(OrderHeader, Location.Code);
        InventoryScenarioLib.CreatePhysInvtOrderLine(OrderLine, OrderHeader."No.", Item."No.", ItemVariant.Code, '');
        InventoryScenarioLib.CreatePhysInvtRecordHeader(RecordingHeader, OrderHeader."No.", Location.Code);
    end;

    #endregion Identification Test Data
}
