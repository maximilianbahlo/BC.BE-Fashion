namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Structure;
using Microsoft.Warehouse.Setup;

/// <summary>
/// Integration tests for the Free Take process behind BET FN MDE FreeTake Pro Def.
///
/// These tests complement FreeTakeProcessDefUTest. The unit tests cover the
/// interface contract in isolation (captions, slot ranges, guard behavior); this
/// codeunit covers what the unit tests explicitly excluded as
/// IntegrationTest scope: the BET FN MDE General Mgt.WhatIsScanned classification
/// branches and the resulting Scan State machine in
/// BET FN MDE Post Documents.ProcessInputFreeTake, up to and including the actual
/// warehouse movement registered by RegisterBinMovement.
///
/// Scans are routed through the Interface BETFNScanProcessDefinition (see
/// MDEFreeTakeScenario), so the dispatch path of the Universal Scan Page is part
/// of what is under test, not bypassed.
///
/// Stock history: the movement tests originally stocked a freshly created bin
/// directly via a Warehouse Item Journal posting (WarehouseHelper.
/// UpdateInventoryInBinUsingWhseJournal), which never produced queryable Bin
/// Content in this project - confirmed by breakpoints and diagnostic Error()
/// calls, but the root cause was never found. Rebuilt to instead go through
/// MDEFreeTakeScenario.ReceiveAndPutAwayStock, the same Purchase Order ->
/// Warehouse Receipt -> PutAway flow the existing "MDE ITest" codeunit's PutAway
/// test uses and verifies successfully. Since that flow does not expose a
/// quantity parameter, tests read the actual received quantity back (via
/// ReceiveAndPutAwayStock's return value) instead of assuming a fixed number.
///
/// An Initialize() fixture was also added, calling the shared
/// MDEFixture.InitializeMDETestEnvironment() (LazySetupFixture.Run(), BET FN
/// Fashion Initialize.EnableDefaultFNChecks(), the Fashion Setup Allocations no.
/// series, the MDE Default Shipping Unit, and the two sales price checks) -
/// centralized in that Fixture-role codeunit instead of duplicated here, so
/// this codeunit and "MDE ITest" share one implementation. It is called as the
/// first line of every [Test] procedure below, including the ones that do not
/// obviously need it, for consistency with that established pattern.
///
/// Scope note - what is still NOT covered here, and why:
///   - Process with an empty scan value: BET FN MDE General
///     Mgt.LookupWarehouseEmployee opens a Warehouse Employee lookup page
///     (Page.RunModal) whenever InputBarcode is empty. Coverable with a
///     [ModalPageHandler], but deliberately left out here so this codeunit has no
///     handler dependencies at all - every scan below uses a non-empty value and
///     therefore takes the Get() branch.
///   - ExecuteAction Action 1 "Bins" and Action 2 "Picture": Action 1 calls
///     BETFNMDEBinContents.RunModal() in every case, Action 2 opens a modal
///     picture page for every non-empty "Last Item No. Scanned" (both
///     confirmed from their own sources). Only their side-effect-free branches
///     are reachable without a handler, and those are already covered by
///     FreeTakeProcessDefUTest.
///   - GetDisplayFieldValue Slot 1: needs a User Setup record plus a default
///     Warehouse Employee record for the current user
///     (BET FN MDE General Mgt.GetUserLocation), which is environment state this
///     codeunit deliberately does not manipulate. The Free Take flow itself never
///     depends on it, because the location is scanned explicitly.
///
/// Assumptions worth verifying once against the container:
///   - No message or confirm dialog surfaces from PurchaseScenario's posting
///     calls or from MDEScenario.ProcessPutAway. If one does, the affected
///     tests need a [HandlerFunctions] attribute.
///
/// Confirmed from source (kept here because the tests below rely on them):
///   - PurchaseScenario.CreateSingleLinePurchaseOrder creates its own item via
///     InventoryScenario.CreateItemWithSingleVariant, so the received item
///     always has a variant, and every call receives a distinct item - which is
///     what makes the absolute Bin Content quantities asserted below stable
///     even though Scan() commits and the tests therefore share one database
///     state. Its blank third parameter is the vendor no.; blank means "create
///     a new vendor". ReceiveAndPutAwayStock still raises a clear, named error
///     instead of a cryptic Record.Get() failure if this ever changes.
///   - The same helper sizes its purchase line with
///     LibraryRandom.RandIntInRange(5, 100), so the "at least 2" precondition of
///     Process_WhenSecondMovementScanned_KeepsBinsAndMovesAgain always holds;
///     the explicit guard in that test only makes the dependency fail loudly
///     rather than mysteriously.
///
/// Test order follows the Free Take scan sequence, then the rejection cases.
/// </summary>
codeunit 92138 FreeTakeProcessDefITest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        MDEFreeTakeScenarioLib: Codeunit MDEFreeTakeScenario;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        MDEBinContentAssertLib: Codeunit MDEBinContentAssert;
        MDEFixtureLib: Codeunit MDEFixture;
        BETFNMDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        IsInitialized: Boolean;
        // BETFNMDEGeneralMgt.CheckLocationMDEBuffer has no public getter for this
        // text (unlike GetMissingSourceBinErr/GetScanValueNotValid used below), so
        // the exact literal is duplicated here on purpose instead of matching a
        // loose substring.
        MissingLocationErr: Label 'Scan or select a location first', Locked = true;
        // Mirrors the shared prefix of BET FN MDE Post Documents' MissingInvBinContErr/
        // MissingInvErr - the two labels differ only in an appended "with inventory ..."
        // clause depending on whether a Bin Content record exists at all, so only the
        // shared, parameterized prefix (including the actual bin/location/item/variant)
        // is asserted against.
        InsufficientInventoryPatternTok: Label 'Insufficient inventory on bin "%1", location code "%2" for item no. "%3", variant code "%4"', Locked = true, Comment = '%1 = bin code, %2 = location code, %3 = item no., %4 = variant code';
        InsufficientInventoryNotReportedErr: Label 'The error text must report insufficient inventory for the scanned source bin, item and variant. Expected to contain: "%1". Actual error text: "%2".', Comment = '%1 = expected substring, %2 = actual error text';
        UnknownScanValuePrefixTok: Label 'UTESTNOMATCH', Locked = true;
        InsufficientReceivedQtyForTestErr: Label 'Test precondition violated: received quantity %1 must be at least 2 so it can be taken twice.', Comment = '%1 = received quantity';

    // ------------------------------------------------------------------
    // Scan sequence
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenLocationScanned_SetsLocationCodeAndProcessType()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] Scanning a location code the current user is a warehouse
        //            employee for resolves through LookupWarehouseEmployee and
        //            initializes the buffer as a Free Take process.

        // [GIVEN] A prepared Free Take location
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();

        // [WHEN] The location code is scanned
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);

        // [THEN] Location Code and Process Type are set, Scan State is still 0
        Assert.AreEqual(
            Location.Code,
            TempBETFNMDEProcess."Location Code",
            'Scanning the location must set the Location Code on the MDE buffer.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Free Take",
            TempBETFNMDEProcess."Process Type",
            'Scanning the location must initialize the buffer as a Free Take process.');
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
        // [FEATURE] [FreeTake] [Process]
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
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, Location.Code, ErrorText),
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
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] A location assigned to the current user is still invalid
        //            for MDE when Bin Mandatory is disabled.

        // [GIVEN] A valid location without mandatory bins, assigned to the user
        Initialize();
        LibraryWarehouse.CreateLocationWMS(Location, false, false, false, false, false);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] The location code is rejected with the standard Bin Mandatory validation
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, Location.Code, ErrorText),
            'A location without mandatory bins must be rejected.');
        Assert.IsTrue(
            StrPos(ErrorText, 'Bin Mandatory') > 0,
            'The rejected location scan must report the Bin Mandatory validation error.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Location Code",
            'A location without mandatory bins must not be stored on the process.');
    end;

    [Test]
    procedure Process_WhenTargetBinScanned_SetsTransferBinAndAdvancesScanState()
    var
        Location: Record Location;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] In Scan State 0 a scanned bin is taken as the target bin of
        //            the movement and stored in Transfer Bin Code.

        // [GIVEN] A started Free Take process and a bin on the same location
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The target bin is scanned
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, TargetBin.Code);

        // [THEN] The bin is stored as the transfer bin and the state advances to 1
        Assert.AreEqual(
            TargetBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The first scanned bin must be stored as the Transfer Bin Code.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Bin Code",
            'The source Bin Code must still be empty after the target bin scan.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'Scanning the target bin must advance the Scan State to 1.');
    end;

    [Test]
    procedure Process_WhenSourceBinScanned_SetsBinCodeAndAdvancesScanState()
    var
        Location: Record Location;
        SourceBin: Record Bin;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] In Scan State 1 a scanned bin is taken as the source bin of
        //            the movement and stored in Bin Code.

        // [GIVEN] A started Free Take process with the target bin already scanned
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        SourceBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, TargetBin.Code);

        // [WHEN] The source bin is scanned
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, SourceBin.Code);

        // [THEN] The bin is stored as the source bin and the state advances to 2
        Assert.AreEqual(
            SourceBin.Code,
            TempBETFNMDEProcess."Bin Code",
            'The second scanned bin must be stored as the source Bin Code.');
        Assert.AreEqual(
            TargetBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The target bin must remain unchanged when the source bin is scanned.');
        Assert.AreEqual(
            2,
            TempBETFNMDEProcess."Scan State",
            'Scanning the source bin must advance the Scan State to 2.');
    end;

    [Test]
    procedure Process_WhenFullScanSequenceCompleted_MovesInventoryToTargetBin()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SourceBin: Record Bin;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ReceivedQty: Decimal;
        TakeQty: Decimal;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] A complete scan sequence (location, target bin, source bin,
        //            GTIN) registers a bin movement, so the scanned quantity
        //            actually leaves the source bin and arrives on the target bin.

        // [GIVEN] A Free Take location with two bins and a posted receipt put
        // away into the source bin
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        SourceBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        ReceivedQty := MDEFreeTakeScenarioLib.ReceiveAndPutAwayStock(Item, ItemVariant, SourceBin, GTINCode);
        TakeQty := 1;

        // [WHEN] The full scan sequence is processed for a quantity of 1
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreeTakeScenarioLib.ExecuteFreeTakeMovement(TempBETFNMDEProcess, TargetBin.Code, SourceBin.Code, GTINCode, TakeQty);

        // [THEN] TakeQty moved from the source bin to the target bin
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, SourceBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - TakeQty);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, TakeQty);

        // [THEN] The buffer records the scan for the display fields
        Assert.AreEqual(
            GTINCode,
            TempBETFNMDEProcess."Last Barcode Scanned",
            'The registered movement must record the scanned GTIN as the last barcode.');
        Assert.AreEqual(
            SourceBin.Code,
            TempBETFNMDEProcess."Last Bin Scanned",
            'The registered movement must record the source bin as the last scanned bin.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'After a registered movement, the Scan State must reset to 1 - this is what lets the next GTIN scan alone register a further movement.');
    end;

    [Test]
    procedure Process_WhenSecondMovementScanned_KeepsBinsAndMovesAgain()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SourceBin: Record Bin;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ReceivedQty: Decimal;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] After a registered movement ProcessInputFreeTake resets the
        //            Scan State to 1 and deliberately keeps both bins, so the next
        //            GTIN scan alone registers a further movement. This is the
        //            behavior the "nach Buchung sollen Stellplaetze stehen bleiben"
        //            comment in BET FN MDE Post Documents describes.
        //            The received quantity is always at least 5 - see the
        //            confirmed note in this codeunit's documentation comment; the
        //            guard below only makes that dependency fail loudly.

        // [GIVEN] A completed Free Take movement of 1 pc out of the received quantity
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        SourceBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        ReceivedQty := MDEFreeTakeScenarioLib.ReceiveAndPutAwayStock(Item, ItemVariant, SourceBin, GTINCode);
        if ReceivedQty < 2 then
            Error(InsufficientReceivedQtyForTestErr, ReceivedQty);
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreeTakeScenarioLib.ExecuteFreeTakeMovement(TempBETFNMDEProcess, TargetBin.Code, SourceBin.Code, GTINCode, 1);

        // [WHEN] Only the GTIN is scanned again
        TempBETFNMDEProcess.Quantity := 1;
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] A second movement was registered without re-scanning the bins
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, SourceBin.Code, Item."No.", ItemVariant.Code, ReceivedQty - 2);
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, TargetBin.Code, Item."No.", ItemVariant.Code, 2);

        // [THEN] Both bins are still on the buffer, ready for the next GTIN
        Assert.AreEqual(
            TargetBin.Code,
            TempBETFNMDEProcess."Transfer Bin Code",
            'The target bin must be kept after a registered movement.');
        Assert.AreEqual(
            SourceBin.Code,
            TempBETFNMDEProcess."Bin Code",
            'The source bin must be kept after a registered movement.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess."Scan State",
            'The Scan State must stay at 1 after a further registered movement.');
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
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] ScanEANOrBin guards on CheckLocationMDEBuffer, so a bin scan
        //            without a location is rejected before any processing.

        // [GIVEN] An empty MDE buffer and an existing bin
        Initialize();
        MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        SomeBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        TempBETFNMDEProcess.Init();

        // [WHEN] The bin is scanned without a Location Code on the buffer
        // [THEN] The scan is rejected and reports the missing location
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, SomeBin.Code, ErrorText),
            'A bin scan without a Location Code must be rejected.');
        Assert.AreEqual(
            MissingLocationErr,
            ErrorText,
            'The error text must report the missing location.');
    end;

    [Test]
    procedure Process_WhenGTINScannedBeforeTargetBin_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] In Scan State 0 ProcessInputFreeTake requires a Bin. A GTIN
        //            scanned before any target bin is rejected with
        //            GetMissingTargetBinErr() ('Please scan target bin first.').

        // [GIVEN] A started Free Take process and a scannable item, no bin scanned yet
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The GTIN is scanned before any bin
        // [THEN] The scan is rejected and reports the missing target bin
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan before any target bin must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetMissingTargetBinErr(),
            ErrorText,
            'The error text must report the missing target bin.');
    end;

    [Test]
    procedure Process_WhenGTINScannedWithoutSourceBin_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] ProcessEANScanFreeTake requires both bins before an item can
        //            be booked. In Scan State 1 the source bin is still missing.
        //            No real stock is needed here - only a scannable item/GTIN,
        //            since the rejection happens before RegisterBinMovement.

        // [GIVEN] A started process with only the target bin scanned
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, TargetBin.Code);

        // [WHEN] The GTIN is scanned before the source bin
        // [THEN] The scan is rejected and reports the missing source bin
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan without a source bin must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetMissingSourceBinErr(),
            ErrorText,
            'The error text must report the missing source bin.');
    end;

    [Test]
    procedure Process_WhenQuantityExceedsAvailableInventory_ReturnsFalseWithError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SourceBin: Record Bin;
        TargetBin: Record Bin;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ReceivedQty: Decimal;
        ErrorText: Text;
        ExpectedErrorSubstring: Text;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] RegisterBinMovement compares the scanned quantity against the
        //            availability of the source bin. The error is raised inside
        //            BET FN MDE Post Documents, which ScanEANOrBin runs via
        //            Codeunit.Run - so it surfaces as ErrorText, not as an
        //            uncaught error, and nothing is registered. Scanning exactly
        //            ReceivedQty + 1 guarantees "exceeds available inventory"
        //            regardless of what the purchase order scenario actually
        //            received.

        // [GIVEN] A Free Take process with the received quantity on the source bin
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        TargetBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        SourceBin := MDEFreeTakeScenarioLib.CreateFreeTakeBin();
        ReceivedQty := MDEFreeTakeScenarioLib.ReceiveAndPutAwayStock(Item, ItemVariant, SourceBin, GTINCode);
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, TargetBin.Code);
        MDEFreeTakeScenarioLib.ScanOrError(TempBETFNMDEProcess, SourceBin.Code);

        // [WHEN] A quantity one above the received amount is scanned
        TempBETFNMDEProcess.Quantity := ReceivedQty + 1;

        // [THEN] The scan is rejected and no stock is moved
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A quantity above the bin availability must be rejected.');
        ExpectedErrorSubstring := StrSubstNo(InsufficientInventoryPatternTok, SourceBin.Code, Location.Code, Item."No.", ItemVariant.Code);
        Assert.IsTrue(
            StrPos(ErrorText, ExpectedErrorSubstring) > 0,
            StrSubstNo(InsufficientInventoryNotReportedErr, ExpectedErrorSubstring, ErrorText));
        MDEBinContentAssertLib.AssertBinQuantity(Location.Code, SourceBin.Code, Item."No.", ItemVariant.Code, ReceivedQty);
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
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] HandleScanFieldValidateFreeTake only accepts Bin, EAN and
        //            Location. A value WhatIsScanned cannot classify is rejected
        //            before BET FN MDE Post Documents is involved at all.

        // [GIVEN] A started Free Take process and a value generated per run, so no
        // pre-existing record can accidentally classify it: the non-numeric prefix
        // rules out the Quantity branch and the length rules out Location Code and
        // Item "Shelf No."
        Initialize();
        Location := MDEFreeTakeScenarioLib.SetupFreeTakeEnvironment();
        // CheckScanValueFormat does not expose its own upper limit as a constant, so it is mirrored here.
        MaxScanValueLength := 20;
        UnknownScanValue := CopyStr(UnknownScanValuePrefixTok + DelChr(UpperCase(Format(CreateGuid())), '=', '{}-'), 1, MaxScanValueLength);
        MDEFreeTakeScenarioLib.StartFreeTakeProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] An unclassifiable value is scanned
        // [THEN] The scan is rejected and reports an invalid barcode
        Assert.IsFalse(
            MDEFreeTakeScenarioLib.Scan(TempBETFNMDEProcess, UnknownScanValue, ErrorText),
            'An unclassifiable scan value must be rejected.');
        Assert.AreEqual(
            BETFNMDEGeneralMgt.GetScanValueNotValid(UnknownScanValue),
            ErrorText,
            'The error text must report an invalid barcode.');
    end;

    // ------------------------------------------------------------------
    // Test fixture
    // ------------------------------------------------------------------
    // Delegates to the shared MDEFixture (Fixture role) instead of duplicating
    // "MDE ITest".Initialize() - see this codeunit's top-level documentation
    // comment for the rationale.

    local procedure Initialize()
    begin
        if IsInitialized then
            exit;

        // Centralized in MDEFixture (Fixture role) so this codeunit and
        // "MDE ITest" share one implementation instead of each duplicating it
        // (see this codeunit's top-level documentation comment).
        MDEFixtureLib.InitializeMDETestEnvironment();

        IsInitialized := true;
    end;
}
