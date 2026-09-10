namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Setup;
using Microsoft.Warehouse.Document;

/// <summary>
/// Unit tests for BET FN MDE Scan Whse Pro Def interface methods.
///
/// With BET FN MDE Whse Rcpt Procs Mgt's source and the standard
/// Warehouse Receipt Header table's OnInsert trigger both available, coverage
/// here is now close to the other three Process Def implementations.
///
/// Scope note - what is intentionally NOT covered here, and why:
///   - Process, empty scan value, both branches: SelectLocationForReceipt calls
///     BET FN MDE General Mgt.LookupWarehouseEmployee with an empty barcode
///     unconditionally (confirmed modal page); SelectWhseReceiptForReceipt calls
///     LookUpWhseReceiptHeader with an empty barcode unconditionally (also a
///     confirmed modal page, Page::"BET FN MDE Warehouse Receipts"). Neither
///     branch has a testable path.
///   - GetDisplayFieldValue, Slot 1, success path: still needs a User Setup
///     record for the current user, which is environment state this codeunit
///     does not manipulate. The "no default Warehouse Employee" case is fully
///     covered below with an exact expected value.
///   - ExecuteAction, Action 3 "ChangeLocation": SelectLocationForReceipt is
///     confirmed to call LookupWarehouseEmployee with an empty barcode
///     unconditionally - always a modal page, no testable branch at all.
///   - ExecuteAction, Action 4 "Statistics", existing-receipt branch: even with
///     a real Warehouse Receipt Header now creatable, ShowWhsereceiptStatistic
///     additionally calls BET FN Scan Check Mgt.CreateScanDocument (unverified)
///     before unconditionally opening a modal page - excluded. The early-exit
///     branch (no matching receipt) is covered below.
///
/// Newly closed thanks to Warehouse Receipt Header's OnInsert trigger (a plain
/// Insert() with an explicit "No." skips the No. Series requirement entirely,
/// and a blank "Location Code" routes through Location.GetLocationSetup, which
/// is trusted - see the assumption below - to return a blank Location without
/// erroring):
///   - Process, "Whse. Receipt" classification branch and the resulting
///     ScanWhseReceiptForReceipt success path.
///   - Process, "Quantity" classification success case, once a real receipt is
///     already selected on the instance.
///   - GetScanFieldCaption's "Enter Barcode" branch, reachable once a real
///     receipt has been selected via a prior Process call on the same instance.
///
/// Assumptions worth verifying once against the container (same category as the
/// sentinel-code assumptions already made throughout the other three UnitTest
/// files - a synthetic value is trusted not to collide with real master data):
///   - Library - Warehouse.CreateLocation(var Location: Record Location) creates
///     a plain location with a random code and no special setup - used from
///     memory, not from a seen source file.
///   - The Quantity-classification tests scan the value '87654', and the
///     Whse.-Receipt-classification tests scan 'UTESTWRCPT'. For
///     BET FN MDE General Mgt.WhatIsScanned to classify these as intended (and
///     not as a Bin/Item Shelf No./Warehouse Activity No./etc.), no real record
///     with either exact code may exist in any of WhatIsScanned's other checked
///     tables.
///   - Warehouse Receipt Header.OnInsert calls Location.GetLocationSetup('', ...)
///     when "Location Code" is left blank. Its exact behavior has not been seen
///     directly, but it is the platform's standard mechanism for exactly this
///     "no location given" case, so it is trusted to return a blank Location
///     without erroring rather than guessed at blindly.
///
/// Structural note: the valid action range is {2, 3, 4} - Action 1 does not
/// exist for this process. Tests below check ActionNo 1 explicitly, not just the
/// usual below/above-range pair.
///
/// Language note: every asserted caption/text below is a Label declared
/// directly in BET FN MDE Scan Whse Pro Def or BET FN MDE Whse Rcpt Procs Mgt,
/// visible in their source. Declared as Locked labels below, using the same
/// names as their source counterparts.
///
/// Test order mirrors the method order in the implementation codeunit.
/// </summary>
codeunit 92140 ScanWhseProcessDefUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        SelectLocationButtonLbl: Label 'Scan/Choose Location', Locked = true;
        RecordWhseReceiptLbl: Label 'Record Whs. Receipt', Locked = true;
        ScanLocationFieldLbl: Label 'Scan/Record Location', Locked = true;
        EnterWhseReceiptMsg: Label 'Enter Warehouse Receipt', Locked = true;
        EnterBarcodeMsg: Label 'Enter Barcode', Locked = true;
        LocationWhseReceiptCaptionLbl: Label 'Location / Whse. Receipt', Locked = true;
        LastScanEanCaptionLbl: Label 'Last Scan (GTIN | Quantity)', Locked = true;
        LastItemCaptionLbl: Label 'Last Item', Locked = true;
        LastScanQtyCaptionLbl: Label 'Quantity Last Item', Locked = true;
        ScanValueIsNotValidErr: Label 'Invalid value scanned.', Locked = true;
        ChooseLocationErr: Label 'Select Location.', Locked = true;
        ChooseWhseReceiptErr: Label 'Warehouse Receipt must be specified.', Locked = true;
        FirstLineNoEmployeeTok: Label ' /  (0 | 0)', Locked = true;
        QuantityScanValueTok: Label '87654', Locked = true;
        ItemDoesNotExistErr: Label 'The Item does not exist.', Locked = true;

    // ------------------------------------------------------------------
    // Process
    // ------------------------------------------------------------------
    // The empty-scan branches and the "Whse. Receipt" / "Quantity success"
    // branches are excluded - see the scope note in the codeunit's
    // documentation comment. Covered: the length check (no defect here, unlike
    // the other three implementations - see the test itself), the "Location"
    // classification branch, and the two "Quantity classified but not ready"
    // error branches.

    [Test]
    procedure Process_WhenScanValueExceedsMaxLength_ReturnsFalseWithError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
        OversizedScanValue: Text;
        MaxScanValueLength: Integer;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] A scan value longer than 20 characters is rejected by
        //            HandleScanFieldValidateReceipt's own length check - a plain
        //            StrLen(Value) > 20 comparison, not the shared
        //            CheckScanValueFormat method the other three
        //            implementations use. Its ErrorText parameter is declared as
        //            var, same as the shared method, so the error text here is
        //            genuinely propagated.

        // [GIVEN] A scan value one character longer than
        // HandleScanFieldValidateReceipt's hard-coded limit (not exposed as a
        // constant there either - mirrored here so the boundary intent stays
        // explicit if it changes) and an initialized MDE process record
        MaxScanValueLength := 20;
        OversizedScanValue := PadStr('', MaxScanValueLength + 1, '9');
        TempBETFNMDEProcess.Init();

        // [WHEN] Process is called with the oversized scan value
        // [THEN] Process returns false with 'Invalid value scanned.'
        Assert.IsFalse(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, OversizedScanValue, ErrorText),
            'Process must return false for a scan value longer than 20 characters.');
        Assert.AreEqual(
            ScanValueIsNotValidErr,
            ErrorText,
            'ErrorText must be ''Invalid value scanned.'' for an oversized scan value.');
    end;

    [Test]
    procedure Process_WhenScanValueMatchesWarehouseEmployeeAndLocationCodeEmpty_SetsLocationCode()
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        LibraryWarehouse: Codeunit "Library - Warehouse";
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] With no Location Code set, scanning a value that resolves to
        //            a real Warehouse Employee record for the current user
        //            (via the fallback check ahead of the case statement, or
        //            WhatIsScanned's own Location check - either way the outcome
        //            is the same) applies that location and clears any
        //            previously selected receipt.

        // [GIVEN] A location and a Warehouse Employee record for the current
        // user on that location, and an MDE process record with a stale
        // Whse. Receipt No. and no Location Code
        LibraryWarehouse.CreateLocation(Location);
        LibraryWarehouse.CreateWarehouseEmployee(WarehouseEmployee, Location.Code, false);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Whse. Receipt No." := 'STALEVALUE';

        // [WHEN] The location code is scanned
        // [THEN] Process returns true, Location Code is set, and the stale
        // Whse. Receipt No. is cleared
        Assert.IsTrue(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, Location.Code, ErrorText),
            'Process must return true when the scanned value resolves to a Warehouse Employee location.');
        Assert.AreEqual(
            Location.Code,
            TempBETFNMDEProcess."Location Code",
            'Location Code must be set to the resolved Warehouse Employee location.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Whse. Receipt No.",
            'A previously selected Whse. Receipt No. must be cleared when the location changes.');
    end;

    [Test]
    procedure Process_WhenQuantityScannedAndLocationCodeEmpty_ReturnsFalseWithChooseLocationError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] A value WhatIsScanned classifies as Quantity is rejected
        //            when neither a Location Code nor a Whse. Receipt are set
        //            yet, reporting the missing location specifically.

        // [GIVEN] An MDE process record with no Location Code
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] Process returns false with 'Select Location.'
        Assert.IsFalse(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, QuantityScanValueTok, ErrorText),
            'Process must return false for a quantity scan when Location Code is empty.');
        Assert.AreEqual(
            ChooseLocationErr,
            ErrorText,
            'ErrorText must be ''Select Location.'' when Location Code is empty.');
    end;

    [Test]
    procedure Process_WhenQuantityScannedAndLocationSetButNoReceipt_ReturnsFalseWithChooseWhseReceiptError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] A value WhatIsScanned classifies as Quantity is rejected
        //            when a Location Code is set but no Whse. Receipt has been
        //            selected yet, reporting the missing receipt specifically.

        // [GIVEN] An MDE process record with a Location Code set
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] Process returns false with 'Warehouse Receipt must be specified.'
        Assert.IsFalse(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, QuantityScanValueTok, ErrorText),
            'Process must return false for a quantity scan when no Whse. Receipt is selected.');
        Assert.AreEqual(
            ChooseWhseReceiptErr,
            ErrorText,
            'ErrorText must be ''Warehouse Receipt must be specified.'' when no Whse. Receipt is selected.');
    end;

    [Test]
    procedure Process_WhenScanValueMatchesWarehouseReceiptAndLocationCodeSet_SetsWhseReceiptNoAndProcessType()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
        ReceiptNo: Code[20];
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] With a Location Code set, scanning a value that matches a
        //            real Warehouse Receipt Header's "No." (classified as
        //            "Whse. Receipt" by WhatIsScanned's own final check) selects
        //            that receipt via ScanWhseReceiptForReceipt, which also
        //            initializes the process.

        // [GIVEN] A real Warehouse Receipt Header and a Location Code set
        ReceiptNo := GenerateUniqueReceiptNo();
        CreateWarehouseReceiptHeader(WarehouseReceiptHeader, ReceiptNo);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN] The receipt number is scanned
        // [THEN] Process returns true, Whse. Receipt No. is set, and the
        // process is initialized for Scan Whse. Receipt
        Assert.IsTrue(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, ReceiptNo, ErrorText),
            'Process must return true when the scanned value matches a real Warehouse Receipt Header.');
        Assert.AreEqual(
            ReceiptNo,
            TempBETFNMDEProcess."Whse. Receipt No.",
            'Whse. Receipt No. must be set to the matched receipt''s number.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Scan Whse. Receipt",
            TempBETFNMDEProcess."Process Type",
            'InitMDEProcessForReceipt must set Process Type to "Scan Whse. Receipt".');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess.Quantity,
            'InitMDEProcessForReceipt must set Quantity to 1.');
    end;

    [Test]
    procedure Process_WhenQuantityScannedAndReceiptAlreadySelected_UpdatesQuantityAndReturnsTrue()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
        ReceiptNo: Code[20];
    begin
        // [FEATURE] [ScanWhse] [Process]
        // [SCENARIO] Once a real Whse. Receipt is selected on the instance (via
        //            a prior Process call), a value WhatIsScanned classifies as
        //            Quantity updates Quantity and returns true, since the
        //            "not ready yet" guard no longer applies.

        // [GIVEN] A real Warehouse Receipt Header already selected via a prior
        // Process call on the same instance
        ReceiptNo := GenerateUniqueReceiptNo();
        CreateWarehouseReceiptHeader(WarehouseReceiptHeader, ReceiptNo);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        Assert.IsTrue(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, ReceiptNo, ErrorText),
            'Setup: Process must select the Whse. Receipt before the quantity scan is tested.');

        // [WHEN] A quantity value is scanned
        // [THEN] Process returns true and Quantity is updated
        Assert.IsTrue(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, QuantityScanValueTok, ErrorText),
            'Process must return true for a quantity scan once a Whse. Receipt is selected.');
        Assert.AreEqual(
            87654,
            TempBETFNMDEProcess.Quantity,
            'Quantity must be updated to the scanned value.');
    end;

    // ------------------------------------------------------------------
    // GetButtonCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsEmpty_ReturnsSelectLocationButton()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetButtonCaption]
        // [SCENARIO] With no Location Code set, the button prompts to select a location.

        // [GIVEN] An MDE process record with no Location Code
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetButtonCaption returns 'Scan/Choose Location'
        Assert.AreEqual(
            SelectLocationButtonLbl,
            ScanWhseProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Scan/Choose Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsFilled_ReturnsRecordWhseReceipt()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetButtonCaption]
        // [SCENARIO] With a Location Code already set, the button prompts to record the receipt.

        // [GIVEN] An MDE process record with a Location Code
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] GetButtonCaption returns 'Record Whs. Receipt'
        Assert.AreEqual(
            RecordWhseReceiptLbl,
            ScanWhseProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Record Whs. Receipt'' when Location Code is filled.');
    end;

    // ------------------------------------------------------------------
    // IsButtonRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsButtonRelevant_WhenCalled_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsButtonRelevant]
        // [SCENARIO] The button is unconditionally relevant for Scan Whse Receipt,
        //            regardless of the process record's state.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            ScanWhseProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must always be relevant for the ScanWhse process.');
    end;

    // ------------------------------------------------------------------
    // GetScanFieldCaption
    // ------------------------------------------------------------------
    // The "Enter Barcode" branch of GetPutBoxCaptionReceipt is excluded - see
    // the scope note in the codeunit's documentation comment. The other two
    // reachable cases both resolve to 'Enter Warehouse Receipt', since a fresh
    // instance's WarehouseReceiptHeader is guaranteed blank (it can only be
    // populated via a real Whse. Receipt scan, which needs a real Warehouse
    // Receipt Header - the same blocker as Process's excluded branches).

    [Test]
    procedure GetScanFieldCaption_WhenCalledFirstTimeAndLocationCodeEmpty_ReturnsScanLocationFieldLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetScanFieldCaption]
        // [SCENARIO] The very first call, with no Location Code set, returns
        //            'Scan/Record Location' via the ScanFieldCaptionRequestedOnce
        //            guard's early-exit branch, without reaching
        //            GetPutBoxCaptionReceipt.

        // [GIVEN] An MDE process record with no Location Code, and a freshly
        // created ScanWhseProcessDef instance (ScanFieldCaptionRequestedOnce = false)
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] The first call returns 'Scan/Record Location'
        Assert.AreEqual(
            ScanLocationFieldLbl,
            ScanWhseProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The first call to GetScanFieldCaption must return ''Scan/Record Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledFirstTimeAndLocationCodeSet_ReturnsEnterWhseReceiptMessage()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetScanFieldCaption]
        // [SCENARIO] The very first call, with a Location Code already set, does
        //            not take the early-exit branch and falls through to
        //            GetPutBoxCaptionReceipt, which resolves to
        //            'Enter Warehouse Receipt' since WarehouseReceiptHeader is
        //            still blank on a fresh instance.

        // [GIVEN] An MDE process record with a Location Code set, and a freshly
        // created ScanWhseProcessDef instance (ScanFieldCaptionRequestedOnce = false)
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] The first call returns 'Enter Warehouse Receipt'
        Assert.AreEqual(
            EnterWhseReceiptMsg,
            ScanWhseProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The first call to GetScanFieldCaption must return ''Enter Warehouse Receipt'' when Location Code is set.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledSecondTime_ReturnsEnterWhseReceiptMessage()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetScanFieldCaption]
        // [SCENARIO] Once the ScanFieldCaptionRequestedOnce guard has fired
        //            once, every subsequent call falls through to
        //            GetPutBoxCaptionReceipt regardless of Location Code,
        //            resolving to 'Enter Warehouse Receipt' on a fresh instance.

        // [GIVEN] A first call already consumed on this instance
        TempBETFNMDEProcess.Init();
        ScanWhseProcessDef.GetScanFieldCaption(TempBETFNMDEProcess);

        // [WHEN/THEN] The second call returns 'Enter Warehouse Receipt'
        Assert.AreEqual(
            EnterWhseReceiptMsg,
            ScanWhseProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The second call to GetScanFieldCaption must return ''Enter Warehouse Receipt''.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenWhseReceiptIsSelected_ReturnsEnterBarcodeMessage()
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ErrorText: Text;
        ReceiptNo: Code[20];
    begin
        // [FEATURE] [ScanWhse] [GetScanFieldCaption]
        // [SCENARIO] Once a real Whse. Receipt has been selected via a prior
        //            Process call on the same instance, GetPutBoxCaptionReceipt
        //            resolves to 'Enter Barcode'.

        // [GIVEN] A real Warehouse Receipt Header selected via a prior Process call
        ReceiptNo := GenerateUniqueReceiptNo();
        CreateWarehouseReceiptHeader(WarehouseReceiptHeader, ReceiptNo);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        Assert.IsTrue(
            ScanWhseProcessDef.Process(TempBETFNMDEProcess, ReceiptNo, ErrorText),
            'Setup: Process must select the Whse. Receipt before GetScanFieldCaption is tested.');

        // [WHEN/THEN] GetScanFieldCaption returns 'Enter Barcode'
        Assert.AreEqual(
            EnterBarcodeMsg,
            ScanWhseProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'GetScanFieldCaption must return ''Enter Barcode'' once a Whse. Receipt is selected.');
    end;

    // ------------------------------------------------------------------
    // IsFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsFieldRelevant_WhenQuantityFieldNo_ReturnsTrue()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsFieldRelevant]
        // [SCENARIO] The Quantity field is the only relevant field for the ScanWhse process.

        // [GIVEN] The field number of the Quantity field
        // [WHEN/THEN] IsFieldRelevant returns true
        Assert.IsTrue(
            ScanWhseProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Quantity)),
            'Quantity field must be relevant for the ScanWhse process.');
    end;

    [Test]
    procedure IsFieldRelevant_WhenOtherFieldNo_ReturnsFalse()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsFieldRelevant]
        // [SCENARIO] Fields other than Quantity are not relevant for the ScanWhse process.

        // [GIVEN] The field number of the Barcode field (not Quantity)
        // [WHEN/THEN] IsFieldRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Barcode)),
            'Barcode field must not be relevant for the ScanWhse process.');
    end;

    // ------------------------------------------------------------------
    // IsDisplayFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsInRange_ReturnsTrue()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        SlotNo: Integer;
    begin
        // [FEATURE] [ScanWhse] [IsDisplayFieldRelevant]
        // [SCENARIO] Slots 1 to 4 are all relevant display slots for the ScanWhse process.

        // [GIVEN] Each valid slot number 1..4
        for SlotNo := 1 to 4 do
            // [WHEN/THEN] IsDisplayFieldRelevant returns true
            Assert.IsTrue(
                ScanWhseProcessDef.IsDisplayFieldRelevant(SlotNo),
                StrSubstNo('Slot %1 must be relevant for the ScanWhse process.', SlotNo));
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsBelowRange_ReturnsFalse()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 0 is below the valid range and must not be relevant.

        // [GIVEN] Slot number 0
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsDisplayFieldRelevant(0),
            'Slot 0 must not be relevant for the ScanWhse process.');
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsAboveRange_ReturnsFalse()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 5 is above the valid range and must not be relevant.

        // [GIVEN] Slot number 5
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsDisplayFieldRelevant(5),
            'Slot 5 must not be relevant for the ScanWhse process.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOne_ReturnsLocationWhseReceipt()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 1 displays the "Location / Whse. Receipt" caption.

        // [GIVEN] Slot number 1
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Location / Whse. Receipt'
        Assert.AreEqual(
            LocationWhseReceiptCaptionLbl,
            ScanWhseProcessDef.GetDisplayFieldCaption(1),
            'Slot 1 caption must be ''Location / Whse. Receipt''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsTwo_ReturnsLastScanEanLabel()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 2 displays the Last Scan caption including GTIN and Quantity.

        // [GIVEN] Slot number 2
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Scan (GTIN | Quantity)'
        Assert.AreEqual(
            LastScanEanCaptionLbl,
            ScanWhseProcessDef.GetDisplayFieldCaption(2),
            'Slot 2 caption must be ''Last Scan (GTIN | Quantity)''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsThree_ReturnsLastItem()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 3 displays the Last Item caption.

        // [GIVEN] Slot number 3
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Item'
        Assert.AreEqual(
            LastItemCaptionLbl,
            ScanWhseProcessDef.GetDisplayFieldCaption(3),
            'Slot 3 caption must be ''Last Item''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFour_ReturnsLastScanQty()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 4 displays the Quantity Last Item caption.

        // [GIVEN] Slot number 4
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Quantity Last Item'
        Assert.AreEqual(
            LastScanQtyCaptionLbl,
            ScanWhseProcessDef.GetDisplayFieldCaption(4),
            'Slot 4 caption must be ''Quantity Last Item''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldCaption]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text.

        // [GIVEN] Slot number 99, which is not defined in the case statement
        // [WHEN/THEN] GetDisplayFieldCaption returns an empty text
        Assert.AreEqual(
            '',
            ScanWhseProcessDef.GetDisplayFieldCaption(99),
            'An undefined slot must return an empty caption.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldValue
    // ------------------------------------------------------------------
    // Slot 1's success path (a real default Warehouse Employee resolves a real
    // location) is intentionally not covered - see the scope note in the
    // codeunit's documentation comment. The "no default Warehouse Employee"
    // case is now fully deterministic and covered below.

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneAndNoDefaultWarehouseEmployee_ReturnsBlankFirstLine()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldValue]
        // [SCENARIO] Slot 1 triggers InitializeProcessOnce. TryGetUserLocation
        //            catches GetUserLocation()'s failure (no default Warehouse
        //            Employee) and clears Location Code instead of throwing.
        //            InitMDEProcessForReceipt then only sets Process Type and
        //            Quantity - it cannot touch WarehouseReceiptHeader, which
        //            stays blank on a fresh instance, so RefreshStatistic clears
        //            ScanCheckHeader. All four StrSubstNo placeholders resolve
        //            to blank/zero, and Quantity is set to 1 as a side effect.

        // [GIVEN] No default Warehouse Employee record for the current user
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetDisplayFieldValue returns the blank/zero first line
        Assert.AreEqual(
            FirstLineNoEmployeeTok,
            ScanWhseProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'Slot 1 must return '' /  (0 | 0)'' when no default Warehouse Employee record exists.');
        Assert.AreEqual(
            1,
            TempBETFNMDEProcess.Quantity,
            'InitMDEProcessForReceipt must set Quantity to 1 as a side effect of Slot 1''s lazy init.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsTwo_ReturnsLastScanText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldValue]
        // [SCENARIO] Slot 2 returns the Last Scan Text from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text" := 'GTIN0000000001 Quantity 2';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text
        Assert.AreEqual(
            'GTIN0000000001 Quantity 2',
            ScanWhseProcessDef.GetDisplayFieldValue(2, TempBETFNMDEProcess),
            'Slot 2 display value must return the Last Scan Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsThree_ReturnsLastScanText2()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldValue]
        // [SCENARIO] Slot 3 returns the Last Scan Text 2 from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text 2 value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text 2" := 'Jacket Blue M';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text 2
        Assert.AreEqual(
            'Jacket Blue M',
            ScanWhseProcessDef.GetDisplayFieldValue(3, TempBETFNMDEProcess),
            'Slot 3 display value must return the Last Scan Text 2 field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFour_ReturnsLastScanText3()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldValue]
        // [SCENARIO] Slot 4 returns the Last Scan Text 3 from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text 3 value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text 3" := '2 (Outst.: 3)';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text 3
        Assert.AreEqual(
            '2 (Outst.: 3)',
            ScanWhseProcessDef.GetDisplayFieldValue(4, TempBETFNMDEProcess),
            'Slot 4 display value must return the Last Scan Text 3 field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [GetDisplayFieldValue]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text. Slot 99 also does
        //            not trigger InitializeProcessOnce/RefreshStatistic, since
        //            that only fires for Slot 1.

        // [GIVEN] An initialized MDE process record and slot number 99
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetDisplayFieldValue returns an empty text
        Assert.AreEqual(
            '',
            ScanWhseProcessDef.GetDisplayFieldValue(99, TempBETFNMDEProcess),
            'An undefined slot must return an empty display value.');
    end;

    // ------------------------------------------------------------------
    // IsActionRelevant
    // ------------------------------------------------------------------
    // Structural note: the valid set is {2, 3, 4} - Action 1 does not exist for
    // this process, unlike the other three implementations where 1 is always
    // valid. Tested explicitly below, not just lumped into "below range".

    [Test]
    procedure IsActionRelevant_WhenActionNoIsInRange_ReturnsTrue()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [ScanWhse] [IsActionRelevant]
        // [SCENARIO] Actions 2, 3 and 4 (Picture, ChangeLocation, Statistics) are
        //            relevant for ScanWhse.

        // [GIVEN] Each valid action number 2..4
        for ActionNo := 2 to 4 do
            // [WHEN/THEN] IsActionRelevant returns true
            Assert.IsTrue(
                ScanWhseProcessDef.IsActionRelevant(ActionNo),
                StrSubstNo('Action %1 must be relevant for the ScanWhse process.', ActionNo));
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsBelowRange_ReturnsFalse()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsActionRelevant]
        // [SCENARIO] Action 0 is below the valid range and must not be relevant.

        // [GIVEN] Action number 0
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsActionRelevant(0),
            'Action 0 must not be relevant for the ScanWhse process.');
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsOne_ReturnsFalse()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsActionRelevant]
        // [SCENARIO] Action 1 does not exist for this process (the valid set is
        //            {2, 3, 4}), so it must not be relevant.

        // [GIVEN] Action number 1
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsActionRelevant(1),
            'Action 1 must not be relevant for the ScanWhse process.');
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsAboveRange_ReturnsFalse()
    var
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [IsActionRelevant]
        // [SCENARIO] Action 5 is above the valid range and must not be relevant.

        // [GIVEN] Action number 5
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            ScanWhseProcessDef.IsActionRelevant(5),
            'Action 5 must not be relevant for the ScanWhse process.');
    end;

    // ------------------------------------------------------------------
    // ExecuteAction
    // ------------------------------------------------------------------
    // Only Action 2 "Picture" is covered, and only its side-effect-free
    // early-exit branch plus the platform-level Item.Get() failure branch -
    // same structure as FreeTake's Action 2 (both guard on
    // "Last Item No. Scanned"). Actions 3 "ChangeLocation" and 4 "Statistics"
    // are excluded - see the scope note above.

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemNoIsEmpty_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) exits immediately when Last Item No.
        //            Scanned is empty, without attempting to look up an item or
        //            open a page.

        // [GIVEN] An MDE process record with no Last Item No. Scanned
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item No. Scanned" := '';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemDoesNotExist_ThrowsError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
        NonExistentItemNo: Code[20];
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) fails with the Item.Get missing-record
        //            error when Last Item No. Scanned is set but no such item
        //            exists.

        // [GIVEN] An MDE process record with a Last Item No. Scanned guaranteed not to exist
        NonExistentItemNo := GenerateNonExistentItemNo();
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item No. Scanned" := NonExistentItemNo;

        // [WHEN/THEN] ExecuteAction raises the Item.Get missing-record error
        asserterror ScanWhseProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
        Assert.ExpectedErrorCode('DB:RecordNotFound');
        Assert.ExpectedError(ItemDoesNotExistErr);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsBelowRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 0 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 0
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(0, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsOne_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] Action 1 does not exist for this process and falls through
        //            silently, same as any other undefined action number.

        // [GIVEN] An initialized MDE process record and Action number 1
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(1, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsAboveRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 5 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 5
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(5, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionFourAndWhseReceiptNoIsEmpty_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] Action 4 (Statistics) exits immediately when
        //            WarehouseReceiptHeader.Get(Whse. Receipt No.) fails, since
        //            the Get() call is used in a boolean "if not ... then exit"
        //            context rather than called bare - so a blank
        //            Whse. Receipt No. never reaches CreateScanDocument or opens
        //            a page.

        // [GIVEN] An MDE process record with no Whse. Receipt No.
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Whse. Receipt No." := '';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(4, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionFourAndWhseReceiptDoesNotExist_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        ScanWhseProcessDef: Codeunit "BET FN MDE Scan Whse Pro Def";
    begin
        // [FEATURE] [ScanWhse] [ExecuteAction]
        // [SCENARIO] Same early-exit branch as the empty case, but reached via a
        //            non-empty Whse. Receipt No. that simply does not match any
        //            real Warehouse Receipt Header - the Get() failure is
        //            handled the same way either way.

        // [GIVEN] An MDE process record with a Whse. Receipt No. guaranteed not to exist
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Whse. Receipt No." := 'UTESTNORECEIPT';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        ScanWhseProcessDef.ExecuteAction(4, TempBETFNMDEProcess);
    end;

    // ------------------------------------------------------------------
    // Test data helpers (local to this codeunit; not promoted to a shared
    // lib Fixture, since no other test codeunit currently needs them - see
    // Test-Library-Types-and-Test-Levels.md, section *Fixture, "Use when").
    // Tokens are declared in the var section at the top of this codeunit.
    // ------------------------------------------------------------------

    local procedure GenerateNonExistentItemNo(): Code[20]
    var
        Item: Record Item;
    begin
        // GUID-derived value avoids relying on Item.Delete succeeding, which
        // could fail on related ledger entries or remove data other tests expect.
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(Item."No.")));
    end;

    local procedure EnsureNoDefaultWarehouseEmployee()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NormalizedUserId: Code[50];
    begin
        // Mirrors the exact query used by BET FN MDE General
        // Mgt.GetUserLocation(), so the test controls precisely the condition
        // the SUT branches on.
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID"));
        WarehouseEmployee.SetRange("User ID", NormalizedUserId);
        WarehouseEmployee.SetRange(Default, true);
        WarehouseEmployee.DeleteAll(true);
    end;

    local procedure GenerateUniqueReceiptNo(): Code[20]
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    begin
        // GUID-derived value avoids collisions with other tests/data, so
        // CreateWarehouseReceiptHeader no longer needs a delete-if-exists guard.
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(WarehouseReceiptHeader."No.")));
    end;

    local procedure CreateWarehouseReceiptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; No: Code[20])
    begin
        // "No." is supplied explicitly, so OnInsert's No. Series block
        // ("if 'No.' = '' then ...") never runs - no Whse. Receipt Nos. series
        // needs to exist. "Location Code" is left blank, so OnInsert's
        // GetLocation('') call goes through Location.GetLocationSetup rather
        // than Location.Get - see the assumption noted in this codeunit's
        // documentation comment.
        WarehouseReceiptHeader.Init();
        WarehouseReceiptHeader."No." := No;
        WarehouseReceiptHeader.Insert(true);
    end;
}
