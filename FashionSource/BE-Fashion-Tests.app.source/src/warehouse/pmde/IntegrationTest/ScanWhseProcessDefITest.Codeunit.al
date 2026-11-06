namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Document;

/// <summary>
/// Integration tests for the Scan Whse. Receipt process behind
/// BET FN MDE Scan Whse Pro Def.
///
/// These tests complement ScanWhseProcessDefUTest. The unit tests cover the
/// interface contract and the dispatch layer (BET FN MDE Whse Rcpt Procs
/// Mgt.HandleScanFieldValidateReceipt) in isolation - including the Location
/// scan, the Whse. Receipt scan against a real-but-lineless header, the
/// Quantity classification's error/success branches, and every caption/action
/// method - all confirmed working there with a Warehouse Receipt Header that
/// has "No." set but no lines and no scannable items. This codeunit covers
/// what those unit tests explicitly could not: the actual GTIN scan through
/// BET FN MDE Post Documents.ProcessInputWhseReceipt into
/// BET FN Scan Check Mgt.ControlScan, which requires a real Warehouse Receipt
/// Line, a real scannable Item/Item Reference, and - critically - a
/// "BET FN Scan Check Source Table" setup record that does not exist in this
/// Test app by default (see WarehouseHelper.InitScanCheckMgtForWhseReceipt's
/// documentation comment).
///
/// Unlike FreeTake/PutAway/FreePutAway, this process does not move any Bin
/// Content - it records scanned quantities against a
/// "BET FN Scan Check Header"/"BET FN Scan Check Line" pair tied to the
/// Warehouse Receipt (via BET FN Scan Check Mgt.CreateScanDocument /
/// ControlScan), independently of posting the receipt itself. Assertions
/// therefore check "BET FN Scan Check Header"."Qty. Expected"/"Qty. Recorded"
/// (FlowFields summing the underlying SKU-type Scan Check Line), not Bin
/// Content - see MDEScanWhseScenario.GetScanCheckHeader.
///
/// Scope note - what is still NOT covered here, and why:
///   - Identification Card / Single Ident / Group Ident / Lot-Serial-tracked
///     items: BET FN Scan Check Mgt.CreateDocumentFromWarehouseReceipt errors
///     outright for such items
///     ("Identification numbers for warehouse receipt are not implemented."),
///     and BET FN Scan Check Mgt.ControlScan's Identification Card branch is a
///     materially different code path (single-ident uniqueness, its own
///     Overship pre-check via a temporary line lookup). Out of scope here -
///     this codeunit only uses plain (non-tracked) Fashion items, the same
///     assumption category as FreeTake/PutAway/FreePutAway.
///   - "Is Cancel" / undo-a-scan semantics: BET FN Scan Check Mgt.ControlScan
///     accepts a Cancel flag that decrements "Qty. Recorded", but nothing
///     reachable through BET FN MDE Scan Whse Pro Def's Process() interface
///     (the only entry point exercised here, matching the Universal Scan Page
///     dispatch path) sets TempBETFNMDEProcess."Is Cancel" - it appears to be
///     driven by a page-level control not modeled by this interface
///     implementation. Left out rather than guessed at.
///   - Finishing/approving/posting the Scan Check document
///     (BET FN Scan Check Mgt.FinishScanPostDocDeleteScan /
///     PostScanDocWarehouseReceipt, which ultimately posts the Warehouse
///     Receipt via BET FN Warehouse Post Rcpt Ex): not reachable through
///     BET FN MDE Scan Whse Pro Def at all - that codeunit only ever calls
///     ShowWhsereceiptStatistic (a modal page) for its "Statistics" action,
///     never a finish/post operation. Out of scope for an MDE Process Def
///     integration test; would belong to a Scan Check-specific test suite
///     instead (see "Scan Check ITest" for the equivalent Transfer Order
///     flow).
///   - Location scan and Whse. Receipt scan happy paths: already covered in
///     ScanWhseProcessDefUTest with a real (if line-less) Warehouse Receipt
///     Header - re-asserting the same Location Code/Whse. Receipt No./Process
///     Type/Quantity fields here would just duplicate that coverage. Only
///     re-exercised here as GIVEN steps on the way to a GTIN scan.
///
/// Rejected scans below close three gaps ScanWhseProcessDefUTest leaves open
/// even though it otherwise covers the dispatch layer thoroughly: it never
/// scans an actual GTIN without a Location or Whse. Receipt selected first
/// (its own GTIN-classified test always has both already set), and its
/// "invalid scan value" coverage only exercises the StrLen(Value) > 20 guard,
/// never the classification-fallthrough guard for a short, unclassifiable
/// value - the same distinction FreeTake/PutAway/FreePutAway's
/// "Process_WhenScanValueIsUnknown_..." tests draw for their own processes.
///
/// Assumptions worth verifying once against the container (same category as
/// the assumptions already made in FreeTakeProcessDefITest /
/// PutAwayProcessDefITest / FreePutAwayProcessDefITest):
///   - ReceiptContextErr and OvershipErr are contextual private Labels inside
///     BET FN MDE Post Documents.ProcessInputWhseReceipt and
///     BET FN Scan Check Mgt.ControlReceiptScan respectively, with no public
///     getters (unlike BET FN MDE General Mgt's Get*Err() methods used by the
///     other three suites) - their exact literal text is duplicated here on
///     purpose instead of matching a loose substring.
///   - No message or confirm dialog surfaces from PurchaseScenario's posting
///     calls. If one does, the affected tests need a [HandlerFunctions]
///     attribute.
/// </summary>
codeunit 92147 ScanWhseProcessDefITest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit Assert;
        MDEScanWhseScenarioLib: Codeunit MDEScanWhseScenario;
        MDEItemFactoryLib: Codeunit MDEItemFactory;
        MDEFixtureLib: Codeunit MDEFixture;
        IsInitialized: Boolean;
        // Private Label inside BET FN MDE Post Documents.ProcessInputWhseReceipt,
        // no public getter exists - see this codeunit's top-level documentation
        // comment.
        ReceiptContextErr: Label 'Receipt %1 in location %2 is not ready for an item scan. Select its location and receipt and enter a positive quantity.', Locked = true, Comment = '%1 = receipt, %2 = location';
        // Private Label inside BET FN Scan Check Mgt.ControlReceiptScan, no public
        // getter exists - see this codeunit's top-level documentation comment.
        OvershipErr: Label 'Receipt %1 allows only %2 units of item %3, variant %4; the new count would be %5. Check the scan or the receipt allowance.', Locked = true, Comment = '%1 = receipt, %2 = expected, %3 = item, %4 = variant, %5 = recorded';
        // Private Labels inside BET FN MDE Whse Rcpt Procs
        // Mgt.HandleScanFieldValidateReceipt/ScanEANForReceipt, no public
        // getters exist - same treatment as ReceiptContextErr/OvershipErr above.
        // Confirmed identical to the Locked Labels ScanWhseProcessDefUTest
        // already declares for the same texts.
        ChooseLocationErr: Label 'Select Location.', Locked = true;
        ChooseWhseReceiptErr: Label 'Warehouse Receipt must be specified.', Locked = true;
        ScanValueIsNotValidErr: Label 'Invalid value scanned.', Locked = true;
        UnknownScanValueTok: Label 'UTESTNOMATCH', Locked = true;
        InsufficientExpectedQtyForTestErr: Label 'Test precondition violated: Qty. Outstanding %1 must be at least 2 so the GTIN can be scanned twice without Overship.', Comment = '%1 = Qty. Outstanding';

    // ------------------------------------------------------------------
    // Scan sequence
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenGTINScanned_RecordsQuantityOnScanCheckLine()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        GTINCode: Code[20];
        ExpectedQty: Decimal;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] A full Location -> Whse. Receipt -> GTIN scan sequence
        //            records the scanned quantity (defaulted to 1 by
        //            InitMDEProcessForReceipt) on the Scan Check Line
        //            BET FN Scan Check Mgt.CreateDocumentFromWarehouseReceipt
        //            already pre-created for the Warehouse Receipt Line.

        // [GIVEN] A Scan Whse. Receipt location and an unposted receipt with
        // a scannable item
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        ExpectedQty := MDEScanWhseScenarioLib.ReceiveStockForScanWhse(WarehouseReceiptHeader, Item, ItemVariant, GTINCode);

        // [WHEN] The location, the receipt, then the GTIN are scanned
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, WarehouseReceiptHeader."No.");
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] The Scan Check Header (summed over its one SKU line) shows
        // the expected/recorded quantities
        ScanCheckHeader := MDEScanWhseScenarioLib.GetScanCheckHeader(WarehouseReceiptHeader."No.");
        Assert.AreEqual(
            ExpectedQty,
            ScanCheckHeader."Qty. Expected",
            'Qty. Expected must match the Warehouse Receipt Line''s Qty. Outstanding.');
        Assert.AreEqual(
            1,
            ScanCheckHeader."Qty. Recorded",
            'Qty. Recorded must be 1 after a single GTIN scan of the default quantity.');
    end;

    [Test]
    procedure Process_WhenGTINScannedTwice_AccumulatesRecordedQuantity()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        GTINCode: Code[20];
        ExpectedQty: Decimal;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] Scanning the same GTIN twice (each scan defaulting to
        //            quantity 1) accumulates Qty. Recorded to 2, since
        //            BET FN MDE Post Documents.ProcessInputWhseReceipt resets
        //            Quantity back to GetInitQuantity() after each successful
        //            scan rather than clearing the Whse. Receipt selection.
        //            Assumes the Qty. Outstanding is at least 2 - guarded
        //            explicitly below rather than left as a silent
        //            assumption, matching the sibling MDE Process Def suites.

        // [GIVEN] A Scan Whse. Receipt location, an unposted receipt with a
        // scannable item, and one GTIN scan already recorded
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        ExpectedQty := MDEScanWhseScenarioLib.ReceiveStockForScanWhse(WarehouseReceiptHeader, Item, ItemVariant, GTINCode);
        if ExpectedQty < 2 then
            Error(InsufficientExpectedQtyForTestErr, ExpectedQty);
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, WarehouseReceiptHeader."No.");
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [WHEN] The same GTIN is scanned a second time
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, GTINCode);

        // [THEN] Qty. Recorded accumulated to 2
        ScanCheckHeader := MDEScanWhseScenarioLib.GetScanCheckHeader(WarehouseReceiptHeader."No.");
        Assert.AreEqual(
            2,
            ScanCheckHeader."Qty. Recorded",
            'Qty. Recorded must accumulate to 2 after two GTIN scans of quantity 1 each.');
    end;

    // ------------------------------------------------------------------
    // Rejected scans
    // ------------------------------------------------------------------

    [Test]
    procedure Process_WhenGTINScannedWithoutLocation_ReturnsFalseWithChooseLocationError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] BET FN MDE Whse Rcpt Procs Mgt.ScanEANForReceipt rejects a
        //            resolved GTIN scan with ChooseLocationErr when no
        //            Location Code is set yet - checked before the Whse.
        //            Receipt No. and before BET FN MDE Post Documents is ever
        //            involved. No real stock or Warehouse Receipt is needed -
        //            only a scannable item/GTIN, since the rejection happens
        //            long before BET FN Scan Check Mgt.ControlScan.

        // [GIVEN] A fresh MDE process record (no Location Code) and a
        // scannable item
        Initialize();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        TempBETFNMDEProcess.Init();

        // [WHEN] The GTIN is scanned without a Location Code
        // [THEN] The scan is rejected and reports the missing location
        Assert.IsFalse(
            MDEScanWhseScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan without a Location Code must be rejected.');
        Assert.AreEqual(
            ChooseLocationErr,
            ErrorText,
            'The error text must report the missing location.');
    end;

    [Test]
    procedure Process_WhenGTINScannedWithoutWhseReceiptSelected_ReturnsFalseWithChooseWhseReceiptError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] BET FN MDE Whse Rcpt Procs Mgt.ScanEANForReceipt rejects a
        //            resolved GTIN scan with ChooseWhseReceiptErr when a
        //            Location Code is set but no Whse. Receipt has been
        //            selected yet. No real Warehouse Receipt is needed - only
        //            a scannable item/GTIN, since the rejection happens
        //            before BET FN Scan Check Mgt.ControlScan.

        // [GIVEN] The location scanned, but no Whse. Receipt selected, and a
        // scannable item
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        GTINCode := MDEItemFactoryLib.CreateItemWithVariantAndGTIN(Item, ItemVariant);
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] The GTIN is scanned without a Whse. Receipt selected
        // [THEN] The scan is rejected and reports the missing receipt
        Assert.IsFalse(
            MDEScanWhseScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan without a Whse. Receipt selected must be rejected.');
        Assert.AreEqual(
            ChooseWhseReceiptErr,
            ErrorText,
            'The error text must report the missing Whse. Receipt.');
    end;

    [Test]
    procedure Process_WhenScanValueIsUnknown_ReturnsFalseWithError()
    var
        Location: Record Location;
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] HandleScanFieldValidateReceipt's classification-fallthrough
        //            guard ("not in [EAN, Location, Quantity, Whse. Receipt]")
        //            rejects a short, unclassifiable value with
        //            ScanValueIsNotValidErr - a different code path from
        //            ScanWhseProcessDefUTest's own "invalid scan value" test,
        //            which only exercises the StrLen(Value) > 20 guard
        //            (coincidentally the same error text).

        // [GIVEN] A started Scan Whse. Receipt process
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);

        // [WHEN] An unclassifiable value is scanned
        // [THEN] The scan is rejected and reports an invalid value
        Assert.IsFalse(
            MDEScanWhseScenarioLib.Scan(TempBETFNMDEProcess, UnknownScanValueTok, ErrorText),
            'An unclassifiable scan value must be rejected.');
        Assert.AreEqual(
            ScanValueIsNotValidErr,
            ErrorText,
            'The error text must report an invalid scan value.');
    end;

    [Test]
    procedure Process_WhenScannedQuantityExceedsExpected_ReturnsFalseWithOvershipError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanCheckHeader: Record "BET FN Scan Check Header";
        GTINCode: Code[20];
        ExpectedQty: Decimal;
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] BET FN Scan Check Mgt.ControlReceiptScan compares the scanned
        //            quantity against "Qty. Expected" on the pre-existing SKU
        //            line and rejects with OvershipErr when
        //            "Allow Overship" is false (the default this Test app's
        //            "BET FN Scan Check Source Table" setup record uses - see
        //            WarehouseHelper.InitScanCheckMgtForWhseReceipt). Scanning
        //            exactly Qty. Outstanding + 1 in a single scan guarantees
        //            the rejection regardless of what the purchase order
        //            scenario actually received - the same technique the
        //            sibling suites' "exceeds available inventory" tests use.

        // [GIVEN] A Scan Whse. Receipt location and an unposted receipt with
        // a scannable item
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        ExpectedQty := MDEScanWhseScenarioLib.ReceiveStockForScanWhse(WarehouseReceiptHeader, Item, ItemVariant, GTINCode);
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, WarehouseReceiptHeader."No.");

        // [WHEN] A quantity one above Qty. Outstanding is scanned
        TempBETFNMDEProcess.Quantity := ExpectedQty + 1;

        // [THEN] The scan is rejected and nothing is recorded
        Assert.IsFalse(
            MDEScanWhseScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A quantity above Qty. Outstanding must be rejected as Overship.');
        Assert.AreEqual(
            StrSubstNo(OvershipErr, WarehouseReceiptHeader."No.", ExpectedQty, Item."No.", ItemVariant.Code, ExpectedQty + 1),
            ErrorText,
            'The error text must report the receipt, item, variant and recorded/expected quantities.');
        ScanCheckHeader := MDEScanWhseScenarioLib.GetScanCheckHeader(WarehouseReceiptHeader."No.");
        Assert.AreEqual(
            0,
            ScanCheckHeader."Qty. Recorded",
            'Qty. Recorded must remain 0 after a rejected Overship scan.');
    end;

    [Test]
    procedure Process_WhenQuantityIsZero_ReturnsFalseWithMissingQuantityError()
    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        GTINCode: Code[20];
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] BET FN MDE Post Documents.ProcessInputWhseReceipt rejects
        //            a resolved GTIN scan with ReceiptContextErr when Quantity is
        //            0 - reachable only by explicitly zeroing Quantity first,
        //            since InitMDEProcessForReceipt always defaults it to 1.
        //            BET FN MDE Whse Rcpt Procs Mgt.ScanEANForReceipt's own
        //            Location/Whse. Receipt guards run first and both already
        //            pass here, so this specific check is what actually
        //            rejects the scan.

        // [GIVEN] A Scan Whse. Receipt location and an unposted receipt with
        // a scannable item, Location and Whse. Receipt already scanned
        Initialize();
        Location := MDEScanWhseScenarioLib.SetupScanWhseEnvironment();
        MDEScanWhseScenarioLib.ReceiveStockForScanWhse(WarehouseReceiptHeader, Item, ItemVariant, GTINCode);
        MDEScanWhseScenarioLib.StartScanWhseProcess(TempBETFNMDEProcess, Location.Code);
        MDEScanWhseScenarioLib.ScanOrError(TempBETFNMDEProcess, WarehouseReceiptHeader."No.");

        // [WHEN] Quantity is zeroed out before the GTIN is scanned
        TempBETFNMDEProcess.Quantity := 0;

        // [THEN] The scan is rejected and reports the missing quantity
        Assert.IsFalse(
            MDEScanWhseScenarioLib.Scan(TempBETFNMDEProcess, GTINCode, ErrorText),
            'A GTIN scan with Quantity = 0 must be rejected.');
        Assert.AreEqual(
            StrSubstNo(ReceiptContextErr, WarehouseReceiptHeader."No.", Location.Code),
            ErrorText,
            'The error text must identify the receipt and location and require a positive quantity.');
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
