namespace BeTerna.Fashion.Test.Warehouse;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Item.Catalog;
using Microsoft.Inventory.Counting.Recording;
using Microsoft.Inventory.Journal;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Posting;
using Microsoft.Inventory.Tracking;
using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.History;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Activity;
using Microsoft.Warehouse.Activity.History;
using Microsoft.Warehouse.Document;
using Microsoft.Warehouse.History;
using Microsoft.Warehouse.Journal;
using Microsoft.Warehouse.Ledger;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Structure;
using System.TestLibraries.Utilities;

codeunit 92153 MDETrackingBoundaryAssert
{
    Access = Public;
    EventSubscriberInstance = Manual;

    var
        TempExpected: Record "BET FN MDE Process" temporary;
        CorrectionLine: Record "BET FN Logistic Correction Ln";
        TransferRollbackLine: Record "Transfer Line";
        TempInformationProject: Record "BET FN MDE Process" temporary;
        TempInventoryProject: Record "BET FN MDE Process" temporary;
        TempInventoryContext: Record "BET FN MDE Process" temporary;
        Assert: Codeunit Assert;
        TargetTableId: Integer;
        ReceiptCalls: Integer;
        CorrectionCalls: Integer;
        WarehouseQuantity: Decimal;
        TakeQuantity: Decimal;
        PlaceQuantity: Decimal;
        ItemJournalQuantity: Decimal;
        PackageQuantity: Decimal;
        InitialItemEntryNo: Integer;
        InitialWarehouseEntryNo: Integer;
        ReceiptSourceNo: Code[20];
        ReceiptSourceLineNo: Integer;
        CorrectionPostingNo: Code[20];
        FailureMode: Option None,Correction,Warehouse,Picking;
        FailureCalls: Integer;
        TransferRollbackPhase: Option None,Armed,InnerCall,Written,Returned;
        TransferCommitObservation: Option Unseen,Blocked,Unblocked;
        TransferSyncCalls: Integer;
        TransferWriteCalls: Integer;
        TransferSyncReturns: Integer;
        InformationProjectMode: Option None,Valid,Invalid,Rejected;
        InformationProjectCalls: Integer;
        InventoryProjectCalls: Integer;
        InjectedCorrectionFailureErr: Label 'AB50655_AFTER_FIRST_POST', Locked = true;
        InjectedPickingFailureErr: Label 'AB50655_AFTER_PICK_REGISTRATION', Locked = true;
        ProcessCompletionErr: Label 'MDE completion for item %1, target table %2 must succeed: %3', Comment = '%1 = item no., %2 = target table id, %3 = process error';
        UnsupportedTargetErr: Label 'Unsupported MDE integration target table %1.', Comment = '%1 = table id';
        MissingSourceTrackingErr: Label 'The scan must create tracking linked to source %1, line %2.', Comment = '%1 = source no., %2 = line no.';

    procedure Initialize(var TempFixture: Record "BET FN MDE Process" temporary; NewTargetTableId: Integer)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        TempExpected := TempFixture;
        TargetTableId := NewTargetTableId;
        FailureMode := FailureMode::None;
        FailureCalls := 0;
        Clear(TransferRollbackLine);
        TransferRollbackPhase := TransferRollbackPhase::None;
        TransferCommitObservation := TransferCommitObservation::Unseen;
        TransferSyncCalls := 0;
        TransferWriteCalls := 0;
        TransferSyncReturns := 0;
        Clear(CorrectionLine);
        ReceiptCalls := 0;
        CorrectionCalls := 0;
        WarehouseQuantity := 0;
        TakeQuantity := 0;
        PlaceQuantity := 0;
        ItemJournalQuantity := 0;
        PackageQuantity := 0;
        InitialItemEntryNo := 0;
        InitialWarehouseEntryNo := 0;
        Clear(ReceiptSourceNo);
        ReceiptSourceLineNo := 0;
        Clear(CorrectionPostingNo);
        ItemLedgerEntry.SetRange("Item No.", TempExpected."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", TempExpected."Variant Code");
        if ItemLedgerEntry.FindLast() then
            InitialItemEntryNo := ItemLedgerEntry."Entry No.";
        WarehouseEntry.SetRange("Item No.", TempExpected."Item No.");
        WarehouseEntry.SetRange("Variant Code", TempExpected."Variant Code");
        if WarehouseEntry.FindLast() then
            InitialWarehouseEntryNo := WarehouseEntry."Entry No.";
    end;

    procedure ArmCorrectionRollback(var FirstScan: Record "BET FN MDE Process" temporary; Directed: Boolean)
    begin
        Initialize(FirstScan, 0);
        if Directed then
            FailureMode := FailureMode::Warehouse
        else
            FailureMode := FailureMode::Correction;
    end;

    procedure AssertCorrectionFailure(ErrorText: Text)
    begin
        Assert.IsTrue(StrPos(ErrorText, InjectedCorrectionFailureErr) > 0, 'The failure must be injected only after the first correction line actually posted: ' + ErrorText);
    end;

    procedure ArmPickingRollback()
    begin
        FailureMode := FailureMode::Picking;
        FailureCalls := 0;
    end;

    procedure AssertPickingFailure(ErrorText: Text)
    begin
        Assert.IsTrue(StrPos(ErrorText, InjectedPickingFailureErr) > 0, 'The injected failure must occur after real picking registration: ' + ErrorText);
        Assert.AreEqual(1, FailureCalls, 'The post-registration failure must be reached exactly once before retry.');
        if TransferRollbackPhase <> TransferRollbackPhase::None then
            AssertTransferSynchronizationObserved();
    end;

    procedure ArmTransferPickingRollback(TransferLine: Record "Transfer Line")
    begin
        ArmPickingRollback();
        TransferRollbackLine := TransferLine;
        TransferRollbackPhase := TransferRollbackPhase::Armed;
        TransferCommitObservation := TransferCommitObservation::Unseen;
        TransferSyncCalls := 0;
        TransferWriteCalls := 0;
        TransferSyncReturns := 0;
    end;

    local procedure AssertTransferSynchronizationObserved()
    begin
        Assert.IsTrue(TransferSyncCalls > 0, 'The test must enter SynchronizeItemTracking2 with existing incoming transfer tracking and a nonzero delta.');
        Assert.IsTrue(TransferWriteCalls > 0, 'The inner transfer Item Tracking Lines instance must reach WriteToDatabase.');
        Assert.IsTrue(TransferSyncReturns > 0, 'The inner transfer registration must return before the injected failure.');
        Assert.AreNotEqual(TransferCommitObservation::Unseen, TransferCommitObservation, 'The inner page commit flag must be observed without changing it.');
        Assert.AreEqual(TransferRollbackPhase::Returned, TransferRollbackPhase, 'The injected failure must follow the actual incoming tracking change.');
    end;

    procedure AssertCompletedPickingTransfer(TransferLine: Record "Transfer Line")
    var
        ReservationEntry: Record "Reservation Entry";
        SourceSubtype: Integer;
        ExpectedQuantityBase: Decimal;
    begin
        AssertTransferSynchronizationObserved();
        ReservationEntry.SetRange("Source Type", Database::"Transfer Line");
        ReservationEntry.SetRange("Source ID", TransferLine."Document No.");
        ReservationEntry.SetRange("Source Ref. No.", TransferLine."Line No.");
        ReservationEntry.SetRange("Item No.", TempExpected."Item No.");
        ReservationEntry.SetRange("Variant Code", TempExpected."Variant Code");
        for SourceSubtype := 0 to 1 do begin
            ReservationEntry.SetRange("Source Subtype", SourceSubtype);
            ReservationEntry.SetRange("Lot No.", TempExpected."Lot No.");
            ReservationEntry.CalcSums("Quantity (Base)");
            ExpectedQuantityBase := TransferLine."Quantity (Base)";
            if SourceSubtype = 0 then
                ExpectedQuantityBase := -ExpectedQuantityBase;
            Assert.AreEqual(ExpectedQuantityBase, ReservationEntry."Quantity (Base)", 'The completed real picking must retain exactly the transfer quantity on each tracking side.');
            ReservationEntry.SetFilter("Lot No.", '<>%1', TempExpected."Lot No.");
            ReservationEntry.SetFilter("Quantity (Base)", '<>0');
            Assert.IsTrue(ReservationEntry.IsEmpty(), 'The real transfer retry must not leave another lot or an unassigned tracking quantity.');
            ReservationEntry.SetRange("Quantity (Base)");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracking Management", OnSynchronizeItemTracking2OnBeforeRegisterItemTrackingLines, '', false, false)]
    local procedure ObserveIncomingTransferRegistration(var ItemTrackingLines: Page "Item Tracking Lines"; var TempSourceSpec: Record "Tracking Specification" temporary; var TempTrkgSpec3: Record "Tracking Specification" temporary; var FromReservEntry: Record "Reservation Entry"; ReservEntry2: Record "Reservation Entry")
    var
        IncomingEntry: Record "Reservation Entry";
        TempDelta: Record "Tracking Specification" temporary;
    begin
        if FailureMode <> FailureMode::Picking then
            exit;
        if TransferRollbackPhase = TransferRollbackPhase::None then
            exit;
        if ReservEntry2."Source Type" <> Database::"Transfer Line" then
            exit;
        if (ReservEntry2."Source Subtype" <> 1) or (ReservEntry2."Source ID" <> TransferRollbackLine."Document No.") or
           (ReservEntry2."Source Ref. No." <> TransferRollbackLine."Line No.") then
            exit;
        Assert.AreEqual(Database::"Transfer Line", FromReservEntry."Source Type", 'The synchronization must originate from the actual outbound transfer.');
        Assert.AreEqual(0, FromReservEntry."Source Subtype", 'The synchronization must originate from transfer shipment tracking.');
        Assert.AreEqual(TransferRollbackLine."Document No.", FromReservEntry."Source ID", 'The incoming synchronization must belong to the tested transfer.');
        Assert.AreEqual(TransferRollbackLine."Line No.", FromReservEntry."Source Ref. No.", 'The incoming synchronization must belong to the tested transfer line.');
        IncomingEntry.SetRange("Source Type", Database::"Transfer Line");
        IncomingEntry.SetRange("Source Subtype", 1);
        IncomingEntry.SetRange("Source ID", TransferRollbackLine."Document No.");
        IncomingEntry.SetRange("Source Ref. No.", TransferRollbackLine."Line No.");
        IncomingEntry.SetRange("Lot No.", TempExpected."Lot No.");
        IncomingEntry.CalcSums("Quantity (Base)");
        Assert.AreEqual(2, IncomingEntry."Quantity (Base)", 'The inner registration must start with the real two-unit incoming assignment.');
        TempDelta.Copy(TempTrkgSpec3, true);
        TempDelta.CalcSums("Quantity (Base)");
        Assert.AreEqual(-1, TempDelta."Quantity (Base)", 'The first real one-unit pick must require a nonzero incoming tracking correction.');
        TransferSyncCalls += 1;
        TransferRollbackPhase := TransferRollbackPhase::InnerCall;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Tracking Lines", OnBeforeWriteToDatabase, '', false, false)]
    local procedure ObserveIncomingTransferWrite(var TrackingSpecification: Record "Tracking Specification"; var CurrentPageIsOpen: Boolean; var BlockCommit: Boolean)
    begin
        if FailureMode <> FailureMode::Picking then
            exit;
        if TransferRollbackPhase <> TransferRollbackPhase::InnerCall then
            exit;
        if TrackingSpecification."Source Type" <> Database::"Transfer Line" then
            exit;
        if (TrackingSpecification."Source Subtype" <> 1) or (TrackingSpecification."Source ID" <> TransferRollbackLine."Document No.") or
           (TrackingSpecification."Source Ref. No." <> TransferRollbackLine."Line No.") then
            exit;
        Assert.IsFalse(CurrentPageIsOpen, 'The tested incoming transfer registration must use the programmatic page path.');
        TransferWriteCalls += 1;
        if BlockCommit then
            TransferCommitObservation := TransferCommitObservation::Blocked
        else
            TransferCommitObservation := TransferCommitObservation::Unblocked;
        TransferRollbackPhase := TransferRollbackPhase::Written;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Tracking Management", OnAfterSynchronizeItemTracking2, '', false, false)]
    local procedure ObserveIncomingTransferReturn(FromReservEntry: Record "Reservation Entry"; ReservEntry2: Record "Reservation Entry")
    var
        IncomingEntry: Record "Reservation Entry";
    begin
        if FailureMode <> FailureMode::Picking then
            exit;
        if TransferRollbackPhase <> TransferRollbackPhase::Written then
            exit;
        if ReservEntry2."Source Type" <> Database::"Transfer Line" then
            exit;
        if (ReservEntry2."Source Subtype" <> 1) or (ReservEntry2."Source ID" <> TransferRollbackLine."Document No.") or
           (ReservEntry2."Source Ref. No." <> TransferRollbackLine."Line No.") then
            exit;
        IncomingEntry.SetRange("Source Type", Database::"Transfer Line");
        IncomingEntry.SetRange("Source Subtype", 1);
        IncomingEntry.SetRange("Source ID", TransferRollbackLine."Document No.");
        IncomingEntry.SetRange("Source Ref. No.", TransferRollbackLine."Line No.");
        IncomingEntry.SetRange("Lot No.", TempExpected."Lot No.");
        IncomingEntry.CalcSums("Quantity (Base)");
        Assert.AreEqual(1, IncomingEntry."Quantity (Base)", 'The inner transfer synchronization must actually change the incoming assignment before returning.');
        TransferSyncReturns += 1;
        TransferRollbackPhase := TransferRollbackPhase::Returned;
    end;

    procedure CapturePickingState(ItemNoFilter_P: Code[20]): Text
    var
        RegisteredLine: Record "Registered Whse. Activity Line";
        ShipmentLine: Record "Warehouse Shipment Line";
        SalesLine: Record "Sales Line";
        State: JsonObject;
        Result: Text;
    begin
        State.Add('inputAndStock', CaptureInformationState(ItemNoFilter_P));
        AddCorrectionTableSnapshot(State, Database::"Registered Whse. Activity Hdr.", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Registered Whse. Activity Line", RegisteredLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Activity Header", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Shipment Header", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Shipment Line", ShipmentLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Package Header", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Sales Line", SalesLine.FieldNo("No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Transfer Header", 0, ItemNoFilter_P);
        State.WriteTo(Result);
        exit(Result);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN MDE Post Documents", OnAfterSetFieldsOnTempBETFNMDEProcess, '', false, false)]
    local procedure FailAfterPickingRegistration(var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary; Location: Record Location; Bin: Record Bin; Item: Record Item; ItemVariant: Record "Item Variant")
    var
        RegisteredLine: Record "Registered Whse. Activity Line";
        WarehouseEntry: Record "Warehouse Entry";
        ReservationEntry: Record "Reservation Entry";
        ShipmentLine: Record "Warehouse Shipment Line";
    begin
        if FailureMode <> FailureMode::Picking then
            exit;
        if not (TempBETFNMDEProcess."Process Type" in [TempBETFNMDEProcess."Process Type"::Picking, TempBETFNMDEProcess."Process Type"::"Multi Picking", TempBETFNMDEProcess."Process Type"::"One Item Picking"]) then
            exit;
        if Item."No." <> TempExpected."Item No." then
            exit;
        if TransferRollbackPhase <> TransferRollbackPhase::None then
            AssertTransferSynchronizationObserved();
        RegisteredLine.SetRange("Whse. Document No.", TempExpected."Source Document No.");
        RegisteredLine.SetRange("Item No.", Item."No.");
        Assert.IsFalse(RegisteredLine.IsEmpty(), 'The injected failure must follow real registered activity writes.');
        WarehouseEntry.SetRange("Item No.", Item."No.");
        WarehouseEntry.SetFilter("Entry No.", '>%1', InitialWarehouseEntryNo);
        Assert.IsFalse(WarehouseEntry.IsEmpty(), 'The injected failure must follow real warehouse entry writes.');
        ShipmentLine.SetRange("No.", TempExpected."Source Document No.");
        ShipmentLine.SetRange("Item No.", Item."No.");
        ShipmentLine.FindFirst();
        ReservationEntry.SetRange("Source Type", ShipmentLine."Source Type");
        ReservationEntry.SetRange("Source Subtype", ShipmentLine."Source Subtype");
        ReservationEntry.SetRange("Source ID", ShipmentLine."Source No.");
        ReservationEntry.SetRange("Source Ref. No.", ShipmentLine."Source Line No.");
        ReservationEntry.SetRange("Item No.", Item."No.");
        ReservationEntry.SetRange("Variant Code", TempExpected."Variant Code");
        ReservationEntry.SetRange("Lot No.", TempExpected."Lot No.");
        Assert.IsFalse(ReservationEntry.IsEmpty(), 'The injected failure must follow standard source tracking synchronization.');
        FailureCalls += 1;
        FailureMode := FailureMode::None;
        TakeQuantity := 0;
        PlaceQuantity := 0;
        PackageQuantity := 0;
        Error(InjectedPickingFailureErr);
    end;

    procedure CaptureCorrectionState(ItemNoFilter_P: Code[20]): Text
    var
        ItemEntry: Record "Item Ledger Entry";
        ValueEntry: Record "Value Entry";
        WarehouseEntry: Record "Warehouse Entry";
        ReservationEntry: Record "Reservation Entry";
        IdentCard: Record "BET FN Identification Card";
        OpenLine: Record "BET FN Logistic Correction Ln";
        PostedLine: Record "BET FN Posted Logistic Cor Ln";
        State: JsonObject;
        Result: Text;
    begin
        AddCorrectionTableSnapshot(State, Database::"Item Ledger Entry", ItemEntry.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Value Entry", ValueEntry.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Entry", WarehouseEntry.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Reservation Entry", ReservationEntry.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Identification Card", IdentCard.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Logistic Correction Hdr", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Logistic Correction Ln", OpenLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Posted Logistic Cor Hdr", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Posted Logistic Cor Ln", PostedLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Item Register", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Register", 0, ItemNoFilter_P);
        State.WriteTo(Result);
        exit(Result);
    end;

    procedure ArmInformationProject(var ScanResult: Record "BET FN MDE Process" temporary; ValidIdentity: Boolean; Accept: Boolean)
    begin
        TempInformationProject := ScanResult;
        InformationProjectCalls := 0;
        if not Accept then
            InformationProjectMode := InformationProjectMode::Rejected
        else
            if ValidIdentity then
                InformationProjectMode := InformationProjectMode::Valid
            else
                InformationProjectMode := InformationProjectMode::Invalid;
    end;

    procedure AssertInformationProjectCalled()
    begin
        Assert.AreEqual(1, InformationProjectCalls, 'The complete unknown scan must reach the real information extension event exactly once.');
    end;

    procedure AssertInformationProjectNotCalled()
    begin
        Assert.AreEqual(0, InformationProjectCalls, 'A known but invalid tracking reference must not invoke a project bypass.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN MDE General Mgt", OnAfterResolveInformationItemScan, '', false, false)]
    local procedure ObserveInformationProject(ScanValue: Text; ProcessContext: Text; LocationCode: Code[10]; ReadOnly: Boolean; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    var
        RejectedErr: Label 'MDE information project scan %1 in location %2 was rejected. Correct the project mapping.', Comment = '%1 = scan, %2 = location';
    begin
        if InformationProjectMode = InformationProjectMode::None then
            exit;
        InformationProjectCalls += 1;
        Assert.AreEqual(50, StrLen(ScanValue), 'The information hook must receive all 50 characters.');
        Assert.AreEqual('MDE Information', ProcessContext, 'The hook must identify the information process.');
        Assert.IsTrue(ReadOnly, 'The hook must explicitly prohibit information-side writes.');
        Assert.AreEqual(TempInformationProject."Location Code", LocationCode, 'The hook must receive the actual location context.');
        IsHandled := true;
        Success := InformationProjectMode <> InformationProjectMode::Rejected;
        ScanResult := TempInformationProject;
        if InformationProjectMode = InformationProjectMode::Invalid then
            ScanResult."Item No." := 'MISSING-AB50655';
        if not Success then
            ErrorText := StrSubstNo(RejectedErr, ScanValue, LocationCode);
    end;

    procedure ArmInventoryProject(var InventoryContext: Record "BET FN MDE Process" temporary; var Result: Record "BET FN MDE Process" temporary)
    begin
        TempInventoryContext := InventoryContext;
        TempInventoryProject := Result;
        InventoryProjectCalls := 0;
    end;

    procedure AssertInventoryProjectCalled()
    begin
        Assert.AreEqual(1, InventoryProjectCalls, 'The unknown inventory reference must invoke the inventory project hook exactly once.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN MDE General Mgt", OnAfterResolveInventoryItemScan, '', false, false)]
    local procedure ObserveInventoryProject(ScanValue: Text; ProcessContext: Text; InventoryContext: Record "BET FN MDE Process"; var ScanResult: Record "BET FN MDE Process" temporary; var IsHandled: Boolean; var Success: Boolean; var ErrorText: Text)
    begin
        if TempInventoryProject."Item No." = '' then
            exit;
        InventoryProjectCalls += 1;
        Assert.AreEqual(50, StrLen(ScanValue), 'The inventory project hook must receive the complete reference.');
        Assert.AreEqual('MDE Inventory', ProcessContext, 'The project hook must identify the inventory process.');
        Assert.AreEqual(TempInventoryContext."Location Code", InventoryContext."Location Code", 'The inventory hook must retain its location.');
        Assert.AreEqual(TempInventoryContext."Bin Code", InventoryContext."Bin Code", 'The inventory hook must retain its bin.');
        Assert.AreEqual(TempInventoryContext."Phys. Inventory Order No.", InventoryContext."Phys. Inventory Order No.", 'The inventory hook must retain its order.');
        Assert.AreEqual(TempInventoryContext."Phys. Inventory Recording No.", InventoryContext."Phys. Inventory Recording No.", 'The inventory hook must retain its recording.');
        ScanResult := TempInventoryProject;
        IsHandled := true;
        Success := true;
        Clear(ErrorText);
    end;

    procedure CaptureInformationState(ItemNoFilter_P: Code[20]): Text
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        ItemReference: Record "Item Reference";
        ItemJournalLine: Record "Item Journal Line";
        WarehouseJournalLine: Record "Warehouse Journal Line";
        PackageLine: Record "BET FN Package Line";
        RecordingLine: Record "Phys. Invt. Record Line";
        WarehouseActivityLine: Record "Warehouse Activity Line";
        TransferLine: Record "Transfer Line";
        State: JsonObject;
        Result: Text;
    begin
        State.Add('trackingAndCorrections', CaptureCorrectionState(ItemNoFilter_P));
        AddCorrectionTableSnapshot(State, Database::Item, Item.FieldNo("No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Item Variant", ItemVariant.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Item Reference", ItemReference.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Item Journal Line", ItemJournalLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Journal Line", WarehouseJournalLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN Package Line", PackageLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Phys. Invt. Record Line", RecordingLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Activity Line", WarehouseActivityLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Transfer Line", TransferLine.FieldNo("Item No."), ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN MDE Process", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Item Tracking Code", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::Location, 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"Warehouse Employee", 0, ItemNoFilter_P);
        AddCorrectionTableSnapshot(State, Database::"BET FN BE Warehouse Setup", 0, ItemNoFilter_P);
        State.WriteTo(Result);
        exit(Result);
    end;

    procedure CaptureCorrectionInput(var Process: Record "BET FN MDE Process" temporary; var ScanLines: Record "BET FN MDE Process" temporary): Text
    var
        Source: RecordRef;
        State: JsonObject;
        Rows: JsonArray;
        Result: Text;
    begin
        State.Add('processView', Process.GetView());
        State.Add('scanView', ScanLines.GetView());
        Source.GetTable(Process);
        State.Add('process', CaptureCorrectionRecord(Source));
        Source.Reset();
        if Source.FindSet() then
            repeat
                Rows.Add(CaptureCorrectionRecord(Source));
            until Source.Next() = 0;
        State.Add('processRows', Rows);
        Clear(Rows);
        Source.Close();
        Source.GetTable(ScanLines);
        Source.Reset();
        if Source.FindSet() then
            repeat
                Rows.Add(CaptureCorrectionRecord(Source));
            until Source.Next() = 0;
        Source.Close();
        State.Add('scans', Rows);
        State.WriteTo(Result);
        exit(Result);
    end;

    local procedure AddCorrectionTableSnapshot(var State: JsonObject; TableId: Integer; ItemFieldNo: Integer; ItemNoFilter_P: Code[20])
    var
        Source: RecordRef;
        ItemField: FieldRef;
        Rows: JsonArray;
    begin
        Source.Open(TableId);
        if ItemFieldNo <> 0 then begin
            ItemField := Source.Field(ItemFieldNo);
            ItemField.SetRange(ItemNoFilter_P);
        end;
        if Source.FindSet() then
            repeat
                Rows.Add(CaptureCorrectionRecord(Source));
            until Source.Next() = 0;
        Source.Close();
        State.Add(Format(TableId), Rows);
    end;

    local procedure CaptureCorrectionRecord(var Source: RecordRef): JsonObject
    var
        SourceField: FieldRef;
        Fields: JsonObject;
        FieldIndex: Integer;
    begin
        for FieldIndex := 1 to Source.FieldCount() do begin
            SourceField := Source.FieldIndex(FieldIndex);
            if SourceField.Class() = FieldClass::Normal then
                if not (SourceField.Type() in [FieldType::Blob, FieldType::Media, FieldType::MediaSet]) then
                    Fields.Add(Format(SourceField.Number()), Format(SourceField.Value(), 0, 9));
        end;
        exit(Fields);
    end;

    procedure AssertScanResult(Accepted: Boolean; ErrorText: Text)
    begin
        Assert.IsTrue(Accepted, StrSubstNo(ProcessCompletionErr, TempExpected."Item No.", TargetTableId, ErrorText));
    end;

    procedure AssertHandoffReached()
    begin
        case TargetTableId of
            Database::"Warehouse Receipt Line":
                begin
                    Assert.AreEqual(1, ReceiptCalls, 'The scan completion must reach the real receipt posting.');
                    AssertPostedReceipt();
                end;
            Database::"Warehouse Journal Line":
                begin
                    Assert.AreEqual(TempExpected.Quantity, WarehouseQuantity, 'The scan must hand the full quantity to the actual warehouse journal.');
                    AssertRegisteredMovement();
                end;
            Database::"Warehouse Activity Line":
                begin
                    Assert.AreEqual(TempExpected.Quantity, TakeQuantity, 'The scan must hand the full tracked quantity to the actual Take lines.');
                    Assert.AreEqual(TempExpected.Quantity, PlaceQuantity, 'The scan must hand the same tracked quantity to the actual Place lines.');
                    Assert.AreEqual(TempExpected.Quantity, PackageQuantity, 'The same scanned quantity and identity must reach actual package lines before registration.');
                    AssertRegisteredPicking();
                end;
            Database::"BET FN Logistic Correction Ln":
                begin
                    Assert.AreEqual(1, CorrectionCalls, 'The scan must produce an actual unposted correction line.');
                    Assert.AreEqual(TempExpected.Quantity, ItemJournalQuantity, 'The correction must hand the same tracking and quantity to the item journal.');
                    AssertPostedCorrection();
                end;
            else
                Error(UnsupportedTargetErr, TargetTableId);
        end;
    end;

    local procedure AssertPostedReceipt()
    var
        PostedReceiptLine: Record "Posted Whse. Receipt Line";
        PurchaseReceiptLine: Record "Purch. Rcpt. Line";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        PostedReceiptLine.SetRange("Whse. Receipt No.", TempExpected."Whse. Receipt No.");
        PostedReceiptLine.SetRange("Item No.", TempExpected."Item No.");
        PostedReceiptLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(PostedReceiptLine.FindFirst(), 'Scan completion must create an actual posted warehouse receipt.');
        PostedReceiptLine.CalcSums("Qty. (Base)");
        Assert.AreEqual(TempExpected.Quantity, PostedReceiptLine."Qty. (Base)", 'The posted warehouse receipt must retain the scanned quantity.');
        PurchaseReceiptLine.SetRange("Order No.", ReceiptSourceNo);
        PurchaseReceiptLine.SetRange("Order Line No.", ReceiptSourceLineNo);
        PurchaseReceiptLine.SetRange("No.", TempExpected."Item No.");
        PurchaseReceiptLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(PurchaseReceiptLine.FindFirst(), 'Receipt completion must post the actual purchase source line.');
        PurchaseReceiptLine.CalcSums("Quantity (Base)");
        Assert.AreEqual(TempExpected.Quantity, PurchaseReceiptLine."Quantity (Base)", 'The posted purchase receipt must retain the scanned base quantity.');
        AssertItemEntries("Item Ledger Entry Type"::Purchase, TempExpected.Quantity, PurchaseReceiptLine."Document No.");
        WarehouseEntry.SetFilter("Entry No.", '>%1', InitialWarehouseEntryNo);
        WarehouseEntry.SetRange("Item No.", TempExpected."Item No.");
        WarehouseEntry.SetRange("Variant Code", TempExpected."Variant Code");
        WarehouseEntry.SetRange("Location Code", TempExpected."Location Code");
        Assert.IsTrue(WarehouseEntry.FindSet(), 'Receipt completion must create actual warehouse entries.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", WarehouseEntry."Serial No.", 'The received warehouse stock must retain the scanned serial.');
            Assert.AreEqual(TempExpected."Lot No.", WarehouseEntry."Lot No.", 'The received warehouse stock must retain the associated lot.');
        until WarehouseEntry.Next() = 0;
        WarehouseEntry.CalcSums("Qty. (Base)");
        Assert.AreEqual(TempExpected.Quantity, WarehouseEntry."Qty. (Base)", 'Receipt completion must create the scanned warehouse quantity.');
    end;

    local procedure AssertRegisteredMovement()
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        WarehouseEntry: Record "Warehouse Entry";
    begin
        WarehouseEntry.SetFilter("Entry No.", '>%1', InitialWarehouseEntryNo);
        WarehouseEntry.SetRange("Item No.", TempExpected."Item No.");
        WarehouseEntry.SetRange("Variant Code", TempExpected."Variant Code");
        WarehouseEntry.SetRange("Location Code", TempExpected."Location Code");
        Assert.IsTrue(WarehouseEntry.FindSet(), 'The movement must actually register warehouse entries.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", WarehouseEntry."Serial No.", 'Registered movement entries must retain the scanned serial.');
            Assert.AreEqual(TempExpected."Lot No.", WarehouseEntry."Lot No.", 'Registered movement entries must retain the associated lot.');
        until WarehouseEntry.Next() = 0;
        WarehouseEntry.SetRange("Bin Code", TempExpected."Bin Code");
        WarehouseEntry.CalcSums("Qty. (Base)");
        Assert.AreEqual(-TempExpected.Quantity, WarehouseEntry."Qty. (Base)", 'The real movement must remove the scanned quantity from the source bin.');
        WarehouseEntry.SetRange("Bin Code", TempExpected."Transfer Bin Code");
        WarehouseEntry.CalcSums("Qty. (Base)");
        Assert.AreEqual(TempExpected.Quantity, WarehouseEntry."Qty. (Base)", 'The real movement must place the same quantity in the target bin.');
        ItemLedgerEntry.SetFilter("Entry No.", '>%1', InitialItemEntryNo);
        ItemLedgerEntry.SetRange("Item No.", TempExpected."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(ItemLedgerEntry.IsEmpty(), 'Bin movement must not unnecessarily post item ledger entries.');
    end;

    local procedure AssertRegisteredPicking()
    var
        RegisteredActivityLine: Record "Registered Whse. Activity Line";
        PackageHeader: Record "BET FN Package Header";
        PackageLine: Record "BET FN Package Line";
        ShipmentLine: Record "Warehouse Shipment Line";
        PackageBaseQuantity: Decimal;
    begin
        RegisteredActivityLine.SetRange("Whse. Document No.", TempExpected."Source Document No.");
        RegisteredActivityLine.SetRange("Item No.", TempExpected."Item No.");
        RegisteredActivityLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(RegisteredActivityLine.FindSet(), 'Picking must actually register the activity for the source shipment.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", RegisteredActivityLine."Serial No.", 'Registered picking must retain the scanned serial.');
            Assert.AreEqual(TempExpected."Lot No.", RegisteredActivityLine."Lot No.", 'Registered picking must retain the associated lot.');
        until RegisteredActivityLine.Next() = 0;
        RegisteredActivityLine.SetRange("Action Type", RegisteredActivityLine."Action Type"::Take);
        RegisteredActivityLine.CalcSums("Qty. (Base)");
        Assert.AreEqual(TempExpected.Quantity, RegisteredActivityLine."Qty. (Base)", 'Picking must register the full scanned Take quantity.');
        RegisteredActivityLine.SetRange("Action Type", RegisteredActivityLine."Action Type"::Place);
        RegisteredActivityLine.CalcSums("Qty. (Base)");
        Assert.AreEqual(TempExpected.Quantity, RegisteredActivityLine."Qty. (Base)", 'Picking must register the same Place quantity.');
        PackageHeader.SetRange("Shipment No.", TempExpected."Source Document No.");
        Assert.IsTrue(PackageHeader.FindFirst(), 'Completed picking must retain its actual shipment package.');
        PackageLine.SetRange("Document No.", PackageHeader."No.");
        PackageLine.SetRange("Item No.", TempExpected."Item No.");
        PackageLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(PackageLine.FindSet(), 'Completed picking must retain its actual package lines.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", PackageLine."Serial No.", 'The completed package must retain the scanned serial.');
            Assert.AreEqual(TempExpected."Lot No.", PackageLine."Lot No.", 'The completed package must retain the associated lot.');
            Assert.AreEqual('', PackageLine."Reference No.", 'An alternative scan reference must never pollute the package reference field.');
            Assert.AreEqual(TempExpected.GTIN, PackageLine."GTIN Code", 'Only a genuine scanned GTIN may be persisted on the package.');
            ShipmentLine.Get(PackageLine."Shipment No.", PackageLine."Shipment Line No.");
            Assert.AreEqual(TempExpected."Item No.", ShipmentLine."Item No.", 'The package must reference the actual shipment item.');
            Assert.AreEqual(TempExpected."Variant Code", ShipmentLine."Variant Code", 'The package must reference the actual shipment variant.');
            PackageBaseQuantity += PackageLine.Quantity * ShipmentLine."Qty. per Unit of Measure";
        until PackageLine.Next() = 0;
        Assert.AreEqual(TempExpected.Quantity, PackageBaseQuantity, 'The completed package must retain the scanned base quantity.');
    end;

    local procedure AssertPostedCorrection()
    var
        PostedHeader: Record "BET FN Posted Logistic Cor Hdr";
        PostedLine: Record "BET FN Posted Logistic Cor Ln";
        OpenHeader: Record "BET FN Logistic Correction Hdr";
        OpenLine: Record "BET FN Logistic Correction Ln";
    begin
        Assert.IsTrue(PostedHeader.Get(CorrectionPostingNo), 'Correction completion must create its actual posted header.');
        Assert.AreEqual(CorrectionLine."Document No.", PostedHeader."Source Document No.", 'The posted correction header must reference the actual scanned correction document.');
        Assert.AreEqual(TempExpected."Location Code", PostedHeader."Location Code", 'The posted correction header must retain the scanned location.');
        Assert.AreEqual(PostedHeader."Entry Type"::"Negative Adjmt.", PostedHeader."Entry Type", 'The posted correction header must retain the scanned stock reduction.');
        Assert.IsTrue(PostedLine.Get(CorrectionPostingNo, CorrectionLine."Line No."), 'Correction completion must create its actual posted source line.');
        Assert.AreEqual(TempExpected."Item No.", PostedLine."Item No.", 'The posted correction must retain the scanned item.');
        Assert.AreEqual(TempExpected."Variant Code", PostedLine."Variant Code", 'The posted correction must retain the scanned variant.');
        Assert.AreEqual(TempExpected."Location Code", PostedLine."Location Code", 'The posted correction line must retain the scanned location.');
        Assert.AreEqual(PostedLine."Entry Type"::"Negative Adjmt.", PostedLine."Entry Type", 'The posted correction line must retain the scanned stock reduction.');
        Assert.AreEqual(TempExpected."Serial No.", PostedLine."Serial No.", 'The posted correction line must retain the scanned serial.');
        Assert.AreEqual(TempExpected."Lot No.", PostedLine."Lot No.", 'The posted correction line must retain the lot associated with the scanned identity.');
        Assert.AreEqual(TempExpected.Quantity, PostedLine.Quantity, 'The posted correction must retain the scanned quantity.');
        Assert.AreEqual(CorrectionLine."Document No.", PostedLine."Source Document No.", 'The posted correction must retain its real unposted source reference.');
        Assert.AreEqual(CorrectionLine."Line No.", PostedLine."Source Document Line No.", 'The posted correction line must retain its actual scanned source-line reference.');
        Assert.IsFalse(OpenHeader.Get(CorrectionLine."Document No."), 'Successful correction completion must remove the open document.');
        OpenLine.SetRange("Document No.", CorrectionLine."Document No.");
        Assert.IsTrue(OpenLine.IsEmpty(), 'Successful correction completion must remove all lines of the open document.');
        AssertItemEntries("Item Ledger Entry Type"::"Negative Adjmt.", -TempExpected.Quantity, CorrectionPostingNo);
    end;

    local procedure AssertItemEntries(ExpectedEntryType: Enum "Item Ledger Entry Type"; ExpectedQuantity: Decimal; PostingNoFilter: Code[20])
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.SetFilter("Entry No.", '>%1', InitialItemEntryNo);
        ItemLedgerEntry.SetRange("Item No.", TempExpected."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", TempExpected."Variant Code");
        ItemLedgerEntry.SetRange("Location Code", TempExpected."Location Code");
        ItemLedgerEntry.SetRange("Entry Type", ExpectedEntryType);
        ItemLedgerEntry.SetRange("Document No.", PostingNoFilter);
        Assert.IsTrue(ItemLedgerEntry.FindSet(), 'The completed process must create actual item ledger entries linked to its posted document.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", ItemLedgerEntry."Serial No.", 'Posted item tracking must retain the scanned serial.');
            Assert.AreEqual(TempExpected."Lot No.", ItemLedgerEntry."Lot No.", 'Posted item tracking must retain the associated lot.');
        until ItemLedgerEntry.Next() = 0;
        ItemLedgerEntry.CalcSums(Quantity);
        Assert.AreEqual(ExpectedQuantity, ItemLedgerEntry.Quantity, 'Actual posted item entries must retain the scanned quantity and direction.');
    end;

    procedure AssertPickingProgress(ExpectedQuantity: Decimal)
    begin
        Assert.AreEqual(ExpectedQuantity, TakeQuantity, 'Each actual scan cycle must register exactly one further Take unit.');
        Assert.AreEqual(ExpectedQuantity, PlaceQuantity, 'Each actual scan cycle must register the same further Place unit.');
        Assert.AreEqual(ExpectedQuantity, PackageQuantity, 'Each actual scan cycle must add exactly one further unit to the real package.');
    end;

    procedure AssertSourceTracking(SourceType: Integer; SourceSubtype: Integer; SourceId: Code[20]; SourceBatchName: Code[10]; SourceRefNo: Integer)
    var
        ReservationEntry: Record "Reservation Entry";
    begin
        ReservationEntry.SetRange("Source Type", SourceType);
        ReservationEntry.SetRange("Source Subtype", SourceSubtype);
        ReservationEntry.SetRange("Source ID", SourceId);
        ReservationEntry.SetRange("Source Batch Name", SourceBatchName);
        ReservationEntry.SetRange("Source Ref. No.", SourceRefNo);
        ReservationEntry.SetRange("Item No.", TempExpected."Item No.");
        ReservationEntry.SetRange("Variant Code", TempExpected."Variant Code");
        if (TempExpected."Serial No." = '') and (TempExpected."Lot No." = '') then begin
            ReservationEntry.SetFilter("Serial No.", '<>%1', '');
            Assert.IsTrue(ReservationEntry.IsEmpty(), 'A reference must not create source-document serial tracking.');
            ReservationEntry.SetRange("Serial No.");
            ReservationEntry.SetFilter("Lot No.", '<>%1', '');
            Assert.IsTrue(ReservationEntry.IsEmpty(), 'A reference must not create source-document lot tracking.');
            exit;
        end;
        Assert.IsTrue(ReservationEntry.FindSet(), StrSubstNo(MissingSourceTrackingErr, SourceId, SourceRefNo));
        repeat
            Assert.AreEqual(TempExpected."Serial No.", ReservationEntry."Serial No.", 'Source tracking must retain the scanned serial, not a fixture default.');
            Assert.AreEqual(TempExpected."Lot No.", ReservationEntry."Lot No.", 'Source tracking must retain the associated lot on the same entry.');
        until ReservationEntry.Next() = 0;
        ReservationEntry.CalcSums("Quantity (Base)");
        Assert.AreEqual(TempExpected.Quantity, Abs(ReservationEntry."Quantity (Base)"), 'Source tracking must retain the scanned base quantity.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Receipt", OnBeforeRun, '', false, false)]
    local procedure ReceiptBeforePosting(var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var SuppressCommit: Boolean; PreviewMode: Boolean)
    var
        ReceiptLine: Record "Warehouse Receipt Line";
        PurchaseLine: Record "Purchase Line";
    begin
        if TargetTableId <> Database::"Warehouse Receipt Line" then
            exit;
        if WarehouseReceiptLine."No." <> TempExpected."Whse. Receipt No." then
            exit;
        ReceiptCalls += 1;
        ReceiptLine.SetRange("No.", TempExpected."Whse. Receipt No.");
        ReceiptLine.SetRange("Item No.", TempExpected."Item No.");
        ReceiptLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(ReceiptLine.FindFirst(), 'The scan must retain the real unposted receipt line.');
        Assert.AreEqual(TempExpected.Quantity, ReceiptLine."Qty. to Receive (Base)", 'Scan completion must transfer the scanned quantity to the receipt.');
        PurchaseLine.Get(ReceiptLine."Source Subtype", ReceiptLine."Source No.", ReceiptLine."Source Line No.");
        Assert.AreEqual(TempExpected."Item No.", PurchaseLine."No.", 'Receipt tracking must refer to the real purchase item.');
        Assert.AreEqual(TempExpected."Variant Code", PurchaseLine."Variant Code", 'Receipt tracking must refer to the real purchase variant.');
        ReceiptSourceNo := PurchaseLine."Document No.";
        ReceiptSourceLineNo := PurchaseLine."Line No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse. Jnl.-Register Line", OnBeforeCode, '', false, false)]
    local procedure WarehouseJournalBeforePosting(var WarehouseJournalLine: Record "Warehouse Journal Line"; var WhseEntryNo: Integer; var IsHandled: Boolean; var WarehouseRegister: Record "Warehouse Register")
    var
        WarehouseEntry: Record "Warehouse Entry";
    begin
        if FailureMode = FailureMode::Warehouse then begin
            if WarehouseJournalLine."Item No." <> TempExpected."Item No." then
                exit;
            FailureCalls += 1;
            if FailureCalls = 2 then begin
                WarehouseEntry.SetFilter("Entry No.", '>%1', InitialWarehouseEntryNo);
                WarehouseEntry.SetRange("Item No.", TempExpected."Item No.");
                WarehouseEntry.SetRange("Variant Code", TempExpected."Variant Code");
                WarehouseEntry.SetRange("Location Code", TempExpected."Location Code");
                WarehouseEntry.SetRange("Bin Code", TempExpected."Bin Code");
                WarehouseEntry.SetRange("Serial No.", TempExpected."Serial No.");
                WarehouseEntry.SetRange("Lot No.", TempExpected."Lot No.");
                Assert.IsFalse(WarehouseEntry.IsEmpty(), 'The first directed correction must actually register warehouse entries before the injected error.');
                WarehouseEntry.CalcSums("Qty. (Base)");
                Assert.AreEqual(-TempExpected.Quantity, WarehouseEntry."Qty. (Base)", 'The first directed correction must actually reduce its scanned bin stock before the injected error.');
                Error(InjectedCorrectionFailureErr);
            end;
            exit;
        end;
        if TargetTableId <> Database::"Warehouse Journal Line" then
            exit;
        if WarehouseJournalLine."Item No." <> TempExpected."Item No." then
            exit;
        Assert.AreEqual(TempExpected."Variant Code", WarehouseJournalLine."Variant Code", 'The actual warehouse journal must retain the scanned variant.');
        Assert.AreEqual(TempExpected."Location Code", WarehouseJournalLine."Location Code", 'The actual warehouse journal must retain the scan location.');
        Assert.AreEqual(TempExpected."Bin Code", WarehouseJournalLine."From Bin Code", 'The actual warehouse journal must retain the source bin.');
        Assert.AreEqual(TempExpected."Transfer Bin Code", WarehouseJournalLine."To Bin Code", 'The actual warehouse journal must retain the target bin.');
        Assert.AreEqual(TempExpected."Serial No.", WarehouseJournalLine."Serial No.", 'Serial tracking must reach the actual warehouse journal before registration.');
        Assert.AreEqual(TempExpected."Lot No.", WarehouseJournalLine."Lot No.", 'The associated lot must reach the same warehouse journal line.');
        Assert.AreEqual(WarehouseJournalLine."Entry Type"::Movement, WarehouseJournalLine."Entry Type", 'The scan must create a movement journal line.');
        WarehouseQuantity += WarehouseJournalLine."Qty. (Base)";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Activity-Register", OnBeforeCode, '', false, false)]
    local procedure ActivityBeforeRegistration(var WarehouseActivityLine: Record "Warehouse Activity Line")
    var
        ActivityLine: Record "Warehouse Activity Line";
        PackageHeader: Record "BET FN Package Header";
        PackageLine: Record "BET FN Package Line";
        ShipmentLine: Record "Warehouse Shipment Line";
        OriginBalances: Dictionary of [Text, Decimal];
        OriginKey: Text;
        OriginBalance: Decimal;
        OriginParts: JsonArray;
        PackageBaseQuantity: Decimal;
    begin
        if TargetTableId <> Database::"Warehouse Activity Line" then
            exit;
        ActivityLine.SetRange("Activity Type", WarehouseActivityLine."Activity Type");
        ActivityLine.SetRange("No.", WarehouseActivityLine."No.");
        ActivityLine.SetRange("Item No.", TempExpected."Item No.");
        ActivityLine.SetRange("Variant Code", TempExpected."Variant Code");
        ActivityLine.SetFilter("Qty. to Handle (Base)", '>0');
        Assert.IsTrue(ActivityLine.FindSet(), 'Picking must hand real unposted activity lines to registration.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", ActivityLine."Serial No.", 'The scanned serial must reach the actual unposted activity line.');
            Assert.AreEqual(TempExpected."Lot No.", ActivityLine."Lot No.", 'The associated lot must reach the same actual activity line.');
            Clear(OriginParts);
            OriginParts.Add(ActivityLine."Source Type");
            OriginParts.Add(ActivityLine."Source Subtype");
            OriginParts.Add(ActivityLine."Source No.");
            OriginParts.Add(ActivityLine."Source Line No.");
            OriginParts.Add(ActivityLine."Source Subline No.");
            OriginParts.Add(ActivityLine."Whse. Document Type".AsInteger());
            OriginParts.Add(ActivityLine."Whse. Document No.");
            OriginParts.Add(ActivityLine."Whse. Document Line No.");
            OriginParts.Add(ActivityLine."Serial No.");
            OriginParts.Add(ActivityLine."Lot No.");
            OriginParts.WriteTo(OriginKey);
            if not OriginBalances.Get(OriginKey, OriginBalance) then
                OriginBalance := 0;
            case ActivityLine."Action Type" of
                ActivityLine."Action Type"::Take:
                    begin
                        TakeQuantity += ActivityLine."Qty. to Handle (Base)";
                        OriginBalance += ActivityLine."Qty. to Handle (Base)";
                    end;
                ActivityLine."Action Type"::Place:
                    begin
                        PlaceQuantity += ActivityLine."Qty. to Handle (Base)";
                        OriginBalance -= ActivityLine."Qty. to Handle (Base)";
                    end;
            end;
            OriginBalances.Set(OriginKey, OriginBalance);
        until ActivityLine.Next() = 0;
        foreach OriginBalance in OriginBalances.Values() do
            Assert.AreEqual(0, OriginBalance, 'Take and Place must balance per actual source and shipment line, not merely per SKU.');
        PackageHeader.SetRange("Shipment No.", ActivityLine."Whse. Document No.");
        Assert.IsTrue(PackageHeader.FindFirst(), 'The scan must create the actual shipment package before registering its activity.');
        PackageLine.SetRange("Document No.", PackageHeader."No.");
        PackageLine.SetRange("Item No.", TempExpected."Item No.");
        PackageLine.SetRange("Variant Code", TempExpected."Variant Code");
        Assert.IsTrue(PackageLine.FindSet(), 'The scan must create actual package lines before registering its activity.');
        repeat
            Assert.AreEqual(TempExpected."Serial No.", PackageLine."Serial No.", 'The real package line must retain the same scanned serial as the activity.');
            Assert.AreEqual(TempExpected."Lot No.", PackageLine."Lot No.", 'The real package line must retain the same associated lot as the activity.');
            ShipmentLine.Get(PackageLine."Shipment No.", PackageLine."Shipment Line No.");
            PackageBaseQuantity += PackageLine.Quantity * ShipmentLine."Qty. per Unit of Measure";
        until PackageLine.Next() = 0;
        Assert.AreEqual(TakeQuantity, PackageBaseQuantity, 'The package must retain the cumulative base quantity handed to the actual activity.');
        PackageQuantity := PackageBaseQuantity;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET FN Posting Logistic Cor", OnBeforeCreateItemJnlLine, '', false, false)]
    local procedure CorrectionBeforeJournal(var LogisticCorrectionLine: Record "BET FN Logistic Correction Ln")
    begin
        if FailureMode = FailureMode::Correction then begin
            if LogisticCorrectionLine."Item No." <> TempExpected."Item No." then
                exit;
            FailureCalls += 1;
            if FailureCalls = 2 then begin
                AssertItemEntries("Item Ledger Entry Type"::"Negative Adjmt.", -TempExpected.Quantity, CorrectionPostingNo);
                Error(InjectedCorrectionFailureErr);
            end;
            exit;
        end;
        if TargetTableId <> Database::"BET FN Logistic Correction Ln" then
            exit;
        if LogisticCorrectionLine."Item No." <> TempExpected."Item No." then
            exit;
        CorrectionLine := LogisticCorrectionLine;
        CorrectionCalls += 1;
        Assert.AreEqual(TempExpected."Variant Code", CorrectionLine."Variant Code", 'The scan must create the correct real correction variant.');
        Assert.AreEqual(TempExpected."Serial No.", CorrectionLine."Serial No.", 'The scanned serial must reach the actual correction line before posting.');
        Assert.AreEqual(TempExpected."Lot No.", CorrectionLine."Lot No.", 'The associated lot must reach the same actual correction line before posting.');
        Assert.AreEqual(TempExpected.Quantity, CorrectionLine.Quantity, 'The scan must transfer its quantity to the real correction document.');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Post Line", OnBeforeRunWithCheck, '', false, false)]
    local procedure ItemJournalBeforePosting(var ItemJournalLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; CalledFromInvtPutawayPick: Boolean; CalledFromApplicationWorksheet: Boolean; PostponeReservationHandling: Boolean; var IsHandled: Boolean)
    begin
        if FailureMode = FailureMode::Correction then begin
            if ItemJournalLine."Item No." = TempExpected."Item No." then
                CorrectionPostingNo := ItemJournalLine."Document No.";
            exit;
        end;
        if TargetTableId <> Database::"BET FN Logistic Correction Ln" then
            exit;
        if ItemJournalLine."Item No." <> TempExpected."Item No." then
            exit;
        Assert.AreNotEqual('', CorrectionLine."Document No.", 'The item journal must originate from the actual correction handoff.');
        CorrectionPostingNo := ItemJournalLine."Document No.";
        Assert.AreEqual(CorrectionLine."Line No.", ItemJournalLine."Document Line No.", 'The item journal must retain its correction source-line reference.');
        Assert.AreEqual(TempExpected."Variant Code", ItemJournalLine."Variant Code", 'The actual item journal must retain the scanned variant.');
        Assert.AreEqual(TempExpected."Location Code", ItemJournalLine."Location Code", 'The actual item journal must retain the correction location.');
        if (ItemJournalLine."Serial No." <> TempExpected."Serial No.") or (ItemJournalLine."Lot No." <> TempExpected."Lot No.") then
            AssertSourceTracking(Database::"Item Journal Line", ItemJournalLine."Entry Type".AsInteger(), ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No.");
        Assert.AreEqual(ItemJournalLine."Entry Type"::"Negative Adjmt.", ItemJournalLine."Entry Type", 'The scan must hand a stock reduction to the item journal.');
        ItemJournalQuantity += Abs(ItemJournalLine."Quantity (Base)");
    end;
}