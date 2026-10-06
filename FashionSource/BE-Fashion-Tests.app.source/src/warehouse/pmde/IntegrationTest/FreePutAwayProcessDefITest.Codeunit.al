namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Setup;

/// <summary>
/// Integration tests for the Free Put-away process behind
/// BET FN MDE FreePutAway Pro Def.
///
/// These tests complement FreePutAwayProcessDefUTest. The unit tests cover the
/// interface contract in isolation (captions, slot ranges, guard behavior);
/// this codeunit covers what the unit tests explicitly excluded as
/// IntegrationTest scope: the BET FN MDE General Mgt.WhatIsScanned
/// classification branches and the resulting Scan State machine in
/// BET FN MDE Post Documents.ProcessInputFreePutAway, up to and including the
/// actual warehouse movement registered by RegisterBinMovement.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition (see
/// MDEFreePutAwayScenario), so the dispatch path of the Universal Scan Page is
/// part of what is under test, not bypassed.
///
/// Built on the same MDEFixture + real Purchase Order -> Warehouse Receipt
/// stocking approach established for FreeTakeProcessDefITest /
/// PutAwayProcessDefITest - see MDEFreePutAwayScenario's documentation comment
/// for the scan order (source bin -> GTIN -> target bin, the reverse field
/// mapping of FreeTake for "Transfer Bin Code"/"Bin Code") and for why no
/// separate "put into a source bin first" step is needed, same reasoning as
/// PutAway.
///
/// Scope note - what is still NOT covered here, and why:
///   - Process with an empty scan value: BET FN MDE General
///     Mgt.LookupWarehouseEmployee opens a Warehouse Employee lookup page
///     (Page.RunModal) whenever InputBarcode is empty. Excluded for the same
///     reason as FreeTake/PutAway: every scan below uses a non-empty value.
///   - ExecuteAction Action 1 "Bins" and Action 2 "Picture": Action 1 calls
///     BETFNMDEBinContents.RunModal() in every case (confirmed from BET FN MDE
///     General Mgt.SKUInformationShowBinsFromItemVariant's own source), Action
///     2 opens a modal picture page for every non-empty "Item No." (confirmed
///     from BET FN MDE FreePutAway Pro Def.ShowPicture's own source, which
///     exits early only for an empty "Item No."). Their remaining,
///     side-effect-free branches are already covered by
///     FreePutAwayProcessDefUTest.
///   - GetDisplayFieldValue Slot 1 success path: needs a User Setup record for
///     the current user, which is environment state this codeunit
///     deliberately does not manipulate (matches FreePutAwayProcessDefUTest's
///     own scope note). The Free Put-away flow itself never depends on it
///     here, because the location is scanned explicitly.
///   - The dead "else" branch inside ProcessInputFreePutAway's Scan State 2
///     case (BETFNMDEScannedValue not in [Bin, EAN]): unreachable in
///     practice, since HandleScanFieldValidateFreePutAway's own top-level
///     classification already restricts to [Location, Bin, EAN] before
///     ProcessInputFreePutAway is ever reached - any value that arrives here
///     is already guaranteed to be Bin or EAN.
///
/// Assumptions worth verifying once against the container (same category as
/// the assumptions already made in FreeTakeProcessDefITest /
/// PutAwayProcessDefITest):
///   - Posted Whse. Receipt Line."BET FN GTIN Code" is exactly Code[50] -
///     confirmed from source (field 5079221 in
///     BETFNPstdWhseRcptLnExt.TableExt.al, extending Posted Whse. Receipt
///     Line; same field PutAwayProcessDefITest already confirmed).
///   - Location."Receipt Bin Code" is populated by
///     WarehouseHelper.CreateAndSetMDEBins during test setup - confirmed from
///     that helper's own source, not by posting a warehouse receipt (same
///     confirmed fact, and same remaining unconfirmed standard-BC assumption
///     about defaulted Warehouse Receipt Line Bin Codes, as
///     PutAwayProcessDefITest).
///   - No message or confirm dialog surfaces from PurchaseScenario's posting
///     calls. If one does, the affected tests need a [HandlerFunctions]
///     attribute.
///
/// Test order follows the Free Put-away scan sequence, then the rejection cases.
/// </summary>
codeunit 92145 FreePutAwayProcessDefITest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        MDEFreePutAwayScenarioLib: Codeunit MDEFreePutAwayScenario;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        MDEBinContentAssertLib: Codeunit MDEBinContentAssert;
        MDEFixtureLib: Codeunit MDEFixture;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        IsInitialized: Boolean;
        InsufficientInventoryPatternTok: Label 'Insufficient inventory on bin "%1", location code "%2" for item no. "%3", variant code "%4"', Locked = true, Comment = '%1 = bin code, %2 = location code, %3 = item no., %4 = variant code';
        InsufficientInventoryNotReportedErr: Label 'The error text must report insufficient inventory for the Receipt Bin, item and variant. Expected to contain: "%1". Actual error text: "%2".', Comment = '%1 = expected substring, %2 = actual error text';
        InsufficientReceivedQtyForTestErr: Label 'Test precondition violated: received quantity %1 must be at least 2 so it can be put away twice.', Comment = '%1 = received quantity';
        // BETFNMDEGeneralMgt.CheckLocationMDEBuffer has no public getter for this
        // text (unlike GetMissingSourceBinErr/GetScanValueNotValid used below), so
        // the exact literal is duplicated here on purpose instead of matching a
        // loose substring.
        MissingLocationErr: Label 'Scan or select a location first', Locked = true;
        UnknownScanValuePrefixTok: Label 'UTESTNOMATCH', Locked = true;

    // ------------------------------------------------------------------
    // Scan sequence
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenLocationScanned_SetsLocationCodeAndProcessType()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] Scanning a location code the current user is a warehouse
        //            employee for resolves through LookupWarehouseEmployee and
        //            initializes the buffer as a Free Put-away process.

        // [GIVEN] A prepared Free Put-away location
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();

        // [WHEN] The location code is scanned
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [THEN] Location Code and Process Type are set, Scan State is still 0
        Assert.AreEqual(
            Location.Code,
            TempBETFNMDEProcess."Location Code",
            'Scanning the location must set the Location Code on the MDE buffer.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Free Put-away",
            TempBETFNMDEProcess."Process Type",
            'Scanning the location must initialize the buffer as a Free Put-away process.');
        Assert.AreEqual(
            0,
            TempBETFNMDEProcess."Scan State",
            'Scanning the location must leave the Scan State at 0.');
    end;

    [Test]
    procedure Process_WhenUnassignedExistingLocationIsScanned_ReturnsFalseWithError()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] A valid existing location without a Warehouse Employee
        //            mapping for the current user must not bypass the
        //            user-scoped location authorization.

        // [GIVEN] A valid location with no Warehouse Employee mapping
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, true, false, false, false, false);
        TempBETFNMDEProcess.Init();

        // [WHEN] The unassigned location code is scanned
        // [THEN] The scan is rejected and the process location stays empty
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, Location.Code, ErrorText),
            'A location not assigned to the current user must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetNoValidLocationError(),
            ErrorText,
            'The scan must report the invalid location error.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Location Code",
            'An unauthorized location must not be stored on the process.');
    end;

    [Test]
    procedure Process_WhenAssignedLocationIsNotBinMandatory_ReturnsFalseWithError()
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] A location assigned to the current user is still invalid
        //            for MDE when Bin Mandatory is disabled.

        // [GIVEN] A valid location without mandatory bins, assigned to the user
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        TempBETFNMDEProcess.Init();

        // [WHEN] The location code is scanned
        // [THEN] The scan is rejected without raising an exception
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, Location.Code, ErrorText),
            'A location without mandatory bins must be rejected.');

        // The standard Bin Mandatory validation is returned as scan error text
        Assert.IsTrue(
            StrPos(ErrorText, 'Bin Mandatory') > 0,
            'The rejected location scan must report the Bin Mandatory validation error.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Location Code",
            'A location without mandatory bins must not be stored on the process.');
    end;

    [Test]
    procedure Process_WhenInvalidLocationIsFollowedByValidLocation_RegistersValidLocationImmediately()
    var
        InvalidLocation: Record Location;
        ValidLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] A rejected location scan must not prevent the next valid
        //            location scan from being processed.

        // [GIVEN] An assigned location without mandatory bins and a valid MDE location
        Initialize();
        LibraryWarehouse.CreateLocationWMS(InvalidLocation, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, InvalidLocation.Code, false);
        ValidLocation := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        TempBETFNMDEProcess.Init();

        // [WHEN] The invalid location and then the valid location are scanned
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, InvalidLocation.Code, ErrorText),
            'The non-bin-mandatory location must be rejected.');
        Assert.IsTrue(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, ValidLocation.Code, ErrorText),
            'The valid location must be accepted immediately after a rejected scan.');

        // [THEN] The valid location is registered after the second scan
        Assert.AreEqual(
            ValidLocation.Code,
            TempBETFNMDEProcess."Location Code",
            'The valid location must be stored without requiring a repeated scan.');
    end;

    [Test]
    procedure Process_WhenSlotOneAndLocationIsPrePopulated_KeepsLocationAndReturnsDescription()
    var
        Location: Record Location;
        DefaultLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        DisplayValue: Text;
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 1 keeps exposing the pre-populated process location
        //            and scanned source-bin description, even when the current
        //            user's default location is different.

        // [GIVEN] A started Free Put-away process with distinct source-bin code
        //            and description values, plus a different default location
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        WarehouseEmployee.SetRange("User ID", UserId());
        WarehouseEmployee.SetRange(Default, true);
        WarehouseEmployee.ModifyAll(Default, false);
        LibraryWarehouse.CreateLocationWMS(DefaultLocation, true, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, DefaultLocation.Code, false);
        WarehouseEmployee.Default := true;
        WarehouseEmployee.Modify();
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        TempBETFNMDEProcess."Transfer Bin Code" := 'SOURCE-CODE';
        TempBETFNMDEProcess."Transfer Bin Scanned Descr." := 'Source description';

        // [WHEN] Slot 1 is rendered
        DisplayValue := FreePutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess);

        // [THEN] The existing process location is not replaced by the default
        //            location, and the display value uses the scanned description
        Assert.AreEqual(
            Location.Code,
            TempBETFNMDEProcess."Location Code",
            'GetDisplayFieldValue must not replace an existing process location with the user''s default location.');
        Assert.AreEqual(
            Location.Code + ' | Source description',
            DisplayValue,
            'Slot 1 must return Transfer Bin Scanned Descr., not Transfer Bin Code.');
    end;

    [Test]
    procedure Process_WhenSourceBinScanned_SetsTransferBinAndAdvancesScanState()
    var
        Location: Record Location;
        SourceBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] In Scan State 0 a scanned bin is taken as the source bin
        //            of the movement and stored in Transfer Bin Code. Any real
        //            bin works here (no stock needed), so a freshly created
        //            one is used rather than the location's Receipt Bin.

        // [GIVEN] A started Free Put-away process and a bin on the same location
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        SourceBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The source bin is scanned
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, SourceBin.Code);

        // [THEN] The bin is stored as the transfer (source) bin and the state advances to 1
        Assert.AreEqual(
            SourceBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The first scanned bin must be stored as the Transfer Bin Code (the source for Free Put-away).');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Bin Code",
            'The target Bin Code must still be empty after the source bin scan.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess.Quantity,
            'Quantity must default to 1 (GetInitQuantity()).');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'Scanning the source bin must advance the Scan State to 1.');
    end;

    [Test]
    procedure Process_WhenGTINScannedSecond_SetsItemFieldsAndAdvancesScanState()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SourceBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] In Scan State 1 a recognized GTIN resolves the
        //            item/variant and advances the Scan State to 2. No real
        //            received stock is needed here - only a scannable item/GTIN,
        //            since this test does not verify a registered movement.

        // [GIVEN] A started process with the source bin already scanned, and a scannable item
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        SourceBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, SourceBin.Code);

        // [WHEN] The GTIN is scanned
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] Item fields are set and the state advances to 2
        Assert.AreEqual(
            Item."No.",
            TempBETFNMDEProcess."Item No.",
            'The scanned GTIN must resolve to the correct Item No.');
        Assert.AreEqual(
            ItemVariant.Code,
            TempBETFNMDEProcess."Variant Code",
            'The scanned GTIN must resolve to the correct Variant Code.');
        Assert.AreEqual(
            GTINCode,
            TempBETFNMDEProcess.Barcode,
            'Barcode must be set to the scanned GTIN.');
        Assert.AreEqual(
            SourceBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The source bin must remain unchanged when the GTIN is scanned.');
        Assert.AreEqual(
            2,
            TempBETFNMDEProcess."Scan State",
            'Scanning the GTIN must advance the Scan State to 2.');
    end;

    [Test]
    procedure Process_WhenFullCycleCompleted_MovesInventoryFromSourceBinToTargetBin()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TargetBin: Record Bin;
        ReceiptBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[50];
        ReceivedQty: Decimal;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] A complete source-bin, GTIN, target-bin scan sequence
        //            registers a bin movement, so 1 unit actually leaves the
        //            location's Receipt Bin Code (used as the source) and
        //            arrives on the scanned target bin.

        // [GIVEN] A Free Put-away location with a target bin and a posted
        // receipt (stock lands in the Receipt Bin Code automatically)
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        TargetBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        ReceiptBin := MDEFreePutAwayScenarioLib.GetReceiptBin();
        ReceivedQty := MDEFreePutAwayScenarioLib.ReceiveStockForFreePutAway(Item, ItemVariant, GTINCode);

        // [WHEN] The location, the Receipt Bin as source, then one full
        // GTIN+TargetBin cycle, are scanned
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, ReceiptBin.Code);
        MDEFreePutAwayScenarioLib.ExecuteFreePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [THEN] 1 unit moved from the Receipt Bin to the target bin
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - 1);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 1);

        // [THEN] The buffer keeps the source and resets for the next cycle
        Assert.AreEqual(
            GTINCode,
            TempBETFNMDEProcess."Last Barcode Scanned",
            'The registered movement must record the scanned GTIN as the last barcode.');
        Assert.AreEqual(
            TargetBin.Code,
            TempBETFNMDEProcess."Last Bin Scanned",
            'The registered movement must record the target bin as the last scanned bin.');
        Assert.AreEqual(
            ReceiptBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The source bin must be kept after a registered movement, so further items can be put away without re-scanning it.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Bin Code",
            'The target Bin Code must be cleared after a registered movement.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess.Barcode,
            'Barcode must be cleared after a registered movement.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'After a registered movement, the Scan State must reset to 1 (expecting the next GTIN), not back to 0.');
    end;

    [Test]
    procedure Process_WhenSecondCycleScanned_MovesAnotherUnit()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TargetBin: Record Bin;
        ReceiptBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[50];
        ReceivedQty: Decimal;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] Since the source bin is kept after a registered movement,
        //            a second GTIN+TargetBin cycle on the same instance
        //            registers a further movement without re-scanning the
        //            source. Assumes the received quantity is at least 2 -
        //            guarded explicitly below.

        // [GIVEN] A completed Free Put-away cycle of 1 unit out of the received quantity
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        TargetBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        ReceiptBin := MDEFreePutAwayScenarioLib.GetReceiptBin();
        ReceivedQty := MDEFreePutAwayScenarioLib.ReceiveStockForFreePutAway(Item, ItemVariant, GTINCode);
        if ReceivedQty < 2 then
            Error(InsufficientReceivedQtyForTestErr, ReceivedQty);
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, ReceiptBin.Code);
        MDEFreePutAwayScenarioLib.ExecuteFreePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [WHEN] A second GTIN+TargetBin cycle is scanned, without re-scanning the source
        MDEFreePutAwayScenarioLib.ExecuteFreePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [THEN] A second unit was moved
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - 2);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 2);
    end;

    // ------------------------------------------------------------------
    // Rejected scans
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenBinScannedWithoutLocation_ReturnsFalseWithError()
    var
        SomeBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] ScanEANOrBin guards on CheckLocationMDEBuffer, so a bin
        //            scan without a location is rejected before
        //            BET FN MDE Post Documents is run at all.

        // [GIVEN] An empty MDE buffer and an existing bin
        Initialize();
        MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        SomeBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        TempBETFNMDEProcess.Init();

        // [WHEN] The bin is scanned without a Location Code on the buffer
        // [THEN] The scan is rejected and reports the missing location
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, SomeBin.Code, ErrorText),
            'A bin scan without a Location Code must be rejected.');
        Assert.AreEqual(
            MissingLocationErr,
            ErrorText,
            'The error text must report the missing location.');
    end;

    [Test]
    procedure Process_WhenGTINScannedBeforeSourceBin_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] In Scan State 0, ProcessSourceBinScanFreePutAway requires
        //            a Bin. A GTIN scanned before any source bin is rejected
        //            with GetMissingSourceBinErr() ('Please scan source bin first.').

        // [GIVEN] A started Free Put-away process and a scannable item, no source bin scanned yet
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The GTIN is scanned before any source bin
        // [THEN] The scan is rejected and reports the missing source bin
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan before any source bin must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetMissingSourceBinErr(),
            ErrorText,
            'The error text must report the missing source bin.');
    end;

    [Test]
    procedure Process_WhenBinScannedInsteadOfGTIN_ReturnsFalseWithError()
    var
        Location: Record Location;
        SourceBin: Record Bin;
        OtherBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] In Scan State 1, ProcessEANScanFreePutAway requires an
        //            EAN. A second bin scanned instead of a GTIN is rejected
        //            with GetScanEANFirstError() ('Please scan a GTIN code first').

        // [GIVEN] A started process with the source bin already scanned
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        SourceBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        OtherBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, SourceBin.Code);

        // [WHEN] Another bin is scanned instead of a GTIN
        // [THEN] The scan is rejected and reports that a GTIN is expected
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, OtherBin.Code, ErrorText),
            'A bin scan instead of a GTIN must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetScanEANFirstError(),
            ErrorText,
            'The error text must report that a GTIN is expected.');
    end;

    [Test]
    procedure Process_WhenQuantityExceedsAvailableInventory_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TargetBin: Record Bin;
        ReceiptBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[50];
        ReceivedQty: Decimal;
        ErrorText: Text;
        ExpectedErrorSubstring: Text;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] RegisterBinMovement compares the quantity on the buffer
        //            against the source bin's availability. Quantity is a
        //            user-editable field for this process (IsFieldRelevant
        //            returns FieldNo(Quantity)), and neither
        //            ProcessEANScanFreePutAway nor
        //            ProcessTargetBinScanFreePutAway resets it, so setting
        //            ReceivedQty + 1 between those two scans guarantees
        //            "exceeds available inventory" regardless of what the
        //            purchase order scenario actually received - the same
        //            technique FreeTakeProcessDefITest uses, and cheaper than
        //            emptying the Receipt Bin one 1-unit cycle at a time
        //            (received quantities are randomized up to 100). The error
        //            is raised inside BET FN MDE Post Documents, which
        //            ScanEANOrBin runs via Codeunit.Run - so it surfaces as
        //            ErrorText, not as an uncaught error.

        // [GIVEN] A Free Put-away process with the received quantity in the
        // Receipt Bin, source bin and GTIN already scanned
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        TargetBin := MDEFreePutAwayScenarioLib.CreateFreePutAwayTargetBin();
        ReceiptBin := MDEFreePutAwayScenarioLib.GetReceiptBin();
        ReceivedQty := MDEFreePutAwayScenarioLib.ReceiveStockForFreePutAway(Item, ItemVariant, GTINCode);
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, ReceiptBin.Code);
        MDEFreePutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [WHEN] A quantity one above the available amount is put away
        TempBETFNMDEProcess.Quantity := ReceivedQty + 1;

        // [THEN] The target bin scan is rejected and no stock is moved
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, TargetBin.Code, ErrorText),
            'A quantity above the Receipt Bin availability must be rejected.');
        ExpectedErrorSubstring := StrSubstNo(InsufficientInventoryPatternTok, ReceiptBin.Code, Location.Code, Item."No.", ItemVariant.Code);
        Assert.IsTrue(
            StrPos(ErrorText, ExpectedErrorSubstring) > 0,
            StrSubstNo(InsufficientInventoryNotReportedErr, ExpectedErrorSubstring, ErrorText));
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, ReceivedQty);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 0);
    end;

    [Test]
    procedure Process_WhenScanValueIsUnknown_ReturnsFalseWithError()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
        UnknownScanValue: Text;
        MaxScanValueLength: Integer;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] HandleScanFieldValidateFreePutAway only accepts Bin, EAN
        //            and Location, regardless of Scan State. A value
        //            WhatIsScanned cannot classify is rejected before
        //            BET FN MDE Post Documents is involved at all.

        // [GIVEN] A started Free Put-away process and a value generated per run,
        // so no pre-existing record can accidentally classify it: the non-numeric
        // prefix rules out the Quantity branch and the length rules out Location
        // Code and Item "Shelf No."
        Initialize();
        Location := MDEFreePutAwayScenarioLib.SetupFreePutAwayEnvironment();
        // CheckScanValueFormat does not expose its own upper limit as a constant, so it is mirrored here.
        MaxScanValueLength := 20;
        UnknownScanValue := CopyStr(UnknownScanValuePrefixTok + DelChr(UpperCase(Format(CreateGuid())), '=', '{}-'), 1, MaxScanValueLength);
        MDEFreePutAwayScenarioLib.StartFreePutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] An unclassifiable value is scanned
        // [THEN] The scan is rejected and reports an invalid barcode
        Assert.IsFalse(
            MDEFreePutAwayScenarioLib.Scan(TempBETFNMDEProcess, UnknownScanValue, ErrorText),
            'An unclassifiable scan value must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetScanValueNotValid(UnknownScanValue),
            ErrorText,
            'The error text must report an invalid barcode.');
    end;

    // ------------------------------------------------------------------
    // Test fixture
    // ------------------------------------------------------------------

    local procedure Initialize()
    begin
        if IsInitialized then
            exit;

        MDEFixtureLib.InitializeMDETestEnvironment();

        IsInitialized := true;
    end;
}
