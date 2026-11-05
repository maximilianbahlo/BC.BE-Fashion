namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.Inventory;
using BeTerna.Fashion.Test.Purchase;
using BeTerna.Fashion.Test.Sales;
using Microsoft.Foundation.AuditCodes;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Transfer;
using Microsoft.Inventory.Tracking;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Counting.Document;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Sales.Document;
using Microsoft.Purchases.Vendor;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Request;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Setup;

codeunit 92152 MDEIdentTrackingScenario
{
    Access = Public;
    TableNo = "BET FN Scan Check Header";

    trigger OnRun()
    var
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        CorrectionMgt: Codeunit "BET FN MDE Warehouse Cor Mgt";
        ErrorText: Text;
    begin
        case CompletionMode of
            CompletionMode::Receipt:
                ScanCheckMgt.PostScanCheck(Rec, false);
            CompletionMode::Correction:
                if not CorrectionMgt.CreateAndPostWhseCorrection(TempCorrectionProcess, TempCorrectionScanLines, ErrorText, CorrectionDirection = CorrectionDirection::Negative) then
                    Error(CorrectionFailedErr, ErrorText);
        end;
    end;

    var
        TempCorrectionProcess: Record "BET FN MDE Process" temporary;
        TempCorrectionScanLines: Record "BET FN MDE Process" temporary;
        Assert: Codeunit Assert;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        InventoryScenarioLib: Codeunit InventoryScenario;
        LibraryWarehouse: Codeunit "Library - Warehouse";
        MDEFixtureLib: Codeunit MDEFixture;
        CompletionMode: Option Receipt,Correction;
        CorrectionDirection: Option Negative,Positive;
        PickingScenario: Text;
        InformationExpectedItem: Code[20];
        InformationExpectedBin: Code[20];
        InformationExpectedLocation: Code[10];
        InformationOtherLocation: Code[10];
        InformationExpectedBinQuantity: Decimal;
        InformationBinScope: Option SelectedLocation,AllLocations;
        InformationBinCalls: Integer;
        CorrectionFailedErr: Label 'MDE correction completion failed: %1', Comment = '%1 = process error';
        CorrectionCompletionErr: Label 'MDE correction for item %1 must complete, including posting: %2', Comment = '%1 = item no., %2 = process error';
        ReferenceRecordingErr: Label 'The reference must create an inventory recording for item %1: %2', Comment = '%1 = item, %2 = process error';
        InventoryRecordingErr: Label 'Inventory recording must accept tracking scan %1 for item %2: %3', Comment = '%1 = tracking, %2 = item, %3 = process error';
        GTINScanErr: Label 'The existing GTIN scan must remain supported: %1', Comment = '%1 = process error';
        InformationRegressionErr: Label 'Information regression %1: %2', Comment = '%1 = scenario, %2 = process error';
        NumericSerialErr: Label 'The information fixture could not allocate an unused numeric serial identity.';

    procedure SetCorrectionInput(var Process: Record "BET FN MDE Process" temporary; var ScanLines: Record "BET FN MDE Process" temporary)
    begin
        CompletionMode := CompletionMode::Correction;
        CorrectionDirection := CorrectionDirection::Negative;
        TempCorrectionProcess.Copy(Process, true);
        Assert.IsTrue(TempCorrectionProcess.Get(Process."Entry No."), 'Correction completion must share the prepared temporary process record.');
        TempCorrectionScanLines.Copy(ScanLines, true);
    end;

    procedure SetCorrectionDirection(NegativeAdjustment: Boolean)
    begin
        if NegativeAdjustment then
            CorrectionDirection := CorrectionDirection::Negative
        else
            CorrectionDirection := CorrectionDirection::Positive;
    end;

    #region Integration Scenarios

    procedure VerifyInventoryReference(WithVariant: Boolean; ScanReference: Boolean; BinInventory: Boolean)
    var
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        TempScanLine: Record "BET FN MDE Process" temporary;
        MDEPhysInventoryMgt: Codeunit "BET FN MDE Phys Inventory Mgt";
        PhysInvtRecFinish: Codeunit "Phys. Invt. Rec.-Finish";
        ScanValue: Code[50];
        ErrorText: Text;
    begin
        MDEFixtureLib.InitializeMDETestEnvironment();
        if WithVariant then
            InventoryScenarioLib.CreateItemWithSingleVariant(Item, ItemVariant)
        else
            MDEFixtureLib.CreateStandardScanItemFN(Item, ItemVariant);
        if BinInventory then
            MDEFixtureLib.CreateDirectedCorrectionLocationFN(Location, Bin)
        else
            LibraryWarehouse.CreateLocation(Location);
        WarehouseSetup.Get();
        WarehouseSetup."Main ScanPage enable Ident No." := false;
        WarehouseSetup."Main ScanPage enable Ref. No." := false;
        WarehouseSetup.Modify();

        if ScanReference then
            ScanValue := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant)
        else
            ScanValue := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);

        if not BinInventory then
            MDEFixtureLib.CreatePhysInventoryRecordingFN(Item, ItemVariant, Location, PhysInvtOrderHeader, PhysInvtOrderLine, PhysInvtRecordHeader);
        MDEPhysInventoryMgt.InitMDEPhysInvt(TempMDEProcess, BinInventory);
        TempMDEProcess.Insert();
        Assert.IsTrue(MDEPhysInventoryMgt.LocationCodeIsValid(TempMDEProcess, Location.Code, ErrorText), ErrorText);
        if BinInventory then
            Assert.IsTrue(MDEPhysInventoryMgt.BinCodeIsValid(TempMDEProcess, Bin.Code, ErrorText), ErrorText)
        else begin
            Assert.IsTrue(MDEPhysInventoryMgt.PhysInvOrderCodeIsValid(TempMDEProcess, PhysInvtOrderHeader."No.", ErrorText), ErrorText);
            Assert.IsTrue(MDEPhysInventoryMgt.PhysInvRecordingCodeIsValidWrapper(TempMDEProcess, PhysInvtRecordHeader."Recording No.", ErrorText), ErrorText);
        end;
        Assert.IsTrue(
            MDEPhysInventoryMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, ScanValue, ErrorText, false),
            StrSubstNo(ReferenceRecordingErr, Item."No.", ErrorText));
        if BinInventory then begin
            Assert.AreEqual(1, TempScanLine.Count(), 'The real bin scan must create one line.');
            TempScanLine.FindFirst();
            Assert.AreEqual(Item."No.", TempScanLine."Item No.", 'The bin reference must resolve the actual item.');
            Assert.AreEqual(ItemVariant.Code, TempScanLine."Variant Code", 'The bin reference must respect the actual item type.');
            Assert.AreEqual(ItemVariant."BET FN Colour", TempScanLine.Colour, 'The bin reference must retain its colour.');
            Assert.AreEqual(ItemVariant."BET FN Size Run", TempScanLine."Size Run", 'The bin reference must retain its size run.');
            Assert.AreEqual(ItemVariant."BET FN Size", TempScanLine.Size, 'The bin reference must retain its size.');
            Assert.AreEqual('', TempScanLine."Serial No.", 'The bin reference must not invent serial tracking.');
            Assert.AreEqual('', TempScanLine."Lot No.", 'The bin reference must not invent lot tracking.');
            Assert.AreEqual(1, TempScanLine.Quantity, 'The bin reference must count exactly once.');
            if ScanReference then
                Assert.AreEqual('', TempScanLine.GTIN, 'The bin reference must not become a GTIN.')
            else
                Assert.AreEqual(ScanValue, TempScanLine.GTIN, 'The genuine bin GTIN must be retained.');
            exit;
        end;
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtOrderHeader."No.");
        PhysInvtRecordLine.SetRange("Recording No.", PhysInvtRecordHeader."Recording No.");
        Assert.AreEqual(1, PhysInvtRecordLine.Count(), 'The reference must create one actual inventory recording line.');
        PhysInvtRecFinish.Run(PhysInvtRecordHeader);
        PhysInvtRecordLine.FindFirst();
        Assert.AreEqual(PhysInvtOrderLine."Line No.", PhysInvtRecordLine."Order Line No.", 'The reference must link the actual recording to its inventory order line.');
        Assert.AreEqual(Item."No.", PhysInvtRecordLine."Item No.", 'The reference must identify the correct recording item.');
        Assert.AreEqual(ItemVariant.Code, PhysInvtRecordLine."Variant Code", 'The reference must respect Standard versus variant resolution.');
        Assert.AreEqual('', PhysInvtRecordLine."Serial No.", 'The reference must not be copied to the recording as a serial number.');
        Assert.AreEqual('', PhysInvtRecordLine."Lot No.", 'The reference must not be copied to the recording as a lot number.');
        if ScanReference then begin
            Assert.AreNotEqual(ScanValue, PhysInvtRecordLine."BET FN GTIN Code", 'The barcode reference must not be copied to the recording as a GTIN.');
            Assert.AreNotEqual(CopyStr(ScanValue, 1, 20), PhysInvtRecordLine."BET FN GTIN Code", 'The barcode reference must not be truncated into the recording GTIN.');
        end
        else
            Assert.AreEqual(ScanValue, PhysInvtRecordLine."BET FN GTIN Code", 'The recording must retain the genuine GTIN.');
        Assert.AreEqual(1, PhysInvtRecordLine.Quantity, 'The reference must record the scanned quantity.');
    end;

    procedure VerifyInventoryProject()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemReference: Record "Item Reference";
        Location: Record Location;
        OrderHeader: Record "Phys. Invt. Order Header";
        OrderLine: Record "Phys. Invt. Order Line";
        RecordingHeader: Record "Phys. Invt. Record Header";
        RecordingLine: Record "Phys. Invt. Record Line";
        TempProcess: Record "BET FN MDE Process" temporary;
        TempLines: Record "BET FN MDE Process" temporary;
        TempResult: Record "BET FN MDE Process" temporary;
        InventoryMgt: Codeunit "BET FN MDE Phys Inventory Mgt";
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        FinishRecording: Codeunit "Phys. Invt. Rec.-Finish";
        ScanValue: Code[50];
        ErrorText: Text;
    begin
        MDEFixtureLib.InitializeMDETestEnvironment();
        MDEFixtureLib.CreateStandardScanItemFN(Item, ItemVariant);
        LibraryWarehouse.CreateLocation(Location);
        MDEFixtureLib.CreatePhysInventoryRecordingFN(Item, ItemVariant, Location, OrderHeader, OrderLine, RecordingHeader);
        ScanValue := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant);
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Reference No.", ScanValue);
        ItemReference.DeleteAll(true);
        InventoryMgt.InitMDEPhysInvt(TempProcess, false);
        TempProcess.Insert();
        Assert.IsTrue(InventoryMgt.LocationCodeIsValid(TempProcess, Location.Code, ErrorText), ErrorText);
        Assert.IsTrue(InventoryMgt.PhysInvOrderCodeIsValid(TempProcess, OrderHeader."No.", ErrorText), ErrorText);
        Assert.IsTrue(InventoryMgt.PhysInvRecordingCodeIsValidWrapper(TempProcess, RecordingHeader."Recording No.", ErrorText), ErrorText);
        TempResult."Item No." := Item."No.";
        BoundaryAssert.ArmInventoryProject(TempProcess, TempResult);
        BindSubscription(BoundaryAssert);
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, ScanValue, ErrorText, false), ErrorText);
        UnbindSubscription(BoundaryAssert);
        BoundaryAssert.AssertInventoryProjectCalled();
        FinishRecording.Run(RecordingHeader);
        RecordingLine.SetRange("Order No.", OrderHeader."No.");
        RecordingLine.SetRange("Recording No.", RecordingHeader."Recording No.");
        Assert.AreEqual(1, RecordingLine.Count(), 'The validated project result must create one real recording line.');
        RecordingLine.FindFirst();
        Assert.AreEqual(Item."No.", RecordingLine."Item No.", 'The project result must retain its actual item.');
        Assert.AreEqual(OrderLine."Line No.", RecordingLine."Order Line No.", 'The project result must finish against its real order line.');
        Assert.AreEqual('', RecordingLine."Variant Code", 'A project Standard item must not acquire a variant.');
        Assert.AreEqual('', RecordingLine."BET FN GTIN Code", 'A project reference must not become a GTIN.');
        Assert.AreEqual(1, RecordingLine.Quantity, 'The project result must count exactly once.');
        InventoryMgt.CreateNewPhysInvtRecording(TempProcess);
        Assert.AreEqual(OrderHeader."No.", TempProcess."Phys. Inventory Order No.", 'A new recording must retain its selected order.');
        Assert.AreNotEqual(RecordingHeader."Recording No.", TempProcess."Phys. Inventory Recording No.", 'The inventory process must select the newly created recording.');
        Assert.AreEqual('', TempProcess."Item No.", 'A new recording must not inherit the previous item.');
        Assert.AreEqual('', TempProcess."Serial No.", 'A new recording must not inherit serial tracking.');
        Assert.AreEqual('', TempProcess."Lot No.", 'A new recording must not inherit lot tracking.');
        Assert.AreEqual('', TempProcess.GTIN, 'A new recording must not inherit a GTIN.');
        Assert.IsTrue(RecordingLine.Get(RecordingLine."Order No.", RecordingLine."Recording No.", RecordingLine."Line No."), 'Creating another recording must retain the finished recording line.');
    end;

    procedure VerifyInventoryFollowScans()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        PlainItem: Record Item;
        PlainVariant: Record "Item Variant";
        LotItem: Record Item;
        LotVariant: Record "Item Variant";
        StockLocation: Record Location;
        Location: Record Location;
        Bin: Record Bin;
        TempProcess: Record "BET FN MDE Process" temporary;
        TempLines: Record "BET FN MDE Process" temporary;
        InventoryMgt: Codeunit "BET FN MDE Phys Inventory Mgt";
        SerialNo: Code[20];
        SecondSerialNo: Code[20];
        LotNo: Code[20];
        FirstLotNo: Code[20];
        SecondLotNo: Code[20];
        UnusedSerialNo: Code[20];
        Reference: Code[50];
        ErrorText: Text;
    begin
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, StockLocation, true, true, SerialNo, LotNo, false);
        SecondSerialNo := CopyStr('SN' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondSerialNo));
        MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, StockLocation, SecondSerialNo, LotNo, 1);
        MDEFixtureLib.CreateTrackedStockFN(LotItem, LotVariant, StockLocation, false, true, UnusedSerialNo, FirstLotNo, false);
        SecondLotNo := CopyStr('LOT' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondLotNo));
        MDEFixtureLib.PostCorrectionStockFN(LotItem, LotVariant, StockLocation, '', SecondLotNo, 2);
        MDEFixtureLib.CreateStandardScanItemFN(PlainItem, PlainVariant);
        Reference := MDEItemFactoryLib.CreateBarcodeReference(PlainItem, PlainVariant);
        MDEFixtureLib.CreateDirectedCorrectionLocationFN(Location, Bin);
        InventoryMgt.InitMDEPhysInvt(TempProcess, true);
        TempProcess.Insert();
        Assert.IsTrue(InventoryMgt.LocationCodeIsValid(TempProcess, Location.Code, ErrorText), ErrorText);
        Assert.IsTrue(InventoryMgt.BinCodeIsValid(TempProcess, Bin.Code, ErrorText), ErrorText);
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, SerialNo, ErrorText, false), ErrorText);
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, SecondSerialNo, ErrorText, false), ErrorText);
        TempLines.Reset();
        Assert.AreEqual(2, TempLines.Count(), 'Different serial identities of the same SKU must remain separate.');
        TempLines.SetRange("Serial No.", SerialNo);
        TempLines.FindFirst();
        Assert.AreEqual(1, TempLines.Quantity, 'The first serial must retain its independent quantity.');
        TempLines.SetRange("Serial No.", SecondSerialNo);
        TempLines.FindFirst();
        Assert.AreEqual(1, TempLines.Quantity, 'The second serial must retain its independent quantity.');
        Assert.AreEqual(LotNo, TempLines."Lot No.", 'The second serial must retain its associated lot.');
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, FirstLotNo, ErrorText, false), ErrorText);
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, SecondLotNo, ErrorText, false), ErrorText);
        Assert.AreEqual('', TempProcess."Serial No.", 'A following lot scan must clear the previous serial.');
        Assert.AreEqual(SecondLotNo, TempProcess."Lot No.", 'A following lot scan must select the new lot.');
        TempLines.Reset();
        TempLines.SetRange("Item No.", LotItem."No.");
        Assert.AreEqual(2, TempLines.Count(), 'Different lots of one SKU must remain separate count lines.');
        Assert.IsTrue(InventoryMgt.ScannedItemCodeIsValid(TempProcess, TempLines, Reference, ErrorText, false), ErrorText);
        Assert.AreEqual(PlainItem."No.", TempProcess."Item No.", 'The following Standard reference must replace the displayed item.');
        Assert.AreEqual('', TempProcess."Variant Code", 'The following Standard reference must clear the old variant.');
        Assert.AreEqual('', TempProcess.Colour, 'The following Standard reference must clear the old colour.');
        Assert.AreEqual('', TempProcess."Serial No.", 'The following reference must clear the old serial.');
        Assert.AreEqual('', TempProcess."Lot No.", 'The following reference must clear the old lot.');
        Assert.AreEqual('', TempProcess.GTIN, 'The following reference must not inherit the previous GTIN.');
        Assert.IsTrue(InventoryMgt.BinCodeIsValid(TempProcess, Bin.Code, ErrorText), ErrorText);
        Assert.AreEqual('', TempProcess."Item No.", 'Selecting a bin must reset the displayed item identity.');
        Assert.AreEqual('', TempProcess."Serial No.", 'Selecting a bin must reset serial tracking.');
        TempLines.Reset();
        Assert.AreEqual(5, TempLines.Count(), 'A display reset must not delete existing counted identities.');
    end;

    procedure VerifyInventoryTracking(SerialTracking: Boolean; LotTracking: Boolean; BinInventory: Boolean; Lifecycle: Boolean)
    var
        Bin: Record Bin;
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ItemLedgerEntry: Record "Item Ledger Entry";
        IdentCard: Record "BET FN Identification Card";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseEntry: Record "Warehouse Entry";
        SourceCode: Record "Source Code";
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        TempScanLine: Record "BET FN MDE Process" temporary;
        MDEPhysInventoryMgt: Codeunit "BET FN MDE Phys Inventory Mgt";
        PhysInvtRecFinish: Codeunit "Phys. Invt. Rec.-Finish";
        LibraryERM: Codeunit "Library - ERM";
        SerialNo: Code[20];
        LotNo: Code[20];
        ScanValue: Code[20];
        ErrorText: Text;
        ExpectedQuantity: Integer;
        ScanIndex: Integer;
    begin
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, Location, SerialTracking, LotTracking, SerialNo, LotNo, false);
        if SerialTracking then begin
            ScanValue := SerialNo;
            ExpectedQuantity := 1;
        end else begin
            ScanValue := LotNo;
            ExpectedQuantity := 3;
        end;

        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemLedgerEntry.SetRange("Location Code", Location.Code);
        ItemLedgerEntry.SetRange("Serial No.", SerialNo);
        ItemLedgerEntry.SetRange("Lot No.", LotNo);
        ItemLedgerEntry.SetRange(Open, true);
        Assert.IsTrue(ItemLedgerEntry.FindFirst(), 'The fixture must provide genuinely posted stock with the expected tracking.');
        Assert.AreEqual(ExpectedQuantity, ItemLedgerEntry."Remaining Quantity", 'The fixture stock quantity must match the scenario.');

        if BinInventory then begin
            MDEFixtureLib.CreateDirectedCorrectionLocationFN(Location, Bin);
            MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, ItemVariant, Location, Bin, SerialNo, LotNo, ExpectedQuantity);
        end else
            MDEFixtureLib.CreatePhysInventoryRecordingFN(Item, ItemVariant, Location, PhysInvtOrderHeader, PhysInvtOrderLine, PhysInvtRecordHeader);
        MDEPhysInventoryMgt.InitMDEPhysInvt(TempMDEProcess, BinInventory);
        TempMDEProcess.Insert();
        Assert.IsTrue(MDEPhysInventoryMgt.LocationCodeIsValid(TempMDEProcess, Location.Code, ErrorText), ErrorText);
        if BinInventory then
            Assert.IsTrue(MDEPhysInventoryMgt.BinCodeIsValid(TempMDEProcess, Bin.Code, ErrorText), ErrorText)
        else begin
            Assert.IsTrue(MDEPhysInventoryMgt.PhysInvOrderCodeIsValid(TempMDEProcess, PhysInvtOrderHeader."No.", ErrorText), ErrorText);
            Assert.IsTrue(MDEPhysInventoryMgt.PhysInvRecordingCodeIsValidWrapper(TempMDEProcess, PhysInvtRecordHeader."Recording No.", ErrorText), ErrorText);
        end;
        for ScanIndex := 1 to ExpectedQuantity do
            Assert.IsTrue(
                MDEPhysInventoryMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, ScanValue, ErrorText, false),
                StrSubstNo(InventoryRecordingErr, ScanValue, Item."No.", ErrorText));

        if Lifecycle then begin
            Assert.IsTrue(MDEPhysInventoryMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, ScanValue, ErrorText, true), ErrorText);
            Assert.AreEqual(ExpectedQuantity - 1, TempMDEProcess.Quantity, 'Storno must subtract one from the same inventory identity.');
            Assert.IsTrue(MDEPhysInventoryMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, ScanValue, ErrorText, false), ErrorText);
            Assert.AreEqual(ExpectedQuantity, TempMDEProcess.Quantity, 'A cancelled identity must be countable again.');
            MDEPhysInventoryMgt.SetInventoryQuantity(TempMDEProcess, TempScanLine, 0);
            Assert.AreEqual(0, TempMDEProcess.Quantity, 'A valid zero quantity must reach the inventory context.');
            MDEPhysInventoryMgt.SetInventoryQuantity(TempMDEProcess, TempScanLine, ExpectedQuantity);
        end;
        if BinInventory then begin
            Assert.AreEqual(1, TempScanLine.Count(), 'The real bin scan must retain one line for the same tracking identity.');
            TempScanLine.FindFirst();
            Assert.AreEqual(Item."No.", TempScanLine."Item No.", 'The bin scan must retain its item.');
            Assert.AreEqual(ItemVariant.Code, TempScanLine."Variant Code", 'The bin scan must retain its variant.');
            Assert.AreEqual(ItemVariant."BET FN Colour", TempScanLine.Colour, 'The bin scan must retain its colour.');
            Assert.AreEqual(ItemVariant."BET FN Size Run", TempScanLine."Size Run", 'The bin scan must retain its size run.');
            Assert.AreEqual(ItemVariant."BET FN Size", TempScanLine.Size, 'The bin scan must retain its size.');
            Assert.AreEqual(SerialNo, TempScanLine."Serial No.", 'The bin scan must retain its serial.');
            Assert.AreEqual(LotNo, TempScanLine."Lot No.", 'The bin scan must retain its associated lot.');
            Assert.AreEqual(ExpectedQuantity, TempScanLine.Quantity, 'The bin scan must retain its counted quantity.');
            if not WarehouseJournalTemplate.Get('MDEPI') then begin
                LibraryERM.CreateSourceCode(SourceCode);
                WarehouseJournalTemplate.Init();
                WarehouseJournalTemplate.Validate(Name, 'MDEPI');
                WarehouseJournalTemplate.Validate(Type, WarehouseJournalTemplate.Type::"Physical Inventory");
                WarehouseJournalTemplate.Insert(true);
                WarehouseJournalTemplate.Validate("Source Code", SourceCode.Code);
                WarehouseJournalTemplate.Modify(true);
            end;
            WarehouseJournalBatch.Init();
            WarehouseJournalBatch.Validate("Journal Template Name", WarehouseJournalTemplate.Name);
            WarehouseJournalBatch.Validate(Name, 'MDEPI');
            WarehouseJournalBatch.Validate("Location Code", Location.Code);
            WarehouseJournalBatch.Insert(true);
            WarehouseJournalBatch.Validate("Registering No. Series", LibraryERM.CreateNoSeriesCode());
            WarehouseJournalBatch.Modify(true);
            WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
            WarehouseSetup.Get();
            WarehouseSetup.Validate("Phys. Invt. W. T. Name", WarehouseJournalBatch."Journal Template Name");
            WarehouseSetup.Validate("Phys. Invt. W. B. Name", WarehouseJournalBatch.Name);
            WarehouseSetup.Modify(true);
            MDEPhysInventoryMgt.SetInventoryQuantity(TempMDEProcess, TempScanLine, ExpectedQuantity - 1);
            Assert.IsTrue(MDEPhysInventoryMgt.RegisterWhsePhysInvt(TempMDEProcess, TempScanLine), 'The complete bin inventory must register through the real warehouse journal.');
            WarehouseEntry.SetRange("Location Code", Location.Code);
            WarehouseEntry.SetRange("Bin Code", Bin.Code);
            WarehouseEntry.SetRange("Item No.", Item."No.");
            WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
            WarehouseEntry.SetRange("Serial No.", SerialNo);
            WarehouseEntry.SetRange("Lot No.", LotNo);
            WarehouseEntry.CalcSums("Qty. (Base)");
            Assert.AreEqual(ExpectedQuantity - 1, WarehouseEntry."Qty. (Base)", 'The registered bin balance must retain both tracking fields and the actual counted quantity.');
            Assert.IsTrue(TempScanLine.IsEmpty(), 'Successful inventory registration must clear the actual scan buffer.');
            exit;
        end;
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtOrderHeader."No.");
        PhysInvtRecordLine.SetRange("Recording No.", PhysInvtRecordHeader."Recording No.");
        Assert.AreEqual(1, PhysInvtRecordLine.Count(), 'The tracking scans must produce one actual recording line.');
        PhysInvtRecFinish.Run(PhysInvtRecordHeader);
        PhysInvtRecordLine.FindFirst();
        Assert.AreEqual(PhysInvtOrderLine."Line No.", PhysInvtRecordLine."Order Line No.", 'The tracked recording must link to its real inventory order line.');
        Assert.AreEqual(Item."No.", PhysInvtRecordLine."Item No.", 'The recording must contain the resolved item.');
        Assert.AreEqual(ItemVariant.Code, PhysInvtRecordLine."Variant Code", 'The recording must contain the resolved variant.');
        Assert.AreEqual(ItemVariant."BET FN Colour", PhysInvtRecordLine."BET FN Colour", 'The recording must retain the resolved colour.');
        Assert.AreEqual(ItemVariant."BET FN Size Run", PhysInvtRecordLine."BET FN Size Run", 'The recording must retain the resolved size run.');
        Assert.AreEqual(ItemVariant."BET FN Size", PhysInvtRecordLine."BET FN Size", 'The recording must retain the resolved size.');
        Assert.AreEqual(SerialNo, PhysInvtRecordLine."Serial No.", 'The recording must contain the scanned serial number.');
        Assert.AreEqual(LotNo, PhysInvtRecordLine."Lot No.", 'The recording must contain the associated lot on the same line.');
        Assert.AreEqual(ExpectedQuantity, PhysInvtRecordLine.Quantity, 'The recording must retain the tracking quantity.');
        IdentCard.SetRange("Item No.", Item."No.");
        Assert.AreEqual(1, IdentCard.Count(), 'Inventory processing must retain the existing card without creating another one.');
    end;

    procedure VerifyCorrection(SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; StandardItem: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        ReasonCode: Record "Reason Code";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        TempScanLine: Record "BET FN MDE Process" temporary;
        TempFixture: Record "BET FN MDE Process" temporary;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        CorrectionMgt: Codeunit "BET FN MDE Warehouse Cor Mgt";
        CorrectionCompletion: Codeunit MDEIdentTrackingScenario;
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        SerialNo: Code[20];
        LotNo: Code[20];
        ScanValue: Code[50];
        ErrorText: Text;
        ExpectedQuantity: Integer;
        ScanIndex: Integer;
        CompletionAccepted: Boolean;
    begin
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, Location, SerialTracking, LotTracking, SerialNo, LotNo, StandardItem);
        MDEFixtureLib.SetupCorrectionPostingFN(ReasonCode);
        ExpectedQuantity := 3;
        if SerialTracking then begin
            ExpectedQuantity := 1;
            ScanValue := SerialNo;
        end else
            ScanValue := LotNo;
        if ScanReference then begin
            ScanValue := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant);
            Assert.AreEqual(50, StrLen(ScanValue), 'Correction barcode references must use all 50 characters.');
            WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
            WarehouseSetup.Get();
            WarehouseSetup."Main ScanPage enable Ident No." := false;
            WarehouseSetup."Main ScanPage enable Ref. No." := false;
            WarehouseSetup.Modify();
        end else
            if not SerialTracking and not LotTracking then
                ScanValue := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        CorrectionMgt.InitMDEWarehouseCorrection(TempMDEProcess);
        TempMDEProcess."Entry No." := 1;
        TempMDEProcess."Location Code" := Location.Code;
        TempMDEProcess."Reason Code" := ReasonCode.Code;
        TempMDEProcess.Insert();
        for ScanIndex := 1 to ExpectedQuantity do
            Assert.IsTrue(CorrectionMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, ScanValue, ErrorText, false), ErrorText);
        TempScanLine.SetRange("Item No.", Item."No.");
        TempScanLine.SetRange("Variant Code", ItemVariant.Code);
        Assert.IsTrue(TempScanLine.FindFirst(), 'Correction scanning must create the actual variant correction buffer.');
        Assert.AreEqual(SerialNo, TempScanLine."Serial No.", 'Correction scanning must retain the serial.');
        Assert.AreEqual(LotNo, TempScanLine."Lot No.", 'Correction scanning must retain the associated lot.');
        Assert.AreEqual(ExpectedQuantity, TempScanLine.Quantity, 'Correction scanning must retain the required quantity.');
        if SerialTracking or LotTracking or ScanReference then begin
            Assert.AreNotEqual(ScanValue, TempScanLine.GTIN, 'An identification or reference scan must not be stored as a GTIN.');
            if ScanReference then
                Assert.AreNotEqual(CopyStr(ScanValue, 1, MaxStrLen(TempScanLine.GTIN)), TempScanLine.GTIN, 'The barcode reference must not be truncated into the correction GTIN.');
        end
        else
            Assert.AreEqual(ScanValue, TempScanLine.GTIN, 'A genuine GTIN scan must retain its GTIN in the correction buffer.');
        TempFixture."Item No." := Item."No.";
        TempFixture."Variant Code" := ItemVariant.Code;
        TempFixture."Location Code" := Location.Code;
        TempFixture."Serial No." := SerialNo;
        TempFixture."Lot No." := LotNo;
        TempFixture.Quantity := ExpectedQuantity;
        BoundaryAssert.Initialize(TempFixture, Database::"BET FN Logistic Correction Ln");
        CorrectionCompletion.SetCorrectionInput(TempMDEProcess, TempScanLine);
        BindSubscription(BoundaryAssert);
        Commit();
        ClearLastError();
        CompletionAccepted := CorrectionCompletion.Run(ScanCheckHeader);
        ErrorText := GetLastErrorText();
        UnbindSubscription(BoundaryAssert);
        Assert.IsTrue(CompletionAccepted, StrSubstNo(CorrectionCompletionErr, Item."No.", ErrorText));
        BoundaryAssert.AssertHandoffReached();
        TempScanLine.Reset();
        Assert.IsTrue(TempScanLine.IsEmpty(), 'Successful correction posting must clear the actual scanned correction lines.');
        Item.SetRange("Location Filter", Location.Code);
        Item.SetRange("Variant Filter", ItemVariant.Code);
        Item.CalcFields(Inventory);
        Assert.AreEqual(0, Item.Inventory, 'The completed correction must consume the prepared variant stock.');
    end;

    procedure VerifyCorrectionLines(SerialTracking: Boolean; LotTracking: Boolean; Directed: Boolean; NegativeAdjustment: Boolean; WithRollback: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        UntrackedItem: Record Item;
        UntrackedVariant: Record "Item Variant";
        Location: Record Location;
        Bin: Record Bin;
        ReasonCode: Record "Reason Code";
        ItemEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        OpenHeader: Record "BET FN Logistic Correction Hdr";
        PostedHeader: Record "BET FN Posted Logistic Cor Hdr";
        ScanCheckHeader: Record "BET FN Scan Check Header";
        TempProcess: Record "BET FN MDE Process" temporary;
        TempScan: Record "BET FN MDE Process" temporary;
        TempExpected: Record "BET FN MDE Process" temporary;
        CorrectionMgt: Codeunit "BET FN MDE Warehouse Cor Mgt";
        Completion: Codeunit MDEIdentTrackingScenario;
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        SerialNo: Code[20];
        LotNo: Code[20];
        SecondSerialNo: Code[20];
        SecondLotNo: Code[20];
        FirstScanValue: Code[50];
        SecondScanValue: Code[50];
        GTIN: Code[50];
        ExpectedQuantity: Integer;
        InitialItemEntryNo: Integer;
        InitialWarehouseEntryNo: Integer;
        InitialOpenCount: Integer;
        InitialPostedCount: Integer;
        ScanIndex: Integer;
        Accepted: Boolean;
        ErrorText: Text;
        InitialState: Text;
        InitialUntrackedState: Text;
        InitialInput: Text;
    begin
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, Location, SerialTracking, LotTracking, SerialNo, LotNo, false);
        MDEFixtureLib.SetupCorrectionPostingFN(ReasonCode);
        ExpectedQuantity := 3;
        if SerialTracking then begin
            ExpectedQuantity := 1;
            SecondSerialNo := CopyStr('ZZ' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondSerialNo));
        end;
        if LotTracking then
            SecondLotNo := CopyStr('ZZ' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondLotNo));
        MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, Location, SecondSerialNo, SecondLotNo, ExpectedQuantity);
        MDEFixtureLib.CreateStandardScanItemFN(UntrackedItem, UntrackedVariant);
        MDEFixtureLib.PostCorrectionStockFN(UntrackedItem, UntrackedVariant, Location, '', '', 1);
        GTIN := MDEItemFactoryLib.CreateGTINForItemVariant(UntrackedItem, UntrackedVariant);
        if Directed then begin
            MDEFixtureLib.CreateDirectedCorrectionLocationFN(Location, Bin);
            if NegativeAdjustment then begin
                MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, ItemVariant, Location, Bin, SerialNo, LotNo, ExpectedQuantity);
                MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, ItemVariant, Location, Bin, SecondSerialNo, SecondLotNo, ExpectedQuantity);
                MDEFixtureLib.AddCorrectionWarehouseStockFN(UntrackedItem, UntrackedVariant, Location, Bin, '', '', 1);
            end;
        end;
        if SerialTracking then begin
            FirstScanValue := SerialNo;
            SecondScanValue := SecondSerialNo;
        end else begin
            FirstScanValue := LotNo;
            SecondScanValue := SecondLotNo;
        end;
        CorrectionMgt.InitMDEWarehouseCorrection(TempProcess);
        TempProcess."Entry No." := 1;
        TempProcess."Location Code" := Location.Code;
        TempProcess."Reason Code" := ReasonCode.Code;
        TempProcess."Bin Code" := Bin.Code;
        TempProcess.Insert();
        for ScanIndex := 1 to ExpectedQuantity do
            Assert.IsTrue(CorrectionMgt.ScannedItemCodeIsValid(TempProcess, TempScan, FirstScanValue, ErrorText, false), ErrorText);
        for ScanIndex := 1 to ExpectedQuantity do
            Assert.IsTrue(CorrectionMgt.ScannedItemCodeIsValid(TempProcess, TempScan, SecondScanValue, ErrorText, false), ErrorText);
        Assert.IsTrue(CorrectionMgt.ScannedItemCodeIsValid(TempProcess, TempScan, GTIN, ErrorText, false), ErrorText);
        TempScan.Reset();
        Assert.AreEqual(3, TempScan.Count(), 'Two different identities and the following untracked scan must form three separate correction lines.');
        Assert.IsTrue(TempScan.FindSet(), 'The actual correction scan buffer must contain all three lines.');
        repeat
            TempExpected := TempScan;
            TempExpected.Insert();
            if TempScan."Item No." = UntrackedItem."No." then begin
                Assert.AreEqual('', TempScan."Serial No.", 'Serial tracking must not leak into the following untracked scan.');
                Assert.AreEqual('', TempScan."Lot No.", 'Lot tracking must not leak into the following untracked scan.');
                Assert.AreEqual(1, TempScan.Quantity, 'The following untracked scan must retain its own quantity.');
            end else begin
                Assert.AreEqual(Item."No.", TempScan."Item No.", 'Both tracked identities must resolve the expected item, not another card or item.');
                Assert.AreEqual(ExpectedQuantity, TempScan.Quantity, 'Repeated scans must aggregate only within the same tracking identity.');
                Assert.AreEqual(ItemVariant.Code, TempScan."Variant Code", 'Both identities must retain the same real Fashion variant.');
            end;
        until TempScan.Next() = 0;
        TempScan.SetRange("Item No.", Item."No.");
        TempScan.SetRange("Serial No.", SerialNo);
        TempScan.SetRange("Lot No.", LotNo);
        Assert.IsTrue(TempScan.FindFirst(), 'The first posted identity must remain an independent correction buffer line.');
        Assert.AreEqual(ExpectedQuantity, TempScan.Quantity, 'The first identity must not absorb the second identity.');
        if WithRollback then
            BoundaryAssert.ArmCorrectionRollback(TempScan, Directed);
        TempScan.SetRange("Serial No.", SecondSerialNo);
        TempScan.SetRange("Lot No.", SecondLotNo);
        Assert.IsTrue(TempScan.FindFirst(), 'The second scanned identity must retain its own exact serial/lot pair.');
        Assert.AreEqual(ExpectedQuantity, TempScan.Quantity, 'The second identity must retain only its own scanned quantity.');
        TempScan.Reset();
        TempScan.SetRange("Location Code", Location.Code);
        Completion.SetCorrectionInput(TempProcess, TempScan);
        Completion.SetCorrectionDirection(NegativeAdjustment);
        if ItemEntry.FindLast() then
            InitialItemEntryNo := ItemEntry."Entry No.";
        if WarehouseEntry.FindLast() then
            InitialWarehouseEntryNo := WarehouseEntry."Entry No.";
        InitialOpenCount := OpenHeader.Count();
        InitialPostedCount := PostedHeader.Count();
        Commit();
        if WithRollback then begin
            InitialState := BoundaryAssert.CaptureCorrectionState(Item."No.");
            InitialUntrackedState := BoundaryAssert.CaptureCorrectionState(UntrackedItem."No.");
            InitialInput := BoundaryAssert.CaptureCorrectionInput(TempProcess, TempScan);
            BindSubscription(BoundaryAssert);
            ClearLastError();
            Accepted := Completion.Run(ScanCheckHeader);
            ErrorText := GetLastErrorText();
            UnbindSubscription(BoundaryAssert);
            Assert.IsFalse(Accepted, 'The injected error after the first actual posting must reject the whole correction.');
            BoundaryAssert.AssertCorrectionFailure(ErrorText);
            Assert.AreEqual(InitialState, BoundaryAssert.CaptureCorrectionState(Item."No."), 'A failed correction must roll back tracked entries, reservations, cards and all correction documents/registers.');
            Assert.AreEqual(InitialUntrackedState, BoundaryAssert.CaptureCorrectionState(UntrackedItem."No."), 'A failed correction must also roll back any untracked line processed before the injected error.');
            Assert.AreEqual(InitialInput, BoundaryAssert.CaptureCorrectionInput(TempProcess, TempScan), 'A failed correction must retain the original temporary header, complete scan buffer and filters for retry.');
            Completion.SetCorrectionInput(TempProcess, TempScan);
            Completion.SetCorrectionDirection(NegativeAdjustment);
        end;
        Commit();
        ClearLastError();
        Accepted := Completion.Run(ScanCheckHeader);
        ErrorText := GetLastErrorText();
        Assert.IsTrue(Accepted, StrSubstNo(CorrectionCompletionErr, Item."No.", ErrorText));
        TempScan.Reset();
        Assert.IsTrue(TempScan.IsEmpty(), 'The successful multi-line correction must clear all original scans, including after retry.');
        Assert.IsTrue(TempProcess.Get(1), 'Successful completion must retain and update the actual original temporary header.');
        Assert.AreEqual('', TempProcess."Serial No.", 'Successful completion must clear the original header serial.');
        Assert.AreEqual('', TempProcess."Lot No.", 'Successful completion must clear the original header lot.');
        Assert.AreEqual(InitialOpenCount, OpenHeader.Count(), 'Successful correction posting must leave no additional open correction documents.');
        if Directed then begin
            Assert.AreEqual(InitialPostedCount, PostedHeader.Count(), 'Directed MDE correction registers warehouse entries and must not create an item correction document.');
            ItemEntry.SetFilter("Entry No.", '>%1', InitialItemEntryNo);
            Assert.IsTrue(ItemEntry.IsEmpty(), 'Directed MDE correction must not automatically calculate or post item/warehouse adjustments.');
            AssertDirectedCorrectionLines(TempExpected, Location, InitialWarehouseEntryNo, NegativeAdjustment);
        end else begin
            Assert.AreEqual(InitialPostedCount + 1, PostedHeader.Count(), 'All three lines, including a retry, must produce exactly one posted correction document.');
            AssertPostedCorrectionLines(TempExpected, InitialItemEntryNo, true);
            Item.SetRange("Location Filter", Location.Code);
            Item.SetRange("Variant Filter", ItemVariant.Code);
            Item.CalcFields(Inventory);
            Assert.AreEqual(0, Item.Inventory, 'Both tracked identities must be consumed exactly once.');
            UntrackedItem.SetRange("Location Filter", Location.Code);
            UntrackedItem.CalcFields(Inventory);
            Assert.AreEqual(0, UntrackedItem.Inventory, 'The following untracked stock must be consumed exactly once without leaked tracking.');
        end;
    end;

    procedure VerifyManualCorrection(SerialTracking: Boolean; LotTracking: Boolean; NegativeAdjustment: Boolean; MultipleIdentities: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        UntrackedItem: Record Item;
        UntrackedVariant: Record "Item Variant";
        Location: Record Location;
        ReasonCode: Record "Reason Code";
        FashionSetup: Record "BET FN Fashion Setup";
        CorrectionHeader: Record "BET FN Logistic Correction Hdr";
        ItemEntry: Record "Item Ledger Entry";
        TempExpected: Record "BET FN MDE Process" temporary;
        PostingCorrection: Codeunit "BET FN Posting Logistic Cor";
        SerialNo: Code[20];
        LotNo: Code[20];
        SecondSerialNo: Code[20];
        SecondLotNo: Code[20];
        ExpectedQuantity: Integer;
        InitialItemEntryNo: Integer;
        NextLineNo: Integer;
        ExpectedInventory: Decimal;
    begin
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, Location, SerialTracking, LotTracking, SerialNo, LotNo, false);
        MDEFixtureLib.SetupCorrectionPostingFN(ReasonCode);
        FashionSetup.Get();
        ExpectedQuantity := 3;
        if SerialTracking then
            ExpectedQuantity := 1;
        TempExpected."Entry No." := 1;
        TempExpected."Item No." := Item."No.";
        TempExpected."Variant Code" := ItemVariant.Code;
        TempExpected."Location Code" := Location.Code;
        TempExpected."Serial No." := SerialNo;
        TempExpected."Lot No." := LotNo;
        TempExpected.Quantity := ExpectedQuantity;
        TempExpected.Insert();
        ExpectedInventory := ExpectedQuantity;
        if MultipleIdentities then begin
            if SerialTracking then
                SecondSerialNo := CopyStr('ZZ' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondSerialNo));
            if LotTracking then
                SecondLotNo := CopyStr('ZZ' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondLotNo));
            MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, Location, SecondSerialNo, SecondLotNo, ExpectedQuantity);
            TempExpected."Entry No." := 2;
            TempExpected."Serial No." := SecondSerialNo;
            TempExpected."Lot No." := SecondLotNo;
            TempExpected.Insert();
            ExpectedInventory += ExpectedQuantity;
            MDEFixtureLib.CreateStandardScanItemFN(UntrackedItem, UntrackedVariant);
            MDEFixtureLib.PostCorrectionStockFN(UntrackedItem, UntrackedVariant, Location, '', '', 1);
            TempExpected."Entry No." := 3;
            TempExpected."Item No." := UntrackedItem."No.";
            TempExpected."Variant Code" := UntrackedVariant.Code;
            TempExpected."Serial No." := '';
            TempExpected."Lot No." := '';
            TempExpected.Quantity := 1;
            TempExpected.Insert();
        end;
        if not NegativeAdjustment then begin
            TempExpected.FindSet();
            repeat
                if TempExpected."Item No." = Item."No." then
                    MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, Location, CopyStr(TempExpected."Serial No.", 1, MaxStrLen(SerialNo)), CopyStr(TempExpected."Lot No.", 1, MaxStrLen(LotNo)), -TempExpected.Quantity)
                else
                    MDEFixtureLib.PostCorrectionStockFN(UntrackedItem, UntrackedVariant, Location, '', '', -TempExpected.Quantity);
            until TempExpected.Next() = 0;
        end;
        ItemEntry.FindLast();
        InitialItemEntryNo := ItemEntry."Entry No.";
        CorrectionHeader.Init();
        CorrectionHeader.Validate("Location Code", Location.Code);
        if NegativeAdjustment then
            CorrectionHeader.Validate("Entry Type", CorrectionHeader."Entry Type"::"Negative Adjmt.")
        else
            CorrectionHeader.Validate("Entry Type", CorrectionHeader."Entry Type"::"Positive Adjmt.");
        CorrectionHeader.Validate("Posting Date", WorkDate());
        CorrectionHeader.Validate("Reason Code", ReasonCode.Code);
        CorrectionHeader.Insert(true);
        NextLineNo := 1;
        TempExpected.FindSet();
        repeat
            CreateManualTrackingLine(CorrectionHeader, TempExpected, NextLineNo, FashionSetup."Logistic Corr. PostingGroup");
        until TempExpected.Next() = 0;
        Commit();
        PostingCorrection.SetStatus(CorrectionHeader, CorrectionHeader.Status::Released);
        PostingCorrection.PostCorrectionDoc(CorrectionHeader);
        AssertPostedCorrectionLines(TempExpected, InitialItemEntryNo, NegativeAdjustment);
        Item.SetRange("Location Filter", Location.Code);
        Item.SetRange("Variant Filter", ItemVariant.Code);
        Item.CalcFields(Inventory);
        if NegativeAdjustment then
            ExpectedInventory := 0;
        Assert.AreEqual(ExpectedInventory, Item.Inventory, 'Direct manual correction must genuinely post the complete tracked variant stock in the requested direction.');
    end;

    local procedure CreateManualTrackingLine(var CorrectionHeader: Record "BET FN Logistic Correction Hdr"; Expected: Record "BET FN MDE Process" temporary; var NextLineNo: Integer; GenBusPostingGroup: Code[20])
    var
        CorrectionLine: Record "BET FN Logistic Correction Ln";
        CorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
    begin
        CorrectionMgt.CreateLogisticCorrectionLine(CorrectionHeader, CorrectionLine, NextLineNo, CorrectionHeader."Location Code", '', CorrectionHeader."Entry Type", CorrectionHeader."Reason Code", GenBusPostingGroup, Expected."Item No.", Expected."Variant Code", Expected.Quantity, 0, 0, '', 0);
        CorrectionLine.Validate("Serial No.", Expected."Serial No.");
        CorrectionLine.Validate("Lot No.", Expected."Lot No.");
        CorrectionLine.Modify(true);
    end;

    local procedure AssertPostedCorrectionLines(var TempExpected: Record "BET FN MDE Process" temporary; InitialItemEntryNo: Integer; NegativeAdjustment: Boolean)
    var
        ItemEntry: Record "Item Ledger Entry";
        PostedHeader: Record "BET FN Posted Logistic Cor Hdr";
        PostedLine: Record "BET FN Posted Logistic Cor Ln";
        OpenHeader: Record "BET FN Logistic Correction Hdr";
        OpenLine: Record "BET FN Logistic Correction Ln";
        PostingNo: Code[20];
        ExpectedQuantity: Decimal;
    begin
        Clear(PostingNo);
        TempExpected.Reset();
        Assert.IsTrue(TempExpected.FindSet(), 'Posted correction assertions must cover every scanned identity.');
        repeat
            ItemEntry.Reset();
            ItemEntry.SetFilter("Entry No.", '>%1', InitialItemEntryNo);
            ItemEntry.SetRange("Item No.", TempExpected."Item No.");
            ItemEntry.SetRange("Variant Code", TempExpected."Variant Code");
            ItemEntry.SetRange("Location Code", TempExpected."Location Code");
            if NegativeAdjustment then
                ItemEntry.SetRange("Entry Type", ItemEntry."Entry Type"::"Negative Adjmt.")
            else
                ItemEntry.SetRange("Entry Type", ItemEntry."Entry Type"::"Positive Adjmt.");
            ItemEntry.SetRange("Serial No.", TempExpected."Serial No.");
            ItemEntry.SetRange("Lot No.", TempExpected."Lot No.");
            Assert.AreEqual(1, ItemEntry.Count(), 'Each identity must create exactly one real item entry in the requested direction, including after retry.');
            ItemEntry.FindFirst();
            ExpectedQuantity := TempExpected.Quantity;
            if NegativeAdjustment then
                ExpectedQuantity := -ExpectedQuantity;
            Assert.AreEqual(ExpectedQuantity, ItemEntry.Quantity, 'Each actual item entry must post only its own identity quantity in the requested direction.');
            if PostingNo = '' then begin
                PostingNo := ItemEntry."Document No.";
                Assert.IsTrue(PostedHeader.Get(PostingNo), 'The real item entry must belong to an existing posted correction document.');
                Assert.AreEqual(TempExpected."Location Code", PostedHeader."Location Code", 'The posted header must retain the scanned correction location.');
                if NegativeAdjustment then
                    Assert.AreEqual(PostedHeader."Entry Type"::"Negative Adjmt.", PostedHeader."Entry Type", 'The correction must post the requested negative adjustment.')
                else
                    Assert.AreEqual(PostedHeader."Entry Type"::"Positive Adjmt.", PostedHeader."Entry Type", 'The correction must post the requested positive adjustment.');
            end;
            Assert.AreEqual(PostingNo, ItemEntry."Document No.", 'All scanned identities must belong to the same posted correction, not separate documents.');
            PostedLine.Reset();
            PostedLine.SetRange("Document No.", PostingNo);
            PostedLine.SetRange("Item No.", TempExpected."Item No.");
            PostedLine.SetRange("Variant Code", TempExpected."Variant Code");
            PostedLine.SetRange("Location Code", TempExpected."Location Code");
            PostedLine.SetRange("Serial No.", TempExpected."Serial No.");
            PostedLine.SetRange("Lot No.", TempExpected."Lot No.");
            Assert.AreEqual(1, PostedLine.Count(), 'Each scan identity must have its own actual posted correction line without leaked tracking.');
            PostedLine.FindFirst();
            Assert.AreEqual(TempExpected.Quantity, PostedLine.Quantity, 'The actual posted correction line must retain the complete scanned identity quantity.');
            Assert.AreEqual(PostedHeader."Entry Type", PostedLine."Entry Type", 'Every posted line must retain the correction direction.');
            Assert.AreEqual(PostedLine."Line No.", ItemEntry."Document Line No.", 'The actual item entry must link to its own posted correction line.');
            Assert.IsFalse(OpenHeader.Get(PostedLine."Source Document No."), 'The posted correction must not leave its open source header behind.');
            OpenLine.SetRange("Document No.", PostedLine."Source Document No.");
            Assert.IsTrue(OpenLine.IsEmpty(), 'The posted correction must not leave any open source lines behind.');
        until TempExpected.Next() = 0;
        PostedLine.Reset();
        PostedLine.SetRange("Document No.", PostingNo);
        Assert.AreEqual(TempExpected.Count(), PostedLine.Count(), 'The posted correction must contain exactly the scanned lines.');
        ItemEntry.Reset();
        ItemEntry.SetFilter("Entry No.", '>%1', InitialItemEntryNo);
        ItemEntry.SetRange("Document No.", PostingNo);
        Assert.AreEqual(TempExpected.Count(), ItemEntry.Count(), 'The correction must not generate additional entries with unknown or leaked tracking.');
    end;

    local procedure AssertDirectedCorrectionLines(var TempExpected: Record "BET FN MDE Process" temporary; Location: Record Location; InitialWarehouseEntryNo: Integer; NegativeAdjustment: Boolean)
    var
        WarehouseEntry: Record "Warehouse Entry";
        ExpectedQuantity: Decimal;
    begin
        TempExpected.Reset();
        Assert.IsTrue(TempExpected.FindSet(), 'Directed correction assertions must cover every scanned identity.');
        repeat
            ExpectedQuantity := TempExpected.Quantity;
            if NegativeAdjustment then
                ExpectedQuantity := -ExpectedQuantity;
            WarehouseEntry.Reset();
            WarehouseEntry.SetFilter("Entry No.", '>%1', InitialWarehouseEntryNo);
            WarehouseEntry.SetRange("Item No.", TempExpected."Item No.");
            WarehouseEntry.SetRange("Variant Code", TempExpected."Variant Code");
            WarehouseEntry.SetRange("Location Code", Location.Code);
            WarehouseEntry.SetRange("Serial No.", TempExpected."Serial No.");
            WarehouseEntry.SetRange("Lot No.", TempExpected."Lot No.");
            Assert.IsFalse(WarehouseEntry.IsEmpty(), 'The directed correction must genuinely register warehouse entries for every scanned identity.');
            WarehouseEntry.SetRange("Bin Code", TempExpected."Bin Code");
            WarehouseEntry.CalcSums("Qty. (Base)");
            Assert.AreEqual(ExpectedQuantity, WarehouseEntry."Qty. (Base)", 'The scanned bin must receive the correct signed identity quantity exactly once, including after retry.');
            WarehouseEntry.SetRange("Bin Code", Location."Adjustment Bin Code");
            WarehouseEntry.CalcSums("Qty. (Base)");
            Assert.AreEqual(-ExpectedQuantity, WarehouseEntry."Qty. (Base)", 'The adjustment bin must receive the opposite signed quantity with the same serial/lot pair.');
            WarehouseEntry.SetFilter("Bin Code", '<>%1&<>%2', TempExpected."Bin Code", Location."Adjustment Bin Code");
            Assert.IsTrue(WarehouseEntry.IsEmpty(), 'Directed correction must not register the scanned identity in unrelated bins.');
        until TempExpected.Next() = 0;
    end;

    procedure VerifyInformation(SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; StandardItem: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        InformationItem: Record Item;
        ResolvedVariant: Record "Item Variant";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
        PackageLine: Record "BET FN Package Line";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        IdentCard: Record "BET FN Identification Card";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        TempFixture: Record "BET FN MDE Process" temporary;
        TempInformation: Record "BET FN MDE Process" temporary;
        StateAssert: Codeunit MDETrackingBoundaryAssert;
        InformationPage: Page "BET FN MDE SKU Information";
        ErrorText: Text;
        BeforeState: Text;
        ScanValue: Code[50];
        DisplayedScan: Code[50];
        LocationCode: Code[10];
        InputType: Enum "BET FN MDE Scanned Value";
        LedgerEntryCount: Integer;
        WarehouseEntryCount: Integer;
        PackageLineCount: Integer;
        RecordingLineCount: Integer;
        IdentCardCount: Integer;
        JournalLineCount: Integer;
        ItemModifiedAt: DateTime;
    begin
        MDEFixtureLib.CreateReceiptFixtureFN(Item, ItemVariant, WarehouseReceiptHeader, TempFixture, SerialTracking, LotTracking, ScanReference, true, StandardItem, ScanValue);
        Item.Get(Item."No.");
        ItemModifiedAt := Item.SystemModifiedAt;
        ItemLedgerEntry.SetRange("Item No.", Item."No.");
        ItemLedgerEntry.SetRange("Variant Code", ItemVariant.Code);
        ItemLedgerEntry.SetRange("Location Code", TempFixture."Location Code");
        ItemLedgerEntry.SetRange("Serial No.", TempFixture."Serial No.");
        ItemLedgerEntry.SetRange("Lot No.", TempFixture."Lot No.");
        LedgerEntryCount := ItemLedgerEntry.Count();
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntryCount := WarehouseEntry.Count();
        PackageLine.SetRange("Item No.", Item."No.");
        PackageLineCount := PackageLine.Count();
        PhysInvtRecordLine.SetRange("Item No.", Item."No.");
        RecordingLineCount := PhysInvtRecordLine.Count();
        IdentCard.SetRange("Item No.", Item."No.");
        IdentCardCount := IdentCard.Count();
        WarehouseJournalLine.SetRange("Item No.", Item."No.");
        JournalLineCount := WarehouseJournalLine.Count();

        BeforeState := StateAssert.CaptureInformationState(Item."No.");
        LocationCode := CopyStr(TempFixture."Location Code", 1, MaxStrLen(LocationCode));
        Assert.IsTrue(InformationPage.ApplyInformationLocation(LocationCode, ErrorText), ErrorText);
        Assert.IsTrue(InformationPage.ApplyInformationInput(ScanValue, ErrorText), ErrorText);
        InformationPage.GetInformationState(TempInformation, InformationItem, ResolvedVariant, DisplayedScan, LocationCode, InputType);
        Assert.AreEqual(InputType::EAN, InputType, 'The actual page must classify the identity as an item input.');
        Assert.AreEqual(Item."No.", InformationItem."No.", 'Information must display the correct article independently of its variant.');
        Assert.AreEqual(Item."No.", TempInformation."Item No.", 'The actual page state must retain the resolved article.');
        Assert.AreEqual(ScanValue, DisplayedScan, 'Information must display the complete successful scan.');
        Assert.AreEqual(TempFixture."Serial No.", TempInformation."Serial No.", 'Information must retain the actual serial identity.');
        Assert.AreEqual(TempFixture."Lot No.", TempInformation."Lot No.", 'Information must retain the actual lot identity.');
        Assert.AreEqual(ItemVariant.Code, ResolvedVariant.Code, 'Information must resolve the correct variant.');
        Assert.AreEqual(ItemVariant."BET FN Colour", ResolvedVariant."BET FN Colour", 'Information must retain Fashion colour.');
        Assert.AreEqual(ItemVariant."BET FN Size Run", ResolvedVariant."BET FN Size Run", 'Information must retain Fashion size run.');
        Assert.AreEqual(ItemVariant."BET FN Size", ResolvedVariant."BET FN Size", 'Information must retain Fashion size.');
        Assert.AreEqual(TempFixture.Quantity, InformationItem.Inventory, 'The actual page must show the real SKU stock at the selected location.');
        Assert.AreEqual(ItemVariant.Code, InformationItem.GetRangeMin("Variant Filter"), 'The actual variant filter must include an explicit blank standard variant.');
        Assert.AreEqual(LocationCode, InformationItem.GetRangeMin("Location Filter"), 'The actual location filter must use the selected location.');
        Assert.AreEqual(BeforeState, StateAssert.CaptureInformationState(Item."No."), 'Information must not insert, modify or delete existing business state.');

        Assert.AreEqual(LedgerEntryCount, ItemLedgerEntry.Count(), 'Information must not create item ledger entries.');
        ItemLedgerEntry.CalcSums("Remaining Quantity");
        Assert.AreEqual(TempFixture.Quantity, ItemLedgerEntry."Remaining Quantity", 'Information must not consume or alter tracked stock.');
        Assert.AreEqual(WarehouseEntryCount, WarehouseEntry.Count(), 'Information must not create warehouse movements.');
        Assert.AreEqual(PackageLineCount, PackageLine.Count(), 'Information must not create package lines.');
        Assert.AreEqual(RecordingLineCount, PhysInvtRecordLine.Count(), 'Information must not create inventory recording lines.');
        Assert.AreEqual(IdentCardCount, IdentCard.Count(), 'Information must not create identification cards.');
        Assert.AreEqual(JournalLineCount, WarehouseJournalLine.Count(), 'Information must not create warehouse journal lines.');
        Item.Get(Item."No.");
        Assert.AreEqual(ItemModifiedAt, Item.SystemModifiedAt, 'Information must not modify item master data.');
    end;

    procedure VerifyInformationRegression(Scenario: Option UnknownInput,Overlength,EmptyInput,SerialReference,LotReference,PairReference,PairLot,MissingCard,StandardSerial,StandardLot,StandardPair,StandardLedgerSerial,StandardLedgerLot,StandardLedgerPair,BothSwitchesOff,StandardSwitchesOff,RefSwitchOff,IdentSwitchOff,VendorReference,DuplicateReference,AmbiguousReference,LeadingZeros,LocationCollision,OtherLocation,NoLocation,RepeatedLocation,ClosedIdentity,TwoIdentities,FollowScans,InvalidVariant,InvalidCardPair,BinFilters,BinBaseUnits,ProjectValid,ProjectInvalid,ProjectRejected,UnauthorizedLocation,NumericIdentity,SerialGTIN,LotGTIN,PairGTIN,LocationScan,ProjectTrackingInvalid)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SecondItem: Record Item;
        SecondVariant: Record "Item Variant";
        SecondLocation: Record Location;
        ThirdItem: Record Item;
        ThirdVariant: Record "Item Variant";
        ThirdLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        IdentificationCard: Record "BET FN Identification Card";
        InformationItem: Record Item;
        InformationVariant: Record "Item Variant";
        TempInformation: Record "BET FN MDE Process" temporary;
        StateAssert: Codeunit MDETrackingBoundaryAssert;
        InformationPage: Page "BET FN MDE SKU Information";
        ValidScan: Code[50];
        DisplayedScan: Code[50];
        ReferenceNo: Code[50];
        ThirdScan: Code[20];
        SerialNo: Code[20];
        LotNo: Code[20];
        SecondSerialNo: Code[20];
        SecondLotNo: Code[20];
        ThirdSerialNo: Code[20];
        ThirdLotNo: Code[20];
        SelectedLocation: Code[10];
        ActualLocation: Code[10];
        InputType: Enum "BET FN MDE Scanned Value";
        AttemptInput: Text;
        ErrorText: Text;
        BeforeState: Text;
        SecondBeforeState: Text;
        ThirdBeforeState: Text;
        ExpectedQuantity: Decimal;
        SerialTracking: Boolean;
        LotTracking: Boolean;
        StandardItem: Boolean;
        ExpectedSuccess: Boolean;
        ActualSuccess: Boolean;
    begin
        if Scenario in [Scenario::BinFilters, Scenario::BinBaseUnits] then begin
            VerifyInformationBins(Scenario = Scenario::BinBaseUnits);
            exit;
        end;
        SerialTracking := Scenario in [Scenario::SerialReference, Scenario::PairReference, Scenario::PairLot, Scenario::MissingCard,
            Scenario::StandardSerial, Scenario::StandardPair, Scenario::StandardLedgerSerial, Scenario::StandardLedgerPair,
            Scenario::IdentSwitchOff, Scenario::ClosedIdentity, Scenario::TwoIdentities, Scenario::FollowScans,
            Scenario::InvalidVariant, Scenario::InvalidCardPair, Scenario::NumericIdentity, Scenario::SerialGTIN, Scenario::PairGTIN,
            Scenario::ProjectTrackingInvalid];
        LotTracking := Scenario in [Scenario::LotReference, Scenario::PairReference, Scenario::PairLot, Scenario::StandardLot,
            Scenario::StandardPair, Scenario::StandardLedgerLot, Scenario::StandardLedgerPair, Scenario::InvalidCardPair,
            Scenario::LotGTIN, Scenario::PairGTIN];
        StandardItem := Scenario in [Scenario::StandardSerial, Scenario::StandardLot, Scenario::StandardPair,
            Scenario::StandardLedgerSerial, Scenario::StandardLedgerLot, Scenario::StandardLedgerPair, Scenario::StandardSwitchesOff,
            Scenario::ProjectTrackingInvalid];
        MDEFixtureLib.CreateTrackedStockFN(Item, ItemVariant, Location, SerialTracking, LotTracking, SerialNo, LotNo, StandardItem);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        ExpectedQuantity := 3;
        if SerialTracking then begin
            ValidScan := SerialNo;
            ExpectedQuantity := 1;
        end else
            if LotTracking then
                ValidScan := LotNo
            else
                ValidScan := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        SelectedLocation := Location.Code;
        AttemptInput := ValidScan;
        ExpectedSuccess := not (Scenario in [Scenario::UnknownInput, Scenario::Overlength, Scenario::EmptyInput,
            Scenario::SerialReference, Scenario::LotReference, Scenario::PairReference, Scenario::PairLot,
            Scenario::MissingCard, Scenario::IdentSwitchOff, Scenario::AmbiguousReference, Scenario::LocationCollision,
            Scenario::InvalidVariant, Scenario::InvalidCardPair, Scenario::ProjectInvalid, Scenario::ProjectRejected,
            Scenario::UnauthorizedLocation, Scenario::SerialGTIN, Scenario::LotGTIN, Scenario::PairGTIN, Scenario::ProjectTrackingInvalid]);

        case Scenario of
            Scenario::UnknownInput:
                AttemptInput := PadStr('UNKNOWN' + DelChr(Format(CreateGuid()), '=', '{}-'), 50, 'X');
            Scenario::Overlength:
                AttemptInput := PadStr('X', 51, 'X');
            Scenario::EmptyInput:
                AttemptInput := '';
            Scenario::SerialReference, Scenario::LotReference, Scenario::PairReference,
            Scenario::BothSwitchesOff, Scenario::StandardSwitchesOff, Scenario::RefSwitchOff:
                AttemptInput := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant);
            Scenario::PairLot:
                AttemptInput := LotNo;
            Scenario::SerialGTIN, Scenario::LotGTIN, Scenario::PairGTIN:
                AttemptInput := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
            Scenario::MissingCard, Scenario::StandardLedgerSerial, Scenario::StandardLedgerLot, Scenario::StandardLedgerPair:
                begin
                    IdentificationCard.ReadIsolation(IsolationLevel::UpdLock);
                    Assert.IsTrue(IdentificationCard.Get(CopyStr(ValidScan, 1, MaxStrLen(IdentificationCard."No."))), 'The regular posting must have created the fixture card.');
                    IdentificationCard.Delete(false);
                end;
            Scenario::VendorReference, Scenario::DuplicateReference, Scenario::AmbiguousReference, Scenario::LeadingZeros, Scenario::LocationCollision:
                begin
                    ReferenceNo := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant);
                    if Scenario = Scenario::LeadingZeros then
                        ReferenceNo := PadStr('0000' + DelChr(Format(CreateGuid()), '=', '{}-'), 50, '1');
                    if Scenario = Scenario::LocationCollision then
                        ReferenceNo := Location.Code;
                    if Scenario = Scenario::AmbiguousReference then begin
                        MDEFixtureLib.CreateScanItemFN(SecondItem, SecondVariant, false, false, true);
                        CreateInformationVendorReference(SecondItem, SecondVariant, ReferenceNo);
                    end else
                        CreateInformationVendorReference(Item, ItemVariant, ReferenceNo);
                    if Scenario = Scenario::VendorReference then
                        DeleteInformationBarcodeReference(Item, ReferenceNo);
                    AttemptInput := ReferenceNo;
                end;
            Scenario::OtherLocation, Scenario::UnauthorizedLocation, Scenario::LocationScan:
                begin
                    LibraryWarehouse.CreateLocation(SecondLocation);
                    if Scenario = Scenario::LocationScan then
                        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, SecondLocation.Code, false);
                    if Scenario = Scenario::OtherLocation then begin
                        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, SecondLocation.Code, false);
                        SelectedLocation := SecondLocation.Code;
                        ExpectedQuantity := 0;
                    end else
                        AttemptInput := SecondLocation.Code;
                end;
            Scenario::NoLocation:
                SelectedLocation := '';
            Scenario::ClosedIdentity:
                begin
                    MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, Location, SerialNo, LotNo, -ExpectedQuantity);
                    ExpectedQuantity := 0;
                end;
            Scenario::TwoIdentities, Scenario::NumericIdentity:
                begin
                    if Scenario = Scenario::NumericIdentity then
                        SecondSerialNo := CreateNumericInformationSerial()
                    else
                        SecondSerialNo := CopyStr('ZZ' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SecondSerialNo));
                    MDEFixtureLib.PostCorrectionStockFN(Item, ItemVariant, Location, SecondSerialNo, '', 1);
                    ExpectedQuantity += 1;
                    if Scenario = Scenario::NumericIdentity then begin
                        AttemptInput := SecondSerialNo;
                        SerialNo := SecondSerialNo;
                    end;
                end;
            Scenario::FollowScans:
                begin
                    MDEFixtureLib.CreateTrackedStockFN(SecondItem, SecondVariant, SecondLocation, false, true, SecondSerialNo, SecondLotNo, false);
                    MDEFixtureLib.CreateTrackedStockFN(ThirdItem, ThirdVariant, ThirdLocation, false, false, ThirdSerialNo, ThirdLotNo, true);
                    ThirdScan := MDEItemFactoryLib.CreateGTINForItemVariant(ThirdItem, ThirdVariant);
                    SelectedLocation := '';
                end;
            Scenario::InvalidVariant, Scenario::InvalidCardPair:
                begin
                    IdentificationCard.ReadIsolation(IsolationLevel::UpdLock);
                    Assert.IsTrue(IdentificationCard.Get(SerialNo), 'The source serial card must exist.');
                    if Scenario = Scenario::InvalidVariant then
                        IdentificationCard."Variant Code" := 'MISSING1'
                    else
                        IdentificationCard."Main Ident No." := '';
                    IdentificationCard.Modify(false);
                end;
            Scenario::ProjectValid, Scenario::ProjectInvalid, Scenario::ProjectRejected, Scenario::ProjectTrackingInvalid:
                AttemptInput := PadStr('PROJECT' + DelChr(Format(CreateGuid()), '=', '{}-'), 50, 'X');
        end;
        WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
        Assert.IsTrue(WarehouseSetup.Get(), 'The stock fixture must provide Fashion warehouse setup.');
        WarehouseSetup."Main ScanPage enable Ident No." := not (Scenario in [Scenario::BothSwitchesOff, Scenario::StandardSwitchesOff, Scenario::IdentSwitchOff]);
        WarehouseSetup."Main ScanPage enable Ref. No." := not (Scenario in [Scenario::BothSwitchesOff, Scenario::StandardSwitchesOff, Scenario::RefSwitchOff]);
        WarehouseSetup.Modify(false);
        BeforeState := StateAssert.CaptureInformationState(Item."No.");
        if SecondItem."No." <> '' then
            SecondBeforeState := StateAssert.CaptureInformationState(SecondItem."No.");
        if ThirdItem."No." <> '' then
            ThirdBeforeState := StateAssert.CaptureInformationState(ThirdItem."No.");
        if SelectedLocation <> '' then
            Assert.IsTrue(InformationPage.ApplyInformationLocation(SelectedLocation, ErrorText), ErrorText);

        if Scenario in [Scenario::RepeatedLocation, Scenario::LocationScan] then begin
            Assert.IsTrue(InformationPage.ApplyInformationInput(ValidScan, ErrorText), ErrorText);
            if Scenario = Scenario::LocationScan then begin
                Assert.IsTrue(InformationPage.ApplyInformationInput(SecondLocation.Code, ErrorText), ErrorText);
                SelectedLocation := SecondLocation.Code;
            end else
                Assert.IsTrue(InformationPage.ApplyInformationLocation(SelectedLocation, ErrorText), ErrorText);
            InformationPage.GetInformationState(TempInformation, InformationItem, InformationVariant, DisplayedScan, ActualLocation, InputType);
            Assert.AreEqual(SelectedLocation, ActualLocation, 'The actual location transition must update the selected context.');
            Assert.AreEqual(InputType::Location, InputType, 'Explicit repeated location selection must reset the item state.');
            Assert.AreEqual('', InformationItem."No.", 'Location selection must not retain the previous article.');
            Assert.AreEqual('', DisplayedScan, 'Location selection must clear the previous scan.');
            Assert.AreEqual(BeforeState, StateAssert.CaptureInformationState(Item."No."), 'The location transition must remain read-only.');
            exit;
        end;
        if Scenario = Scenario::FollowScans then begin
            Assert.IsTrue(InformationPage.ApplyInformationInput(ValidScan, ErrorText), ErrorText);
            Assert.IsTrue(InformationPage.ApplyInformationInput(SecondLotNo, ErrorText), ErrorText);
            InformationPage.GetInformationState(TempInformation, InformationItem, InformationVariant, DisplayedScan, ActualLocation, InputType);
            Assert.AreEqual(SecondItem."No.", InformationItem."No.", 'The lot follow-scan must replace the serial article.');
            Assert.AreEqual('', TempInformation."Serial No.", 'A lot follow-scan must not inherit a serial number.');
            Assert.AreEqual(SecondLotNo, TempInformation."Lot No.", 'The lot follow-scan must retain its own lot.');
            Assert.AreEqual(3, InformationItem.Inventory, 'The actual lot SKU balance must be displayed.');
            Assert.IsTrue(InformationPage.ApplyInformationInput(ThirdScan, ErrorText), ErrorText);
            InformationPage.GetInformationState(TempInformation, InformationItem, InformationVariant, DisplayedScan, ActualLocation, InputType);
            Assert.AreEqual(ThirdItem."No.", InformationItem."No.", 'A standard follow-scan must replace the tracked article.');
            Assert.AreEqual('', InformationVariant.Code, 'The standard follow-scan must clear the former variant.');
            Assert.AreEqual('', TempInformation."Lot No.", 'The standard follow-scan must clear the former lot.');
            Assert.IsFalse(InformationPage.ApplyInformationInput('UNKNOWN-AB50655', ErrorText), 'An unknown follow-scan must fail.');
            InformationPage.GetInformationState(TempInformation, InformationItem, InformationVariant, DisplayedScan, ActualLocation, InputType);
            Assert.AreEqual('', InformationItem."No.", 'An invalid follow-scan must clear the displayed article.');
        end;
        if Scenario in [Scenario::ProjectValid, Scenario::ProjectInvalid, Scenario::ProjectRejected, Scenario::ProjectTrackingInvalid, Scenario::SerialReference] then begin
            TempInformation."Item No." := Item."No.";
            TempInformation."Variant Code" := ItemVariant.Code;
            TempInformation."Location Code" := SelectedLocation;
            if Scenario = Scenario::ProjectTrackingInvalid then
                TempInformation."Serial No." := 'MISSING-SERIAL-50655';
            StateAssert.ArmInformationProject(TempInformation, Scenario <> Scenario::ProjectInvalid, Scenario <> Scenario::ProjectRejected);
            Assert.IsTrue(BindSubscription(StateAssert), 'The information project observer must bind.');
        end;
        ActualSuccess := InformationPage.ApplyInformationInput(AttemptInput, ErrorText);
        if Scenario in [Scenario::ProjectValid, Scenario::ProjectInvalid, Scenario::ProjectRejected, Scenario::ProjectTrackingInvalid, Scenario::SerialReference] then begin
            if Scenario = Scenario::SerialReference then
                StateAssert.AssertInformationProjectNotCalled()
            else
                StateAssert.AssertInformationProjectCalled();
            Assert.IsTrue(UnbindSubscription(StateAssert), 'The information project observer must unbind.');
        end;
        Assert.AreEqual(ExpectedSuccess, ActualSuccess, StrSubstNo(InformationRegressionErr, Format(Scenario), ErrorText));
        InformationPage.GetInformationState(TempInformation, InformationItem, InformationVariant, DisplayedScan, ActualLocation, InputType);
        Assert.AreEqual(SelectedLocation, ActualLocation, 'Item input must not silently change the location context.');
        if ExpectedSuccess then begin
            Assert.AreEqual(InputType::EAN, InputType, 'Successful information must remain an article input, not quantity or document input.');
            Assert.AreEqual(Item."No.", InformationItem."No.", 'The actual page must display the resolved item.');
            Assert.AreEqual(ItemVariant.Code, InformationVariant.Code, 'The actual page must display only the resolved variant.');
            Assert.AreEqual(SerialNo, TempInformation."Serial No.", 'The actual page must display only the resolved serial.');
            Assert.AreEqual(LotNo, TempInformation."Lot No.", 'The actual page must display only the resolved lot.');
            Assert.AreEqual(ExpectedQuantity, InformationItem.Inventory, 'The actual page must display the exact SKU balance, not identity-only stock.');
            Assert.AreEqual(AttemptInput, Format(DisplayedScan), 'The complete successful input must be preserved.');
            Assert.AreEqual(ItemVariant.Code, InformationItem.GetRangeMin("Variant Filter"), 'Blank standard variants must be filtered explicitly.');
            if SelectedLocation = '' then
                Assert.AreEqual('', InformationItem.GetFilter("Location Filter"), 'No selected location must mean all locations.');
        end else begin
            Assert.IsTrue(ErrorText <> '', 'Rejected information must provide an actionable error.');
            Assert.AreEqual(InputType::Error, InputType, 'Rejected information must not remain a successful input type.');
            Assert.AreEqual('', InformationItem."No.", 'Rejected information must clear the old article.');
            Assert.AreEqual('', InformationVariant.Code, 'Rejected information must clear the old variant.');
            Assert.AreEqual('', TempInformation."Serial No.", 'Rejected information must clear the old serial.');
            Assert.AreEqual('', TempInformation."Lot No.", 'Rejected information must clear the old lot.');
            Assert.AreEqual('', DisplayedScan, 'Rejected information must clear the old scan.');
        end;
        Assert.AreEqual(BeforeState, StateAssert.CaptureInformationState(Item."No."), 'Information must not insert, modify or delete business data.');
        if SecondBeforeState <> '' then
            Assert.AreEqual(SecondBeforeState, StateAssert.CaptureInformationState(SecondItem."No."), 'Follow-scans must not change the second item state.');
        if ThirdBeforeState <> '' then
            Assert.AreEqual(ThirdBeforeState, StateAssert.CaptureInformationState(ThirdItem."No."), 'Follow-scans must not change the standard item state.');
    end;

    local procedure CreateInformationVendorReference(Item: Record Item; ItemVariant: Record "Item Variant"; ReferenceNo: Code[50])
    var
        ItemReference: Record "Item Reference";
        Vendor: Record Vendor;
        LibraryPurchase: Codeunit "Library - Purchase";
    begin
        LibraryPurchase.CreateVendor(Vendor);
        ItemReference.Init();
        ItemReference.Validate("Item No.", Item."No.");
        ItemReference.Validate("Variant Code", ItemVariant.Code);
        ItemReference.Validate("Unit of Measure", Item."Base Unit of Measure");
        ItemReference.Validate("Reference Type", ItemReference."Reference Type"::Vendor);
        ItemReference.Validate("Reference Type No.", Vendor."No.");
        ItemReference.Validate("Reference No.", ReferenceNo);
        ItemReference.Insert(true);
    end;

    local procedure DeleteInformationBarcodeReference(Item: Record Item; ReferenceNo: Code[50])
    var
        ItemReference: Record "Item Reference";
    begin
        ItemReference.ReadIsolation(IsolationLevel::UpdLock);
        ItemReference.SetRange("Item No.", Item."No.");
        ItemReference.SetRange("Reference Type", ItemReference."Reference Type"::"Bar Code");
        ItemReference.SetRange("Reference No.", ReferenceNo);
        ItemReference.DeleteAll(false);
    end;

    local procedure CreateNumericInformationSerial(): Code[20]
    var
        IdentificationCard: Record "BET FN Identification Card";
        ItemEntry: Record "Item Ledger Entry";
        CandidateNo: Code[20];
        Attempt: Integer;
    begin
        for Attempt := 1 to 10 do begin
            CandidateNo := '1' + CopyStr(DelChr(Format(CreateGuid()), '=', '{}-ABCDEFabcdef'), 1, 3) + '1';
            if not IdentificationCard.Get(CandidateNo) then begin
                ItemEntry.SetRange("Serial No.", CandidateNo);
                if ItemEntry.IsEmpty() then
                    exit(CandidateNo);
            end;
        end;
        Error(NumericSerialErr);
    end;

    procedure VerifyInformationBins(WithOutboundQuantities: Boolean)
    var
        Item: Record Item;
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        SizeRunsAssigned: Record "BET FN Size Runs Assigned";
        WarehouseEntry: Record "Warehouse Entry";
        ItemVariant: Record "Item Variant";
        OtherItem: Record Item;
        OtherVariant: Record "Item Variant";
        Location: Record Location;
        OtherLocation: Record Location;
        TransitLocation: Record Location;
        Bin: Record Bin;
        OtherBin: Record Bin;
        BinContent: Record "Bin Content";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
        MovementUnitOfMeasure: Record "Item Unit of Measure";
        TransferUnitOfMeasure: Record "Item Unit of Measure";
        AlternateVariant: Record "Item Variant";
        LibraryInventory: Codeunit "Library - Inventory";
        StateAssert: Codeunit MDETrackingBoundaryAssert;
        CalcWhseKeydata: Codeunit "BET FN Calc Whse Keydata Mgt";
        InformationPage: Page "BET FN MDE SKU Information";
        AdjustmentBinCode: Code[20];
        ExpectedLegacyQuantity: Decimal;
        BeforeState: Text;
        ErrorText: Text;
    begin
        MDEFixtureLib.CreateScanItemFN(Item, ItemVariant, false, false, not WithOutboundQuantities);
        MDEFixtureLib.CreateDirectedCorrectionLocationFN(Location, Bin);
        if WithOutboundQuantities then begin
            AdjustmentBinCode := Location."Adjustment Bin Code";
            Location.Validate("Directed Put-away and Pick", false);
            Location.Validate("Adjustment Bin Code", AdjustmentBinCode);
            Location.Modify(true);
            Assert.AreEqual(AdjustmentBinCode, Location."Adjustment Bin Code", 'The non-directed source location must retain its actual adjustment bin for warehouse registration.');
        end;
        MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, ItemVariant, Location, Bin, '', '', 6);
        MDEFixtureLib.CreateScanItemFN(OtherItem, OtherVariant, false, false, false);
        MDEFixtureLib.AddCorrectionWarehouseStockFN(OtherItem, OtherVariant, Location, Bin, '', '', 27);
        if WithOutboundQuantities then begin
            Assert.AreNotEqual('', ItemVariant.Code, 'The base-unit scenario must use a real Fashion variant.');
            Colour.Get(OtherVariant."BET FN Colour");
            InventoryScenarioLib.CreateAssignedColour(ColoursAssigned, Item, Colour);
            if not SizeRunsAssigned.Get(OtherVariant."BET FN Size Run", Item."No.") then begin
                SizeRunsAssigned.Init();
                SizeRunsAssigned."Item No." := Item."No.";
                SizeRunsAssigned."Size Run" := OtherVariant."BET FN Size Run";
                SizeRunsAssigned.Insert(true);
            end;
            InventoryScenarioLib.CreateItemVariantFN(AlternateVariant, Item."No.", OtherVariant."BET FN Colour", OtherVariant."BET FN Size Run", OtherVariant."BET FN Size");
            Assert.AreNotEqual('', AlternateVariant.Code, 'The alternate warehouse variant must have a real nonblank variant code.');
            Assert.AreNotEqual(ItemVariant.Code, AlternateVariant.Code, 'The alternate warehouse variant must differ from the displayed Fashion variant.');
            Assert.AreNotEqual('', AlternateVariant."BET FN Colour", 'The alternate warehouse variant requires a valid Fashion colour.');
            Assert.AreNotEqual('', AlternateVariant."BET FN Size Run", 'The alternate warehouse variant requires a valid Fashion size run.');
            Assert.AreNotEqual('', AlternateVariant."BET FN Size", 'The alternate warehouse variant requires a valid Fashion size.');
            MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, AlternateVariant, Location, Bin, '', '', 19);
        end else
            Assert.AreEqual('', ItemVariant.Code, 'The standard-item scenario must retain an exact blank variant.');
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetRange("Location Code", Location.Code);
        WarehouseEntry.SetRange("Zone Code", Bin."Zone Code");
        WarehouseEntry.SetRange("Bin Code", Bin.Code);
        WarehouseEntry.SetRange("Variant Code", ItemVariant.Code);
        WarehouseEntry.CalcSums("Qty. (Base)");
        Assert.AreEqual(6, WarehouseEntry."Qty. (Base)", 'The registered fixture must retain six base units for the exact displayed SKU.');
        if WithOutboundQuantities then begin
            WarehouseEntry.SetRange("Variant Code", AlternateVariant.Code);
            WarehouseEntry.CalcSums("Qty. (Base)");
            Assert.AreEqual(19, WarehouseEntry."Qty. (Base)", 'The registered fixture must retain nineteen base units with the alternate Fashion variant.');
        end;
        MDEFixtureLib.CreateDirectedCorrectionLocationFN(OtherLocation, OtherBin);
        if WithOutboundQuantities then begin
            AdjustmentBinCode := OtherLocation."Adjustment Bin Code";
            OtherLocation.Validate("Directed Put-away and Pick", false);
            OtherLocation.Validate("Adjustment Bin Code", AdjustmentBinCode);
            OtherLocation.Modify(true);
            Assert.AreEqual(AdjustmentBinCode, OtherLocation."Adjustment Bin Code", 'The non-directed destination location must retain its actual adjustment bin for warehouse registration.');
        end;
        MDEFixtureLib.AddCorrectionWarehouseStockFN(Item, ItemVariant, OtherLocation, OtherBin, '', '', 9);
        BinContent.SetRange("Item No.", Item."No.");
        BinContent.SetRange("Variant Code", ItemVariant.Code);
        BinContent.SetRange("Location Code", Location.Code);
        BinContent.SetRange("Bin Code", Bin.Code);
        Assert.IsTrue(BinContent.FindFirst(), 'The actual warehouse registration must create real bin content.');
        InformationExpectedItem := Item."No.";
        InformationExpectedBin := Bin.Code;
        InformationExpectedLocation := Location.Code;
        InformationOtherLocation := OtherLocation.Code;
        InformationBinScope := InformationBinScope::SelectedLocation;
        InformationExpectedBinQuantity := 6;
        InformationBinCalls := 0;
        if WithOutboundQuantities then begin
            LibraryInventory.CreateItemUnitOfMeasureCode(MovementUnitOfMeasure, Item."No.", 2);
            LibraryInventory.CreateItemUnitOfMeasureCode(TransferUnitOfMeasure, Item."No.", 3);
            WarehouseActivityHeader.Init();
            WarehouseActivityHeader.Validate(Type, WarehouseActivityHeader.Type::Movement);
            WarehouseActivityHeader.Validate("Location Code", Location.Code);
            WarehouseActivityHeader.Insert(true);
            WarehouseActivityLine.Init();
            WarehouseActivityLine."Activity Type" := WarehouseActivityHeader.Type;
            WarehouseActivityLine."No." := WarehouseActivityHeader."No.";
            WarehouseActivityLine."Line No." := 1;
            WarehouseActivityLine.Validate("Location Code", Location.Code);
            WarehouseActivityLine.Validate("Action Type", WarehouseActivityLine."Action Type"::Take);
            WarehouseActivityLine.Validate("Item No.", Item."No.");
            WarehouseActivityLine.Validate("Variant Code", ItemVariant.Code);
            WarehouseActivityLine.Validate("Unit of Measure Code", MovementUnitOfMeasure.Code);
            WarehouseActivityLine.Validate("Zone Code", Bin."Zone Code");
            WarehouseActivityLine.Validate("Bin Code", Bin.Code);
            WarehouseActivityLine.Validate(Quantity, 1);
            WarehouseActivityLine.Insert(true);
            LibraryWarehouse.CreateLocation(TransitLocation);
            TransitLocation.Validate("Use As In-Transit", true);
            TransitLocation.Modify(true);
            LibraryInventory.CreateTransferHeader(TransferHeader, Location.Code, OtherLocation.Code, TransitLocation.Code);
            LibraryInventory.CreateTransferLine(TransferHeader, TransferLine, Item."No.", 1);
            TransferLine.Validate("Variant Code", ItemVariant.Code);
            TransferLine.Validate("Unit of Measure Code", TransferUnitOfMeasure.Code);
            TransferLine.Validate("Transfer-from Bin Code", Bin.Code);
            TransferLine.Validate(Quantity, 1);
            TransferLine.Modify(true);
            Assert.AreEqual(Location.Code, TransferLine."Transfer-from Code", 'The real transfer must originate from the displayed bin location.');
            Assert.AreEqual(ItemVariant.Code, TransferLine."Variant Code", 'The real transfer must retain the displayed Fashion variant.');
            Assert.AreEqual(Bin.Code, TransferLine."Transfer-from Bin Code", 'The real transfer must originate from the displayed bin.');
            Assert.AreEqual(2, WarehouseActivityLine."Qty. Outstanding (Base)", 'The real movement unit must convert one document unit into two base units.');
            Assert.AreEqual(3, TransferLine."Outstanding Qty. (Base)", 'The real transfer unit must convert one document unit into three base units.');
            InformationExpectedBinQuantity := 1;
        end;
        Assert.AreEqual(InformationExpectedBinQuantity, CalcWhseKeydata.CalcPhysicalInventoryForInformation(BinContent), 'The typed information calculation must use exact SKU/location/bin filters and base units.');
        ExpectedLegacyQuantity := 6 - WarehouseActivityLine."Qty. Outstanding";
        if WithOutboundQuantities then
            if TransferLine."BET FN Transfer From Zone Code" = Bin."Zone Code" then
                ExpectedLegacyQuantity -= TransferLine."Outstanding Quantity";
        Assert.AreEqual(ExpectedLegacyQuantity, CalcWhseKeydata.CalcPhysicalInventory(Item."No.", ItemVariant.Code, Location.Code, Bin."Zone Code", Bin.Code, false), 'The legacy calculation must retain its former Fashion-zone filter and document-unit contract.');
        Assert.IsTrue(InformationPage.ApplyInformationLocation(Location.Code, ErrorText), ErrorText);
        Assert.IsTrue(InformationPage.ApplyInformationInput(MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant), ErrorText), ErrorText);
        Commit();   // Commit the changes before capturing the state and running the information page
        BeforeState := StateAssert.CaptureInformationState(Item."No.");
        InformationPage.RunModal();
        Assert.AreEqual(1, InformationBinCalls, 'The actual information action must open the filtered bin page exactly once.');
        Assert.AreEqual(BeforeState, StateAssert.CaptureInformationState(Item."No."), 'Opening information bins must not change business state.');
        if not WithOutboundQuantities then begin
            Clear(InformationPage);
            InformationBinScope := InformationBinScope::AllLocations;
            Assert.IsTrue(InformationPage.ApplyInformationInput(MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant), ErrorText), ErrorText);
            Commit();   // Commit the changes before capturing the state and running the information page
            BeforeState := StateAssert.CaptureInformationState(Item."No.");
            InformationPage.RunModal();
            Assert.AreEqual(2, InformationBinCalls, 'The information action must also open without a selected location.');
            Assert.AreEqual(BeforeState, StateAssert.CaptureInformationState(Item."No."), 'The cross-location bin action must remain read-only.');
        end;
    end;

    procedure AssertInformationPage(var InformationPage: TestPage "BET FN MDE SKU Information")
    begin
        Assert.AreEqual(InformationExpectedItem, InformationPage.ItemNo.Value(), 'The opened information page must show the actual fixture item.');
        InformationPage.ShowBinContent.Invoke();
    end;

    procedure AssertInformationBins(var BinContents: TestPage "BET FN MDE Bin Contents")
    var
        BinRows: Integer;
    begin
        InformationBinCalls += 1;
        Assert.IsTrue(BinContents.First(), 'The information action must expose the registered bin.');
        repeat
            BinRows += 1;
            Assert.AreEqual(InformationExpectedBin, BinContents."Bin Code".Value(), 'The actual action must exclude other locations and bins.');
            if InformationBinScope = InformationBinScope::SelectedLocation then begin
                Assert.AreEqual(InformationExpectedLocation, BinContents.InformationLocationCode.Value(), 'A selected location must remain an exact page filter.');
                Assert.AreEqual(InformationExpectedBinQuantity, BinContents.InformationPhysicalInventory.AsDecimal(), 'The actual bin page must display the base-unit balance.');
            end else
                if BinContents.InformationLocationCode.Value() = InformationExpectedLocation then
                    Assert.AreEqual(6, BinContents.InformationPhysicalInventory.AsDecimal(), 'The first location must display only its blank-variant base inventory.')
                else begin
                    Assert.AreEqual(InformationOtherLocation, BinContents.InformationLocationCode.Value(), 'An unrestricted action must expose only the two actual item locations.');
                    Assert.AreEqual(9, BinContents.InformationPhysicalInventory.AsDecimal(), 'The other location must retain its independent bin quantity.');
                end;
        until not BinContents.Next();
        if InformationBinScope = InformationBinScope::SelectedLocation then
            Assert.AreEqual(1, BinRows, 'Exact SKU filtering must expose only the selected item, variant and location.')
        else
            Assert.AreEqual(2, BinRows, 'Without a location filter both locations, but not the other variant, must remain visible.');
    end;

    procedure VerifyAdditionalPicking(Scenario: Text; StandardItem: Boolean)
    var
        UnknownScenarioErr: Label 'Picking scenario %1 is not supported.', Comment = '%1 = scenario';
    begin
        if not (Scenario in ['rollback', 'transfer-rollback', 'partial-lot', 'source-lines', 'preassigned', 'conflicting-place', 'long-reference']) then
            Error(UnknownScenarioErr, Scenario);
        PickingScenario := Scenario;
        VerifyPicking(Enum::"BET FN MDE Process Type"::Picking, false, Scenario <> 'long-reference', Scenario = 'long-reference', StandardItem);
    end;

    internal procedure VerifyAdditionalMultiPicking(Scenario: Text; StandardItem: Boolean)
    var
        UnknownScenarioErr: Label 'MultiPicking scenario %1 is not supported.', Comment = '%1 = scenario';
    begin
        if not (Scenario in ['long-reference', 'wrong-container', 'changed-quantity', 'multi-rollback', 'source-lines']) then
            Error(UnknownScenarioErr, Scenario);
        PickingScenario := Scenario;
        VerifyPicking(Enum::"BET FN MDE Process Type"::"Multi Picking", false, Scenario <> 'long-reference', Scenario = 'long-reference', StandardItem);
    end;

    internal procedure VerifyAdditionalOneItemPicking(Scenario: Text; StandardItem: Boolean)
    var
        UnknownScenarioErr: Label 'OneItemPicking scenario %1 is not supported.', Comment = '%1 = scenario';
    begin
        if not (Scenario in ['long-reference', 'one-rollback', 'partial-lot', 'source-lines', 'missing-container', 'wrong-one-container']) then
            Error(UnknownScenarioErr, Scenario);
        PickingScenario := Scenario;
        VerifyPicking(Enum::"BET FN MDE Process Type"::"One Item Picking", false, Scenario <> 'long-reference', Scenario = 'long-reference', StandardItem);
    end;

    procedure VerifyPicking(ProcessType: Enum "BET FN MDE Process Type"; SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; StandardItem: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        WarehouseJournalTemplate: Record "Warehouse Journal Template";
        WarehouseJournalBatch: Record "Warehouse Journal Batch";
        SourceBin: Record Bin;
        PickBin: Record Bin;
        BinContent: Record "Bin Content";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseActivityHeader: Record "Warehouse Activity Header";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        ActivityLineToModify: Record "Warehouse Activity Line";
        AdditionalSalesLine: Record "Sales Line";
        ItemReference: Record "Item Reference";
        PickingCarriageHeader: Record "BET FN Picking Carriage Header";
        WrongPickingCarriageHeader: Record "BET FN Picking Carriage Header";
        PickingCarriageLine: Record "BET FN Picking Carriage Line";
        WrongPickingCarriageLine: Record "BET FN Picking Carriage Line";
        TransferLine: Record "Transfer Line";
        TempFixture: Record "BET FN MDE Process" temporary;
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        WarehouseHelperLib: Codeunit WarehouseHelper;
        SalesScenarioLib: Codeunit SalesScenario;
        LibrarySales: Codeunit "Library - Sales";
        MDEScenarioLib: Codeunit MDEScenario;
        WhseJournalRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        PickMgt: Codeunit "BET FN MDE Pick Whse Mgt";
        MultiPickMgt: Codeunit "BET FN MDE Multi Pick Whse Mgt";
        OneItemPickMgt: Codeunit "BET FN MDE One ItemPickWhseMgt";
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        PackageNo: Code[20];
        ItemScanValue: Code[50];
        ScanValue: Text[50];
        ErrorText: Text;
        Scenario: Text;
        StateBeforeFailure: Text;
        ScannedQuantity: Decimal;
        QuantityToScan: Decimal;
    begin
        Scenario := PickingScenario;
        Clear(PickingScenario);
        MDEFixtureLib.CreateReceiptFixtureFN(Item, ItemVariant, WarehouseReceiptHeader, TempFixture, SerialTracking, LotTracking, ScanReference, true, StandardItem, ItemScanValue);
        if not SerialTracking and not LotTracking and not ScanReference then
            TempFixture.GTIN := ItemScanValue;
        if Scenario = 'long-reference' then begin
            WarehouseSetup.ReadIsolation(IsolationLevel::UpdLock);
            WarehouseSetup.Get();
            WarehouseSetup."Main ScanPage enable Ident No." := false;
            WarehouseSetup."Main ScanPage enable Ref. No." := false;
            WarehouseSetup.Modify(true);
            ItemReference.SetRange("Item No.", Item."No.");
            ItemReference.SetRange("Variant Code", ItemVariant.Code);
            ItemReference.SetRange("Reference No.", ItemScanValue);
            ItemReference.FindFirst();
            ItemReference."Reference No." := CopyStr('REF' + DelChr(Format(CreateGuid()) + Format(CreateGuid()), '=', '{}-'), 1, 50);
            ItemReference.Insert(true);
            ItemScanValue := ItemReference."Reference No.";
            Assert.AreEqual(50, StrLen(ItemScanValue), 'The picking scan must reach the real resolver with all fifty characters.');
        end;
        Location.Get(CopyStr(TempFixture."Location Code", 1, MaxStrLen(Location.Code)));
        SourceBin.Get(Location.Code, Location."Receipt Bin Code");
        PickBin := MDEScenarioLib.CreatePickingBin(Location.Code);
        WarehouseSetup.Get();
        WarehouseJournalTemplate.Get(WarehouseSetup."MDE Whse. J. Template");
        WarehouseJournalBatch.Get(WarehouseJournalTemplate.Name, WarehouseSetup."MDE Whse. J. Batch Name", Location.Code);
        WarehouseJournalLine.Init();
        WarehouseJournalLine."Line No." := 10001;
        WarehouseJournalLine.Validate("Journal Template Name", WarehouseJournalTemplate.Name);
        WarehouseJournalLine.Validate("Location Code", Location.Code);
        WarehouseJournalLine.Validate("Journal Batch Name", WarehouseJournalBatch.Name);
        WarehouseJournalLine."Source Code" := WarehouseJournalTemplate."Source Code";
        WarehouseJournalLine."Registering No. Series" := WarehouseJournalBatch."Registering No. Series";
        WarehouseJournalLine."Registering Date" := WorkDate();
        WarehouseJournalLine.Validate("Entry Type", WarehouseJournalLine."Entry Type"::Movement);
        WarehouseJournalLine.Validate("Item No.", Item."No.");
        WarehouseJournalLine.Validate("Variant Code", ItemVariant.Code);
        if ItemVariant.Code <> '' then begin
            WarehouseJournalLine."BET FN Size Run" := ItemVariant."BET FN Size Run";
            WarehouseJournalLine."BET FN Size" := ItemVariant."BET FN Size";
            WarehouseJournalLine."BET FN Colour" := ItemVariant."BET FN Colour";
            WarehouseJournalLine.Validate("BET FN Size Run");
            WarehouseJournalLine.Validate("BET FN Size");
            WarehouseJournalLine.Validate("BET FN Colour");
        end;
        WarehouseJournalLine.Validate("From Zone Code", SourceBin."Zone Code");
        WarehouseJournalLine.Validate("From Bin Code", SourceBin.Code);
        WarehouseJournalLine.Validate("To Zone Code", PickBin."Zone Code");
        WarehouseJournalLine.Validate("To Bin Code", PickBin.Code);
        WarehouseJournalLine.Validate(Quantity, TempFixture.Quantity);
        WarehouseJournalLine."Serial No." := TempFixture."Serial No.";
        WarehouseJournalLine."Lot No." := TempFixture."Lot No.";
        WarehouseJournalLine.Insert(true);
        WhseJournalRegisterLine.Run(WarehouseJournalLine);
        WarehouseJournalLine.Delete(true);
        Assert.IsTrue(BinContent.Get(Location.Code, PickBin.Code, Item."No.", ItemVariant.Code, Item."Base Unit of Measure"), 'The picking fixture must create real bin content for the prepared item and variant.');
        BinContent.CalcFields(Quantity);
        Assert.AreEqual(TempFixture.Quantity, BinContent.Quantity, 'The picking fixture must move the complete prepared quantity to the pick bin before scanning.');

        WarehouseHelperLib.SetupMDESingleOrderPickingLimits();
        if Scenario = 'transfer-rollback' then
            WarehouseShipmentHeader := CreatePickingTransferShipment(Item, ItemVariant, Location.Code, TempFixture.Quantity, TransferLine)
        else begin
            SalesScenarioLib.CreateSingleLineSalesOrder(SalesHeader, Location.Code, false, '');
            SalesLine.ReadIsolation(IsolationLevel::UpdLock);
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.FindFirst();
            SalesLine.Validate("No.", Item."No.");
            SalesLine.Validate("Variant Code", ItemVariant.Code);
            SalesLine.Validate(Quantity, TempFixture.Quantity);
            SalesLine.Modify(true);
            if Scenario = 'source-lines' then begin
                SalesLine.Validate(Quantity, 1);
                SalesLine.Modify(true);
                AdditionalSalesLine := SalesLine;
                AdditionalSalesLine."Line No." := 20001;
                AdditionalSalesLine.Validate(Quantity, TempFixture.Quantity - 1);
                AdditionalSalesLine.Insert(true);
            end;
            LibrarySales.ReleaseSalesDocument(SalesHeader);
            WarehouseShipmentHeader := SalesScenarioLib.AllocateSalesOrder(SalesHeader);
        end;
        WarehouseActivityHeader := MDEScenarioLib.CreatePickingDoc(WarehouseShipmentHeader);
        Assert.AreNotEqual('', WarehouseActivityHeader."No.", 'The fixture must create a real pick from its warehouse shipment.');
        WarehouseActivityLine.ReadIsolation(IsolationLevel::UpdLock);
        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
        WarehouseActivityLine.SetRange("Item No.", Item."No.");
        WarehouseActivityLine.SetRange("Variant Code", ItemVariant.Code);
        Assert.IsTrue(WarehouseActivityLine.FindSet(), 'The fixture must contain real Take and Place lines before scanning.');
        repeat
            ActivityLineToModify := WarehouseActivityLine;
            ActivityLineToModify."Serial No." := '';
            ActivityLineToModify."Lot No." := '';
            if Scenario = 'preassigned' then
                ActivityLineToModify.Validate("Lot No.", TempFixture."Lot No.");
            if Scenario = 'conflicting-place' then
                if ActivityLineToModify."Action Type" = ActivityLineToModify."Action Type"::Place then
                    ActivityLineToModify."Lot No." := 'CONFLICT1';
            ActivityLineToModify.Validate("Qty. to Handle", 0);
            ActivityLineToModify.Modify(true);
        until WarehouseActivityLine.Next() = 0;
        if Scenario = 'transfer-rollback' then
            CreateIncomingPickingTransferTracking(TransferLine, TempFixture."Lot No.", 2);
        TempFixture."Source Document No." := WarehouseShipmentHeader."No.";
        BoundaryAssert.Initialize(TempFixture, Database::"Warehouse Activity Line");

        if ProcessType = ProcessType::Picking then begin
            WarehouseHelperLib.InitiMDESingleOrderPickingProcess(WarehouseActivityHeader, WarehouseActivityLine, TempMDEProcess);
            PackageNo := CopyStr('PKG' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, 19) + '1';
            Commit();
            WarehouseHelperLib.ScanValueSingleOrderPicking(TempMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, PackageNo, true);
        end else begin
            PickingCarriageHeader."No." := CopyStr('T' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, 9) + '1';
            PickingCarriageHeader.Validate("Location Code", Location.Code);
            if ProcessType = ProcessType::"One Item Picking" then
                WarehouseActivityHeader."BET FN Picking Type" := WarehouseActivityHeader."BET FN Picking Type"::"One Item Order"
            else
                WarehouseActivityHeader."BET FN Picking Type" := WarehouseActivityHeader."BET FN Picking Type"::"Multi Order";
            WarehouseActivityHeader.Modify(true);
            PickingCarriageHeader.Insert(true);
            PickingCarriageLine."Document No." := PickingCarriageHeader."No.";
            PickingCarriageLine."Line No." := 1;
            PickingCarriageLine.Validate(Barcode, CopyStr('C' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(TempMDEProcess."Container No.") - 1) + '1');
            PickingCarriageLine.Validate("Container No.", PickingCarriageLine.Barcode);
            PickingCarriageLine.Insert(true);
            if ProcessType = ProcessType::"One Item Picking" then begin
                PickingCarriageHeader.Validate(Type, PickingCarriageHeader.Type::"One Item Order");
                PickingCarriageHeader.Modify(true);
            end;
            if ProcessType = ProcessType::"Multi Picking" then
                MultiPickMgt.InitMDEProcessFromMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader)
            else begin
                Assert.IsTrue(OneItemPickMgt.InitMDEProcessFromOneItemPicking(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ErrorText), ErrorText);
                Assert.AreEqual('', TempMDEProcess."Container No.", 'OneItemPicking must require a fresh container confirmation after initialization.');
                if Scenario = 'missing-container' then begin
                    StateBeforeFailure := BoundaryAssert.CapturePickingState(Item."No.");
                    ScanValue := TempMDEProcess."Next Bin Code For Pick";
                    Commit();
                    Assert.IsFalse(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), 'A bin scan must fail before confirming the one-item container.');
                    Assert.AreNotEqual('', ErrorText, 'Missing container confirmation must report a contextual error.');
                    ScanValue := ItemScanValue;
                    Assert.IsFalse(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), 'An item scan must not bypass the missing container confirmation.');
                    Assert.AreNotEqual('', ErrorText, 'An item scan without container confirmation must report an error.');
                    Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'Missing container confirmation must not change any package, tracking, activity or warehouse data.');
                    Assert.AreEqual('', TempMDEProcess."Container No.", 'Neither the bin nor item scan may implicitly confirm the container.');
                    Assert.AreEqual('', TempMDEProcess."Item No.", 'Rejected scans must not leave an active item identity.');
                end;
                if Scenario = 'wrong-one-container' then begin
                    WrongPickingCarriageHeader."No." := CopyStr('T' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, 9) + '1';
                    WrongPickingCarriageHeader.Validate("Location Code", Location.Code);
                    WrongPickingCarriageHeader.Insert(true);
                    WrongPickingCarriageLine."Document No." := WrongPickingCarriageHeader."No.";
                    WrongPickingCarriageLine."Line No." := 1;
                    WrongPickingCarriageLine.Validate(Barcode, CopyStr('C' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(TempMDEProcess."Container No.") - 1) + '1');
                    WrongPickingCarriageLine.Validate("Container No.", WrongPickingCarriageLine.Barcode);
                    WrongPickingCarriageLine.Insert(true);
                    WrongPickingCarriageHeader.Validate(Type, WrongPickingCarriageHeader.Type::"One Item Order");
                    WrongPickingCarriageHeader.Modify(true);
                    ScanValue := WrongPickingCarriageLine.Barcode;
                    Commit();
                    StateBeforeFailure := BoundaryAssert.CapturePickingState(Item."No.");
                    Assert.IsFalse(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), 'A real container assigned to another one-item trolley must not be accepted.');
                    Assert.AreNotEqual('', ErrorText, 'The wrong trolley container must report a contextual error.');
                    Assert.AreEqual('', TempMDEProcess."Container No.", 'A rejected trolley container must not remain confirmed.');
                    Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'A wrong container scan must not write any package, tracking, activity or warehouse data.');
                end;
                ScanValue := PickingCarriageLine.Barcode;
                Commit();
                Assert.IsTrue(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), ErrorText);
            end;
        end;
        Assert.AreEqual(ProcessType, TempMDEProcess."Process Type", 'The fixture must dispatch through the intended picking process.');
        if Scenario = 'wrong-container' then begin
            WrongPickingCarriageLine := PickingCarriageLine;
            WrongPickingCarriageLine."Line No." := PickingCarriageLine."Line No." + 1;
            WrongPickingCarriageLine.Validate(Barcode, CopyStr('C' + DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(TempMDEProcess."Container No.") - 1) + '1');
            WrongPickingCarriageLine.Validate("Container No.", WrongPickingCarriageLine.Barcode);
            WrongPickingCarriageLine.Insert(true);
        end;
        BindSubscription(BoundaryAssert);
        ScannedQuantity := 0;
        repeat
            ScanValue := TempMDEProcess."Next Bin Code For Pick";
            Commit();   // Commit after setting ScanValue to the next bin code for pick
            case ProcessType of
                ProcessType::Picking:
                    BoundaryAssert.AssertScanResult(PickMgt.HandleScanFieldValidatePickWhseActivity(TempMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanValue, ErrorText), ErrorText);
                ProcessType::"Multi Picking":
                    BoundaryAssert.AssertScanResult(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), ErrorText);
                ProcessType::"One Item Picking":
                    BoundaryAssert.AssertScanResult(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), ErrorText);
            end;
            QuantityToScan := 1;
            if Scenario = 'partial-lot' then
                if ScannedQuantity = 0 then
                    QuantityToScan := 2;
            TempMDEProcess.Quantity := QuantityToScan;
            ScanValue := ItemScanValue;
            Commit();   // Commit after setting ScanValue to the item scan value
            if ScannedQuantity = 0 then
                if Scenario in ['rollback', 'transfer-rollback', 'conflicting-place', 'one-rollback'] then begin
                    if Scenario in ['rollback', 'one-rollback'] then
                        BoundaryAssert.ArmPickingRollback();
                    if Scenario = 'transfer-rollback' then
                        BoundaryAssert.ArmTransferPickingRollback(TransferLine);
                    StateBeforeFailure := BoundaryAssert.CapturePickingState(Item."No.");
                    if ProcessType = ProcessType::"One Item Picking" then
                        Assert.IsFalse(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), 'The deliberately failing one-item scan must report failure.')
                    else
                        Assert.IsFalse(PickMgt.HandleScanFieldValidatePickWhseActivity(TempMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanValue, ErrorText), 'The deliberately failing picking scan must report failure.');
                    if Scenario in ['rollback', 'transfer-rollback', 'one-rollback'] then
                        BoundaryAssert.AssertPickingFailure(ErrorText)
                    else
                        Assert.AreNotEqual('', ErrorText, 'Conflicting Place tracking must report a contextual allocation error.');
                    Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'Failed picking must roll back package, source tracking, activity and warehouse writes together.');
                    Assert.AreEqual('', TempMDEProcess."Serial No.", 'A failed scan must not retain an active serial identity.');
                    Assert.AreEqual('', TempMDEProcess."Lot No.", 'A failed scan must not retain an active lot identity.');
                    Assert.IsFalse(TempMDEProcess."Ready to Post", 'A failed scan must not leave the process ready to post.');
                    if ProcessType = ProcessType::"One Item Picking" then
                        Assert.AreEqual(PickingCarriageLine.Barcode, TempMDEProcess."Container No.", 'A failed item registration must preserve the confirmed one-item container for a fresh identity retry.');
                    if Scenario = 'conflicting-place' then begin
                        WarehouseActivityLine.Reset();
                        WarehouseActivityLine.ReadIsolation(IsolationLevel::UpdLock);
                        WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
                        WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
                        WarehouseActivityLine.SetRange("Action Type", WarehouseActivityLine."Action Type"::Place);
                        WarehouseActivityLine.SetRange("Lot No.", 'CONFLICT1');
                        if WarehouseActivityLine.FindSet() then
                            repeat
                                ActivityLineToModify := WarehouseActivityLine;
                                ActivityLineToModify."Lot No." := '';
                                ActivityLineToModify.Modify(true);
                            until WarehouseActivityLine.Next() = 0;
                    end;
                    Commit();
                end;
            case ProcessType of
                ProcessType::Picking:
                    BoundaryAssert.AssertScanResult(PickMgt.HandleScanFieldValidatePickWhseActivity(TempMDEProcess, WarehouseActivityHeader, WarehouseActivityLine, ScanValue, ErrorText), ErrorText);
                ProcessType::"Multi Picking":
                    begin
                        StateBeforeFailure := BoundaryAssert.CapturePickingState(Item."No.");
                        BoundaryAssert.AssertScanResult(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), ErrorText);
                        Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'The item scan must not write package, source tracking, activity or warehouse data before the container scan.');
                        Assert.AreEqual(Item."No.", TempMDEProcess."Item No.", 'MultiPicking must retain the resolved item until the container scan.');
                        Assert.AreEqual(TempFixture."Serial No.", TempMDEProcess."Serial No.", 'MultiPicking must retain the full pending serial identity.');
                        Assert.AreEqual(TempFixture."Lot No.", TempMDEProcess."Lot No.", 'MultiPicking must retain the full pending lot identity.');
                        Assert.IsFalse(TempMDEProcess."Ready to Post", 'The item scan alone must not make MultiPicking ready to register.');
                        if ScannedQuantity = 0 then
                            if Scenario in ['wrong-container', 'changed-quantity', 'multi-rollback'] then begin
                                ScanValue := PickingCarriageLine.Barcode;
                                if Scenario = 'wrong-container' then
                                    ScanValue := WrongPickingCarriageLine.Barcode;
                                if Scenario = 'changed-quantity' then
                                    TempMDEProcess.Quantity := QuantityToScan + 1;
                                if Scenario = 'multi-rollback' then
                                    BoundaryAssert.ArmPickingRollback();
                                Commit();
                                Assert.IsFalse(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), 'A wrong container, changed quantity or injected registration failure must reject the pending MultiPicking scan.');
                                Assert.AreNotEqual('', ErrorText, 'A rejected MultiPicking scan must report a contextual error.');
                                if Scenario = 'multi-rollback' then
                                    BoundaryAssert.AssertPickingFailure(ErrorText);
                                Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'A rejected container scan must leave all package, tracking, activity and warehouse data unchanged.');
                                Assert.AreEqual('', TempMDEProcess."Item No.", 'A rejected MultiPicking scan must discard the pending item.');
                                Assert.AreEqual('', TempMDEProcess."Serial No.", 'A rejected MultiPicking scan must discard the pending serial.');
                                Assert.AreEqual('', TempMDEProcess."Lot No.", 'A rejected MultiPicking scan must discard the pending lot.');
                                Assert.IsFalse(TempMDEProcess."Ready to Post", 'A rejected MultiPicking scan must not leave the process ready to register.');
                                TempMDEProcess.Quantity := QuantityToScan;
                                ScanValue := PickingCarriageLine.Barcode;
                                Commit();
                                Assert.IsFalse(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), 'After rejection the correct container must not reuse a discarded identity.');
                                Assert.AreEqual(StateBeforeFailure, BoundaryAssert.CapturePickingState(Item."No."), 'Retrying only the container must not register the discarded identity.');
                                ScanValue := ItemScanValue;
                                Commit();
                                BoundaryAssert.AssertScanResult(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), ErrorText);
                            end;
                        ScanValue := PickingCarriageLine.Barcode;
                        Commit();
                        BoundaryAssert.AssertScanResult(MultiPickMgt.HandleScanFieldValidatePickMultiOrder(TempMDEProcess, PickingCarriageHeader, WarehouseActivityHeader, ScanValue, ErrorText), ErrorText);
                    end;
                ProcessType::"One Item Picking":
                    BoundaryAssert.AssertScanResult(OneItemPickMgt.HandleScanFieldValidatePickingWhseActivity(TempMDEProcess, WarehouseActivityHeader, PickingCarriageHeader, ScanValue, ErrorText), ErrorText);
            end;
            ScannedQuantity += QuantityToScan;
            BoundaryAssert.AssertPickingProgress(ScannedQuantity);
            if ProcessType = ProcessType::"One Item Picking" then
                Assert.AreEqual(PickingCarriageLine.Barcode, TempMDEProcess."Container No.", 'The once-confirmed one-item container must remain confirmed across successful scan cycles, including completion.');
            if ProcessType in [ProcessType::Picking, ProcessType::"Multi Picking", ProcessType::"One Item Picking"] then begin
                Assert.AreEqual('', TempMDEProcess."Serial No.", 'Successful picking must clear the active serial identity.');
                Assert.AreEqual('', TempMDEProcess."Lot No.", 'Successful picking must clear the active lot identity.');
                WarehouseActivityLine.Reset();
                WarehouseActivityLine.SetRange("Activity Type", WarehouseActivityHeader.Type);
                WarehouseActivityLine.SetRange("No.", WarehouseActivityHeader."No.");
                WarehouseActivityLine.SetFilter("Qty. Outstanding (Base)", '>0');
                if WarehouseActivityLine.FindSet() then
                    repeat
                        Assert.AreEqual(0, WarehouseActivityLine."Qty. to Handle (Base)", 'The unregistered remainder must never retain handling quantity.');
                        if Scenario <> 'preassigned' then begin
                            Assert.AreEqual('', WarehouseActivityLine."Serial No.", 'A newly split remainder must not inherit the scanned serial.');
                            Assert.AreEqual('', WarehouseActivityLine."Lot No.", 'A newly split remainder must not inherit the scanned lot.');
                        end;
                        if WarehouseActivityLine."Action Type" = WarehouseActivityLine."Action Type"::Take then
                            Assert.AreEqual(PickBin.Code, WarehouseActivityLine."Bin Code", 'The remaining Take quantity must retain a usable validated source bin.');
                    until WarehouseActivityLine.Next() = 0;
            end;
        until ScannedQuantity = TempFixture.Quantity;
        UnbindSubscription(BoundaryAssert);
        BoundaryAssert.AssertHandoffReached();
        Assert.IsTrue(TempMDEProcess."Picking Complete", 'The scanning workflow must complete the actual picking process.');
        if Scenario = 'transfer-rollback' then begin
            BoundaryAssert.AssertCompletedPickingTransfer(TransferLine);
            TransferLine.Get(TransferLine."Document No.", TransferLine."Line No.");
            Assert.AreEqual(0, TransferLine."Quantity Shipped", 'Picking registration must not post the transfer shipment.');
        end else begin
            SalesLine.Get(SalesHeader."Document Type", SalesHeader."No.", SalesLine."Line No.");
            Assert.AreEqual(0, SalesLine."Quantity Shipped", 'Picking integration must not unnecessarily continue into sales shipment posting.');
        end;
    end;

    local procedure CreatePickingTransferShipment(Item: Record Item; ItemVariant: Record "Item Variant"; FromLocationCode: Code[10]; Quantity: Decimal; var TransferLine: Record "Transfer Line"): Record "Warehouse Shipment Header"
    var
        ToLocation: Record Location;
        TransitLocation: Record Location;
        TransferHeader: Record "Transfer Header";
        ShipmentHeader: Record "Warehouse Shipment Header";
        ShipmentLine: Record "Warehouse Shipment Line";
        LibraryInventory: Codeunit "Library - Inventory";
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
        WhseShipmentRelease: Codeunit "Whse.-Shipment Release";
    begin
        LibraryWarehouse.CreateLocation(ToLocation);
        LibraryInventory.UpdateInventoryPostingSetup(ToLocation, Item."Inventory Posting Group");
        LibraryWarehouse.CreateLocation(TransitLocation);
        TransitLocation.Validate("Use As In-Transit", true);
        TransitLocation.Modify(true);
        LibraryInventory.CreateTransferHeader(TransferHeader, FromLocationCode, ToLocation.Code, TransitLocation.Code);
        LibraryInventory.CreateTransferLine(TransferHeader, TransferLine, Item."No.", Quantity);
        TransferLine.Validate("Variant Code", ItemVariant.Code);
        TransferLine.Modify(true);
        LibraryWarehouse.ReleaseTransferOrder(TransferHeader);
        Assert.IsTrue(GetSourceDocOutbound.CreateFromOutbndTransferOrderHideDialog(TransferHeader), 'The released transfer must produce a warehouse shipment through the standard outbound source path.');
        ShipmentLine.SetRange("Source Type", Database::"Transfer Line");
        ShipmentLine.SetRange("Source Subtype", 0);
        ShipmentLine.SetRange("Source No.", TransferHeader."No.");
        ShipmentLine.SetRange("Source Line No.", TransferLine."Line No.");
        Assert.IsTrue(ShipmentLine.FindFirst(), 'The real warehouse shipment must reference the actual outbound transfer line.');
        Assert.AreEqual(Quantity, ShipmentLine."Qty. (Base)", 'The transfer fixture must expose its full base quantity on the actual shipment line.');
        ShipmentHeader.Get(ShipmentLine."No.");
        WhseShipmentRelease.Release(ShipmentHeader);
        exit(ShipmentHeader);
    end;

    local procedure CreateIncomingPickingTransferTracking(TransferLine: Record "Transfer Line"; LotNo: Code[50]; QuantityBase: Decimal)
    var
        ReservationEntry: Record "Reservation Entry";
        TempReservationEntry: Record "Reservation Entry" temporary;
        CreateReservEntry: Codeunit "Create Reserv. Entry";
    begin
        ReservationEntry.SetRange("Source Type", Database::"Transfer Line");
        ReservationEntry.SetRange("Source Subtype", 1);
        ReservationEntry.SetRange("Source ID", TransferLine."Document No.");
        ReservationEntry.SetRange("Source Ref. No.", TransferLine."Line No.");
        Assert.IsTrue(ReservationEntry.IsEmpty(), 'The fixture must create its incoming tracking without overwriting an existing assignment.');
        TempReservationEntry."Lot No." := LotNo;
        CreateReservEntry.CreateReservEntryFor(Database::"Transfer Line", 1, TransferLine."Document No.", '', 0,
            TransferLine."Line No.", TransferLine."Qty. per Unit of Measure", QuantityBase / TransferLine."Qty. per Unit of Measure", QuantityBase, TempReservationEntry);
        CreateReservEntry.SetQtyToHandleAndInvoice(QuantityBase, QuantityBase);
        CreateReservEntry.CreateEntry(TransferLine."Item No.", TransferLine."Variant Code", TransferLine."Transfer-to Code",
            TransferLine.Description, TransferLine."Receipt Date", 0D, 0, TempReservationEntry."Reservation Status"::Surplus);
        ReservationEntry.SetRange("Lot No.", LotNo);
        ReservationEntry.SetRange(Positive, true);
        ReservationEntry.CalcSums("Quantity (Base)");
        Assert.AreEqual(QuantityBase, ReservationEntry."Quantity (Base)", 'The transfer must have a real positive incoming assignment before the tested scan.');
    end;

    procedure VerifyReceiptTracking(SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; StandardItem: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        ScanCheckHeader: Record "BET FN Scan Check Header";
        ScanCheckLine: Record "BET FN Scan Check Line";
        TempFixture: Record "BET FN MDE Process" temporary;
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseScenario: Codeunit MDEScanWhseScenario;
        ScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
        ReceiptCompletion: Codeunit MDEIdentTrackingScenario;
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        ScanValue: Code[50];
        ErrorText: Text;
        CompletionAccepted: Boolean;
    begin
        MDEFixtureLib.CreateReceiptFixtureFN(Item, ItemVariant, WarehouseReceiptHeader, TempFixture, SerialTracking, LotTracking, ScanReference, false, StandardItem, ScanValue);
        TempFixture."Whse. Receipt No." := WarehouseReceiptHeader."No.";
        BoundaryAssert.Initialize(TempFixture, Database::"Warehouse Receipt Line");
        ScanWhseScenario.StartScanWhseProcess(TempMDEProcess, CopyStr(TempFixture."Location Code", 1, 10));
        ScanWhseScenario.ScanOrError(TempMDEProcess, WarehouseReceiptHeader."No.");
        ScanWhseScenario.ScanOrError(TempMDEProcess, Format(TempFixture.Quantity, 0, 9));
        Assert.IsTrue(ScanWhseScenario.Scan(TempMDEProcess, ScanValue, ErrorText), ErrorText);
        ScanCheckHeader := ScanWhseScenario.GetScanCheckHeader(WarehouseReceiptHeader."No.");
        ScanCheckLine.SetRange("Document No.", ScanCheckHeader."Document No.");
        ScanCheckLine.SetRange("Item No.", Item."No.");
        ScanCheckLine.SetRange("Variant Code", ItemVariant.Code);
        ScanCheckLine.SetRange("Serial No.", TempFixture."Serial No.");
        ScanCheckLine.SetRange("Lot No.", TempFixture."Lot No.");
        ScanCheckLine.SetFilter("Qty. Recorded", '>0');
        Assert.IsTrue(ScanCheckLine.FindFirst(), 'Receipt scanning must record the actual tracked control line.');
        Assert.AreEqual(TempFixture.Quantity, ScanCheckLine."Qty. Recorded", 'Receipt scanning must retain the tracking quantity.');
        Assert.AreEqual(TempFixture."Serial No.", ScanCheckLine."Serial No.", 'The receipt control line must retain its serial.');
        Assert.AreEqual(TempFixture."Lot No.", ScanCheckLine."Lot No.", 'The receipt control line must retain its associated lot.');
        ScanCheckMgt.FinishScanCheck(ScanCheckHeader, false);
        ScanCheckMgt.ApproveScanCheck(ScanCheckHeader, false);
        BindSubscription(BoundaryAssert);
        Commit();
        ClearLastError();
        CompletionAccepted := ReceiptCompletion.Run(ScanCheckHeader);
        ErrorText := GetLastErrorText();
        BoundaryAssert.AssertScanResult(CompletionAccepted, ErrorText);
        UnbindSubscription(BoundaryAssert);
        BoundaryAssert.AssertHandoffReached();
    end;

    procedure VerifyWarehouseMovement(ProcessType: Enum "BET FN MDE Process Type"; SerialTracking: Boolean; LotTracking: Boolean; ScanReference: Boolean; StandardItem: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TargetBin: Record Bin;
        TempFixture: Record "BET FN MDE Process" temporary;
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayScenario: Codeunit MDEPutAwayScenario;
        FreeTakeScenario: Codeunit MDEFreeTakeScenario;
        FreePutAwayScenario: Codeunit MDEFreePutAwayScenario;
        MDEScenarioLib: Codeunit MDEScenario;
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        ScanValue: Code[50];
        ScanIndex: Integer;
    begin
        MDEFixtureLib.CreateReceiptFixtureFN(Item, ItemVariant, WarehouseReceiptHeader, TempFixture, SerialTracking, LotTracking, ScanReference, true, StandardItem, ScanValue);
        Location.Get(CopyStr(TempFixture."Location Code", 1, MaxStrLen(Location.Code)));
        TargetBin := MDEScenarioLib.CreatePickingBin(Location.Code);
        TempFixture."Bin Code" := Location."Receipt Bin Code";
        TempFixture."Transfer Bin Code" := TargetBin.Code;
        BoundaryAssert.Initialize(TempFixture, Database::"Warehouse Journal Line");
        BindSubscription(BoundaryAssert);
        case ProcessType of
            ProcessType::"Put-away from Receipt":
                begin
                    PutAwayScenario.StartPutAwayProcess(TempMDEProcess, Location.Code);
                    for ScanIndex := 1 to TempFixture.Quantity do
                        PutAwayScenario.ExecutePutAwayCycle(TempMDEProcess, ScanValue, TargetBin.Code);
                end;
            ProcessType::"Free Take":
                begin
                    FreeTakeScenario.StartFreeTakeProcess(TempMDEProcess, Location.Code);
                    for ScanIndex := 1 to TempFixture.Quantity do begin
                        FreeTakeScenario.ScanOrError(TempMDEProcess, TargetBin.Code);
                        FreeTakeScenario.ScanOrError(TempMDEProcess, Location."Receipt Bin Code");
                        FreeTakeScenario.ScanOrError(TempMDEProcess, ScanValue);
                    end;
                end;
            ProcessType::"Free Put-away":
                begin
                    FreePutAwayScenario.StartFreePutAwayProcess(TempMDEProcess, Location.Code);
                    FreePutAwayScenario.ScanOrError(TempMDEProcess, Location."Receipt Bin Code");
                    for ScanIndex := 1 to TempFixture.Quantity do
                        FreePutAwayScenario.ExecuteFreePutAwayCycle(TempMDEProcess, ScanValue, TargetBin.Code);
                end;
        end;

        UnbindSubscription(BoundaryAssert);
        BoundaryAssert.AssertHandoffReached();
    end;

    internal procedure VerifyFreeTakeReferenceUniqueness(ScanGTIN: Boolean; ReferenceTarget: Option DifferentItem,DifferentVariant,SameSKU)
    var
        Item: Record Item;
        SecondItem: Record Item;
        ItemVariant: Record "Item Variant";
        SecondVariant: Record "Item Variant";
        ItemReference: Record "Item Reference";
        AdditionalReference: Record "Item Reference";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TargetBin: Record Bin;
        Colour: Record "BET FN Colour";
        ColoursAssigned: Record "BET FN Colours Assigned";
        TempFixture: Record "BET FN MDE Process" temporary;
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        TempScanResult: Record "BET FN MDE Process" temporary;
        GeneralMgt: Codeunit "BET FN MDE General Mgt";
        FreeTakeScenario: Codeunit MDEFreeTakeScenario;
        MDEScenarioLib: Codeunit MDEScenario;
        BoundaryAssert: Codeunit MDETrackingBoundaryAssert;
        ScanValue: Code[50];
        UniqueScan: Code[50];
        BeforeState: Text;
        ErrorText: Text;
        KnownIdentity: Boolean;
        Accepted: Boolean;
    begin
        MDEFixtureLib.CreateReceiptFixtureFN(Item, ItemVariant, WarehouseReceiptHeader, TempFixture, false, false, not ScanGTIN, true, false, ScanValue);
        ItemReference.SetRange("Reference No.", ScanValue);
        if ScanGTIN then
            ItemReference.BETFNSetGTINReferenceTypeFilter();
        Assert.IsTrue(ItemReference.FindFirst(), 'The fixture must provide the reference being tested.');
        AdditionalReference := ItemReference;
        AdditionalReference."Reference Type No." := 'DUPLICATE1';
        case ReferenceTarget of
            ReferenceTarget::DifferentItem:
                begin
                    MDEFixtureLib.CreateScanItemFN(SecondItem, SecondVariant, false, false, false);
                    AdditionalReference."Item No." := SecondItem."No.";
                    AdditionalReference."Variant Code" := SecondVariant.Code;
                end;
            ReferenceTarget::DifferentVariant:
                begin
                    InventoryScenarioLib.CreateColour(Colour);
                    InventoryScenarioLib.CreateAssignedColour(ColoursAssigned, Item, Colour);
                    InventoryScenarioLib.CreateItemVariantFN(SecondVariant, Item."No.", Colour.Code, ItemVariant."BET FN Size Run", ItemVariant."BET FN Size");
                    Assert.AreEqual(Item."No.", SecondVariant."Item No.", 'The ambiguous-variant fixture must retain the same item.');
                    Assert.AreNotEqual(ItemVariant.Code, SecondVariant.Code, 'The ambiguous-variant fixture must contain a distinct variant.');
                    Assert.AreNotEqual(ItemVariant."BET FN Colour", SecondVariant."BET FN Colour", 'The second variant must have a distinct Fashion identity, not duplicate the original colour, size run and size.');
                    AdditionalReference."Variant Code" := SecondVariant.Code;
                end;
        end;
        AdditionalReference.Insert(false);
        Assert.AreEqual(2, ItemReference.Count(), 'Both reference rows must be visible in the reference search path under test.');
        UniqueScan := MDEItemFactoryLib.CreateBarcodeReference(Item, ItemVariant);
        Location.Get(CopyStr(TempFixture."Location Code", 1, MaxStrLen(Location.Code)));
        TargetBin := MDEScenarioLib.CreatePickingBin(Location.Code);
        TempFixture."Bin Code" := Location."Receipt Bin Code";
        TempFixture."Transfer Bin Code" := TargetBin.Code;
        BoundaryAssert.Initialize(TempFixture, Database::"Warehouse Journal Line");
        FreeTakeScenario.StartFreeTakeProcess(TempMDEProcess, Location.Code);
        FreeTakeScenario.ScanOrError(TempMDEProcess, TargetBin.Code);
        FreeTakeScenario.ScanOrError(TempMDEProcess, Location."Receipt Bin Code");
        TempMDEProcess.Quantity := TempFixture.Quantity;
        BeforeState := BoundaryAssert.CaptureInformationState('');

        Accepted := GeneralMgt.ResolveFreeTakeItemScan(ScanValue, TempMDEProcess, TempScanResult, KnownIdentity, ErrorText);
        Assert.AreEqual(ReferenceTarget = ReferenceTarget::SameSKU, Accepted, 'Reference resolution must depend on target SKU uniqueness, not the number of reference rows.');
        Assert.IsTrue(KnownIdentity, 'A conflicting maintained reference must remain recognized rather than falling through to another scan type.');
        Assert.AreEqual(BeforeState, BoundaryAssert.CaptureInformationState(''), 'Resolving a reference must not change persisted warehouse or tracking data.');
        if ReferenceTarget = ReferenceTarget::SameSKU then begin
            Assert.AreEqual('', ErrorText, 'Duplicate references to one SKU must not return an error.');
            Assert.AreEqual(Item."No.", TempScanResult."Item No.", 'Duplicate references must resolve to their common item.');
            Assert.AreEqual(ItemVariant.Code, TempScanResult."Variant Code", 'Duplicate references must resolve to their common variant.');
            if ScanGTIN then
                Assert.AreEqual(ScanValue, TempScanResult.GTIN, 'A genuine GTIN must remain a GTIN after uniqueness validation.')
            else
                Assert.AreEqual('', TempScanResult.GTIN, 'An alternative reference must not become a GTIN.');
        end else begin
            Assert.IsTrue(StrPos(ErrorText, ScanValue) > 0, 'An ambiguous-reference error must identify the scanned value.');
            Assert.IsTrue(StrPos(ErrorText, Location.Code) > 0, 'An ambiguous-reference error must identify the location.');
            Assert.IsTrue(StrPos(ErrorText, Location."Receipt Bin Code") > 0, 'An ambiguous-reference error must identify the source bin.');
            Assert.IsTrue(StrPos(ErrorText, TargetBin.Code) > 0, 'An ambiguous-reference error must identify the target bin.');
            Assert.AreEqual('', TempScanResult."Item No.", 'A rejected resolver result must not expose an arbitrary item.');
            Assert.AreEqual('', TempScanResult."Variant Code", 'A rejected resolver result must not expose an arbitrary variant.');
            Assert.IsFalse(FreeTakeScenario.Scan(TempMDEProcess, ScanValue, ErrorText), 'The actual Free Take scan must reject references identifying different SKUs.');
            Assert.IsTrue(StrPos(ErrorText, ScanValue) > 0, 'The actual scan must retain the contextual ambiguity error.');
            Assert.AreEqual(BeforeState, BoundaryAssert.CaptureInformationState(''), 'Rejecting an ambiguous scan must not post a movement or change persisted data.');
            Assert.AreEqual('', TempMDEProcess."Item No.", 'The rejected scan must not retain an active item.');
            Assert.AreEqual('', TempMDEProcess."Variant Code", 'The rejected scan must not retain an active variant.');
            Assert.AreEqual('', TempMDEProcess."Serial No.", 'The rejected scan must not retain a serial identity.');
            Assert.AreEqual('', TempMDEProcess."Lot No.", 'The rejected scan must not retain a lot identity.');
            Assert.AreEqual('', TempMDEProcess.GTIN, 'The rejected scan must not retain a GTIN.');
            Assert.IsFalse(TempMDEProcess."Ready to Post", 'The rejected scan must not remain ready to post.');
            Assert.AreEqual('', TempMDEProcess.Barcode, 'The rejected scan must not retain an active barcode.');
            Assert.AreEqual('', TempMDEProcess."Scan Input", 'The rejected scan must not retain pending input.');
            Assert.AreEqual(Location."Receipt Bin Code", TempMDEProcess."Bin Code", 'The source bin must remain available for the unique follow-up scan.');
            Assert.AreEqual(TargetBin.Code, TempMDEProcess."Transfer Bin Code", 'The target bin must remain available for the unique follow-up scan.');
            Assert.AreEqual(TempFixture.Quantity, TempMDEProcess.Quantity, 'The unique follow-up scan must retain the selected movement quantity.');
            ScanValue := UniqueScan;
        end;

        BindSubscription(BoundaryAssert);
        FreeTakeScenario.ScanOrError(TempMDEProcess, ScanValue);
        UnbindSubscription(BoundaryAssert);
        BoundaryAssert.AssertHandoffReached();
    end;

    procedure VerifyGTINRecording(DisableOptionalBranches: Boolean)
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseSetup: Record "BET FN BE Warehouse Setup";
        PhysInvtOrderHeader: Record "Phys. Invt. Order Header";
        PhysInvtOrderLine: Record "Phys. Invt. Order Line";
        PhysInvtRecordHeader: Record "Phys. Invt. Record Header";
        PhysInvtRecordLine: Record "Phys. Invt. Record Line";
        TempMDEProcess: Record "BET FN MDE Process" temporary;
        TempScanLine: Record "BET FN MDE Process" temporary;
        MDEPhysInventoryMgt: Codeunit "BET FN MDE Phys Inventory Mgt";
        PhysInvtRecFinish: Codeunit "Phys. Invt. Rec.-Finish";
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [MDE] [Identification] [AB50655]
        // [SCENARIO] The existing GTIN scan works independently of the optional recognition branches.
        // [GIVEN] An untracked Fashion variant and its GTIN.
        MDEFixtureLib.InitializeMDETestEnvironment();
        InventoryScenarioLib.CreateItemWithSingleVariant(Item, ItemVariant);
        LibraryWarehouse.CreateLocation(Location);
        GTINCode := MDEItemFactoryLib.CreateGTINForItemVariant(Item, ItemVariant);
        WarehouseSetup.Get();
        WarehouseSetup."Main ScanPage enable Ident No." := not DisableOptionalBranches;
        WarehouseSetup."Main ScanPage enable Ref. No." := not DisableOptionalBranches;
        WarehouseSetup.Modify();
        MDEFixtureLib.CreatePhysInventoryRecordingFN(Item, ItemVariant, Location, PhysInvtOrderHeader, PhysInvtOrderLine, PhysInvtRecordHeader);
        MDEPhysInventoryMgt.InitMDEPhysInvt(TempMDEProcess, false);
        TempMDEProcess.Insert();
        Assert.IsTrue(MDEPhysInventoryMgt.LocationCodeIsValid(TempMDEProcess, Location.Code, ErrorText), ErrorText);
        Assert.IsTrue(MDEPhysInventoryMgt.PhysInvOrderCodeIsValid(TempMDEProcess, PhysInvtOrderHeader."No.", ErrorText), ErrorText);
        Assert.IsTrue(MDEPhysInventoryMgt.PhysInvRecordingCodeIsValidWrapper(TempMDEProcess, PhysInvtRecordHeader."Recording No.", ErrorText), ErrorText);
        Assert.IsTrue(MDEPhysInventoryMgt.ScannedItemCodeIsValid(TempMDEProcess, TempScanLine, GTINCode, ErrorText, false), StrSubstNo(GTINScanErr, ErrorText));
        PhysInvtRecordLine.SetRange("Order No.", PhysInvtOrderHeader."No.");
        PhysInvtRecordLine.SetRange("Recording No.", PhysInvtRecordHeader."Recording No.");
        Assert.AreEqual(1, PhysInvtRecordLine.Count(), 'The GTIN scan must create one actual inventory recording line.');
        PhysInvtRecFinish.Run(PhysInvtRecordHeader);
        PhysInvtRecordLine.FindFirst();
        Assert.AreEqual(PhysInvtOrderLine."Line No.", PhysInvtRecordLine."Order Line No.", 'The GTIN recording must link to its real inventory order line.');
        Assert.AreEqual(Item."No.", PhysInvtRecordLine."Item No.", 'The actual GTIN recording must retain its item.');
        Assert.AreEqual(ItemVariant.Code, PhysInvtRecordLine."Variant Code", 'The actual GTIN recording must retain its variant.');
        Assert.AreEqual(GTINCode, PhysInvtRecordLine."BET FN GTIN Code", 'The actual recording must preserve a genuine GTIN.');
        Assert.AreEqual(1, PhysInvtRecordLine.Quantity, 'The GTIN scan must retain its recording quantity.');
        Assert.AreEqual('', PhysInvtRecordLine."Serial No.", 'The GTIN recording must not invent serial tracking.');
        Assert.AreEqual('', PhysInvtRecordLine."Lot No.", 'The GTIN recording must not invent lot tracking.');
    end;

    #endregion Integration Scenarios
}