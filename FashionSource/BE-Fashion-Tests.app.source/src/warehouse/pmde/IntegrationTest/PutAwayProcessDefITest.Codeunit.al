namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;

/// <summary>
/// Integration tests for the PutAway (from Receipt) process behind
/// BET FN MDE PutAway Process Def.
///
/// These tests complement PutAwayProcessDefUTest. The unit tests cover the
/// interface contract in isolation (captions, slot ranges, guard behavior,
/// plus the five Process scenarios already verified against the real
/// BET FN MDE Put Away Mgt source); this codeunit covers what the unit tests
/// explicitly excluded as IntegrationTest scope: the
/// BET FN MDE General Mgt.WhatIsScanned classification branches and the
/// resulting Scan State machine in
/// BET FN MDE Post Documents.ProcessInputPutAwayWhseReceipt, up to and
/// including the actual warehouse movement registered by RegisterBinMovement.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition (see
/// MDEPutAwayScenario), so the dispatch path of the Universal Scan Page is part
/// of what is under test, not bypassed. The location is scanned as a real,
/// non-empty Warehouse-Employee-backed value (rather than assigning
/// TempBETFNMDEProcess."Location Code" directly, the way
/// MDEScenario.InitializeMDEPutAway does for its own setup purposes elsewhere)
/// so that BET FN MDE Put Away Mgt.ScanLocation's own logic is exercised here
/// too, not bypassed.
///
/// Built on the same MDEFixture + real Purchase Order -> Warehouse Receipt
/// stocking approach established for FreeTakeProcessDefITest - see
/// MDEPutAwayScenario's documentation comment for why PutAway's own stocking
/// is simpler (no separate "put into a source bin first" step needed, unlike
/// FreeTake).
///
/// Scope note - what is still NOT covered here, and why:
///   - Process with an empty scan value: both branches
///     (BET FN MDE Put Away Mgt.ScanLocation with Value = '' and an
///     already-existing Location Code, or BET FN MDE General
///     Mgt.LookupWarehouseEmployee with an empty barcode when no Location Code
///     is set yet) either open a Warehouse Employee lookup page or a put-away
///     document selection page depending on state - excluded for the same
///     reason as FreeTake: every scan below uses a non-empty value.
///   - The document-based put-away path (NeedsPutAwayDocSelection /
///     ScanPutAwayDocument / RegisterPutAwayDocument): unreachable here, since
///     the shared location has "Use Put-away Worksheet" = true - see
///     MDEPutAwayScenario's documentation comment. Would need a second
///     location configured with that flag off, plus a real put-away
///     Warehouse Activity Header, to exercise instead.
///   - ExecuteAction Action 1 "Bins" and Action 2 "Picture": both open modal
///     pages unconditionally (confirmed from BET FN MDE General
///     Mgt.SKUInformationShowBinsFromItemVariant's and
///     BET FN MDE PutAway Process Def.ShowPicture's own sources) - already
///     covered at UnitTest level for their side-effect-free branches.
///   - ExecuteAction Action 3 "Change Location": always resets Location Code
///     to '' then scans an empty value, which always reaches the same
///     blocking Warehouse Employee lookup page. Not unit- or
///     integration-testable without a ModalPageHandler.
///   - GetDisplayFieldValue Slot 1 success path: needs a User Setup record for
///     the current user, which is environment state this codeunit
///     deliberately does not manipulate (matches PutAwayProcessDefUTest's own
///     scope note). The PutAway flow itself never depends on it here, because
///     the location is scanned explicitly.
///
/// Assumptions worth verifying once against the container (same category as
/// the sentinel-code and field-length assumptions already made in
/// FreeTakeProcessDefITest / MDEFreeTakeScenario):
///   - Posted Whse. Receipt Line."BET FN GTIN Code" is exactly Code[50] -
///     confirmed from source (field 5079221 in
///     BETFNPstdWhseRcptLnExt.TableExt.al, extending Posted Whse. Receipt
///     Line).
///   - Location."Receipt Bin Code" is populated by
///     WarehouseHelper.CreateAndSetMDEBins during test setup - confirmed from
///     that helper's own source (it explicitly calls
///     Location.Validate("Receipt Bin Code", Bin.Code)). What is NOT
///     confirmed from source in this workspace (Microsoft's Base Application
///     is only available here as a compiled package, not AL source) is that
///     posting a warehouse receipt for this Bin Mandatory / Directed
///     Put-away and Pick location automatically defaults the created
///     Warehouse Receipt Line's "Bin Code" to that already-set "Receipt Bin
///     Code" - standard, well-established Business Central behavior, but
///     not something quoted from source here.
///   - No message or confirm dialog surfaces from PurchaseScenario's posting
///     calls. If one does, the affected tests need a [HandlerFunctions]
///     attribute.
///
/// Test order follows the PutAway scan sequence, then the rejection cases.
/// </summary>
codeunit 92143 PutAwayProcessDefITest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        MDEPutAwayScenarioLib: Codeunit MDEPutAwayScenario;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        MDEBinContentAssertLib: Codeunit MDEBinContentAssert;
        MDEFixtureLib: Codeunit MDEFixture;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        IsInitialized: Boolean;
        InsufficientInventoryPatternTok: Label 'Insufficient inventory on bin "%1", location code "%2" for item no. "%3", variant code "%4"', Locked = true, Comment = '%1 = bin code, %2 = location code, %3 = item no., %4 = variant code';
        InsufficientReceivedQtyForTestErr: Label 'Test precondition violated: received quantity %1 must be at least 2 so it can be taken twice.', Comment = '%1 = received quantity';
        UnknownScanValueTok: Label 'UTESTNOMATCH', Locked = true;

    // ------------------------------------------------------------------
    // Scan sequence
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenLocationScanned_SetsLocationCodeAndProcessType()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] Scanning a location code the current user is a warehouse
        //            employee for resolves through LookupWarehouseEmployee and
        //            initializes the buffer as a PutAway process. The location
        //            uses the Put-away Worksheet, so no document-selection
        //            branch is reached.

        // [GIVEN] A prepared PutAway location
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();

        // [WHEN] The location code is scanned
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [THEN] Location Code and Process Type are set, Scan State is still 0
        Assert.AreEqual(
            Location.Code,
            TempBETFNMDEProcess."Location Code",
            'Scanning the location must set the Location Code on the MDE buffer.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt",
            TempBETFNMDEProcess."Process Type",
            'Scanning the location must initialize the buffer as a PutAway process.');
        Assert.AreEqual(
            0,
            TempBETFNMDEProcess."Scan State",
            'Scanning the location must leave the Scan State at 0.');
    end;

    [Test]
    procedure Process_WhenGTINScannedFirst_SetsItemFieldsAndAdvancesScanState()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] In Scan State 0, PutAway expects a GTIN first (unlike
        //            FreeTake, which expects a bin first). A recognized GTIN
        //            resolves the item/variant, clears the Bin Code, and
        //            advances the Scan State to 1. No real received stock is
        //            needed here - only a scannable item/GTIN, since this test
        //            does not verify a registered movement.

        // [GIVEN] A started PutAway process and a scannable item
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The GTIN is scanned
        MDEPutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] Item fields are set and the state advances to 1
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
            '',
            TempBETFNMDEProcess."Bin Code",
            'Bin Code must be cleared after the GTIN scan.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess.Quantity,
            'Quantity must default to 1 (GetInitQuantity()).');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'Scanning the GTIN must advance the Scan State to 1.');
    end;

    [Test]
    procedure Process_WhenFullPutAwayCycleCompleted_MovesInventoryFromReceiptBinToTargetBin()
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
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] A complete GTIN+Bin scan cycle registers a bin movement,
        //            so 1 unit actually leaves the location's Receipt Bin Code
        //            and arrives on the scanned target bin.

        // [GIVEN] A PutAway location with a target bin and a posted receipt
        // (stock lands in the Receipt Bin Code automatically)
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        TargetBin := MDEPutAwayScenarioLib.CreatePutAwayTargetBin();
        ReceiptBin.Get(Location.Code, Location."Receipt Bin Code");
        ReceivedQty := MDEPutAwayScenarioLib.ReceiveStockForPutAway(Item, ItemVariant, GTINCode);

        // [WHEN] The location, then one full GTIN+Bin cycle, is scanned
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEPutAwayScenarioLib.ExecutePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [THEN] 1 unit moved from the Receipt Bin to the target bin
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - 1);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 1);

        // [THEN] The buffer records the scan and resets for the next cycle
        Assert.AreEqual(
            GTINCode,
            TempBETFNMDEProcess."Last Barcode Scanned",
            'The registered movement must record the scanned GTIN as the last barcode.');
        Assert.AreEqual(
            TargetBin.Code,
            TempBETFNMDEProcess."Last Bin Scanned",
            'The registered movement must record the target bin as the last scanned bin.');
        Assert.AreEqual(
            0,
            TempBETFNMDEProcess."Scan State",
            'After a registered movement, the Scan State must reset to 0 for the next GTIN.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess.Barcode,
            'Barcode must be cleared after a registered movement.');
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
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] Since each cycle only ever moves 1 unit
        //            (GetInitQuantity() = 1), a second GTIN+Bin cycle on the
        //            same instance registers a further, independent movement.
        //            Assumes the received quantity is at least 2 - guarded
        //            explicitly below rather than left as a silent assumption.

        // [GIVEN] A completed PutAway cycle of 1 unit out of the received quantity
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        TargetBin := MDEPutAwayScenarioLib.CreatePutAwayTargetBin();
        ReceiptBin.Get(Location.Code, Location."Receipt Bin Code");
        ReceivedQty := MDEPutAwayScenarioLib.ReceiveStockForPutAway(Item, ItemVariant, GTINCode);
        if ReceivedQty < 2 then
            Error(InsufficientReceivedQtyForTestErr, ReceivedQty);
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEPutAwayScenarioLib.ExecutePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [WHEN] A second GTIN+Bin cycle is scanned into the same target bin
        MDEPutAwayScenarioLib.ExecutePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [THEN] A second unit was moved
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - 2);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 2);
    end;

    // ------------------------------------------------------------------
    // Rejected scans
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenBinScannedBeforeGTIN_ReturnsFalseWithError()
    var
        Location: Record Location;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] In Scan State 0, ProcessInputPutAwayWhseReceipt requires a
        //            GTIN. A bin scanned before any GTIN is rejected with
        //            GetScanEANFirstError() ('Please scan an GTIN code first').

        // [GIVEN] A started PutAway process and an existing bin, no GTIN scanned yet
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        TargetBin := MDEPutAwayScenarioLib.CreatePutAwayTargetBin();
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The bin is scanned before any GTIN
        // [THEN] The scan is rejected and reports the missing GTIN
        Assert.IsFalse(
            MDEPutAwayScenarioLib.Scan(TempBETFNMDEProcess, TargetBin.Code, ErrorText),
            'A bin scan before any GTIN must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetScanEANFirstError(),
            ErrorText,
            'The error text must report that a GTIN must be scanned first.');
    end;

    [Test]
    procedure Process_WhenSecondGTINScannedInsteadOfBin_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] In Scan State 1, ProcessInputPutAwayWhseReceipt requires a
        //            Bin. Scanning the same GTIN again (still classified as
        //            EAN, not Bin) is rejected with GetScanBinFirst()
        //            ('Wrong Input. Scan the GTIN again.' - the message text
        //            itself refers to the GTIN despite asking for a bin; that
        //            wording comes from the SUT, not from this test). No real
        //            received stock is needed, since the rejection happens
        //            before RegisterBinMovement.

        // [GIVEN] A started process with the GTIN already scanned once
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);
        MDEPutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [WHEN] The GTIN is scanned again instead of a bin
        // [THEN] The scan is rejected and reports that a bin is expected
        Assert.IsFalse(
            MDEPutAwayScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A second GTIN scan instead of a bin must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetScanBinFirst(),
            ErrorText,
            'The error text must report that a bin is expected.');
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
        ReceivedQtyInt: Integer;
        ErrorText: Text;
        I: Integer;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] RegisterBinMovement compares the fixed 1-unit-per-cycle
        //            quantity against the Receipt Bin's remaining availability.
        //            Running exactly ReceivedQty successful cycles first
        //            (each moving 1 unit) leaves 0 available, so one more
        //            cycle is guaranteed to be rejected regardless of what the
        //            purchase order scenario actually received. The error is
        //            raised inside BET FN MDE Post Documents, which
        //            ScanEANAndBin runs via Codeunit.Run - so it surfaces as
        //            ErrorText, not as an uncaught error.

        // [GIVEN] A PutAway location with the entire received quantity already
        // moved out of the Receipt Bin
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        TargetBin := MDEPutAwayScenarioLib.CreatePutAwayTargetBin();
        ReceiptBin.Get(Location.Code, Location."Receipt Bin Code");
        ReceivedQty := MDEPutAwayScenarioLib.ReceiveStockForPutAway(Item, ItemVariant, GTINCode);
        // Received quantities from a posted receipt are whole units (each MDE
        // PutAway cycle only ever moves exactly 1), so rounding to the nearest
        // integer here does not lose information - it only satisfies the
        // for-loop bound's type.
        ReceivedQtyInt := Round(ReceivedQty, 1, '=');
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);
        for I := 1 to ReceivedQtyInt do
            MDEPutAwayScenarioLib.ExecutePutAwayCycle(TempBETFNMDEProcess, GTINCode, TargetBin.Code);

        // [WHEN] One more GTIN+Bin cycle is attempted with nothing left in the Receipt Bin
        MDEPutAwayScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] The bin scan is rejected and no further stock is moved
        Assert.IsFalse(
            MDEPutAwayScenarioLib.Scan(TempBETFNMDEProcess, TargetBin.Code, ErrorText),
            'A cycle beyond the available Receipt Bin quantity must be rejected.');
        Assert.IsTrue(
            StrPos(ErrorText, StrSubstNo(InsufficientInventoryPatternTok, ReceiptBin.Code, Location.Code, Item."No.", ItemVariant.Code)) > 0,
            'The error text must report insufficient inventory for the Receipt Bin, item and variant.');
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, ReceiptBin.Code, Item."No.", ItemVariant.Code, 0);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, ReceivedQty);
    end;

    [Test]
    procedure Process_WhenScanValueIsUnknown_ReturnsFalseWithError()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
        UnknownScanErr: Label 'Put-away %1 in location %2 does not recognize scan %3. Check the existing identity or item reference.', Comment = '%1 = document, %2 = location, %3 = scan', Locked = true;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] An unknown item identity or reference is rejected by
        //            ResolvePutAwayItemScan with the document, location and
        //            complete scan value before posting is invoked.

        // [GIVEN] A started PutAway process
        Initialize();
        Location := MDEPutAwayScenarioLib.SetupPutAwayEnvironment();
        MDEPutAwayScenarioLib.StartPutAwayProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] An unclassifiable value is scanned
        // [THEN] The scan is rejected with the exact contextual error
        Assert.IsFalse(
            MDEPutAwayScenarioLib.Scan(TempBETFNMDEProcess, UnknownScanValueTok, ErrorText),
            'An unclassifiable scan value must be rejected.');
        Assert.AreEqual(
            StrSubstNo(UnknownScanErr, TempBETFNMDEProcess."Source Document No.", Location.Code, UnknownScanValueTok),
            ErrorText,
            'The error text must identify the put-away document, location and unknown scan value.');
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
