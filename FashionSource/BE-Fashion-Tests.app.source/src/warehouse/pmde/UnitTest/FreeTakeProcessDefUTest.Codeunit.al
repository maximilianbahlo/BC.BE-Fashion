namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using System.Security.User;
using Microsoft.Inventory.Item;
using Microsoft.Warehouse.Setup;

/// <summary>
/// Unit tests for BET FN MDE FreeTake Pro Def interface methods.
///
/// Scope note - what is intentionally NOT covered here, and why:
///   - Process, empty scan value branch: unconditionally calls
///     BET FN MDE General Mgt.LookupWarehouseEmployee with an empty barcode -
///     confirmed from that method's own source to unconditionally open a
///     Warehouse Employee lookup page (Page.RunModal) whenever InputBarcode is
///     empty. Not unit-testable without a ModalPageHandler.
///   - Process, non-empty scan value branch beyond the format check: delegates to
///     BET FN MDE Free Movement Mgt.HandleScanFieldValidateFreeTake, which
///     classifies the scanned value via BET FN MDE General Mgt.WhatIsScanned.
///     That method's full logic is now known, but driving it deterministically
///     into a specific classification (Location / Bin / EAN / invalid) requires
///     controlling the presence or absence of matching records across ten-plus
///     unrelated tables at once (Warehouse Activity Header/Line, Bin, Item Shelf
///     No., two Item Reference lookups, Picking Carriage Header/Line, Package
///     Header, Warehouse Receipt Header) - this is exactly the
///     "broader setup, realistic process flow" territory that
///     Test-Library-Types-and-Test-Levels.md reserves for IntegrationTest, not
///     UnitTest. Only the CheckScanValueFormat length-defect branch (shared with
///     BET FN MDE PutAway Process Def, since it is the same General Mgt method)
///     is covered below. If FreeTake gets its own IntegrationTest codeunit later
///     (matching how this file's own test order is meant to mirror PutAway's),
///     the classification branches belong there instead.
///   - GetDisplayFieldValue, Slot 1, success path: InitializeProcessOnce's own
///     effect is fully known (InitMDEProcessForFreeTake just sets Process Type),
///     and GetUserLocation()'s failure path is now confirmed and covered below
///     (no TryFunction guard, so a missing default Warehouse Employee - or a
///     missing User Setup record, whichever check GetUserLocation() reaches
///     first - throws). The SUCCESS path would additionally require a User
///     Setup record, a default Warehouse Employee record, and a Location with
///     "Bin Mandatory" = true - the same IntegrationTest-scope setup burden as
///     above, so it stays excluded here.
///   - ExecuteAction, Action 1 "Bins": SKUInformationShowBinsFromItemVariant is
///     confirmed from its own source to unconditionally call
///     BETFNMDEBinContents.RunModal() in every case, wrapped only in
///     [TryFunction] to suppress errors, not to avoid the modal page. Not
///     unit-testable.
///   - ExecuteAction, Action 2 "Picture", existing-item branch: opens a modal page.
///
/// Design observation: FreeTake's Slot 1 now tolerates a missing default
/// Warehouse Employee through SetMDEProcessLocation, leaving the Location
/// Code blank. See GetDisplayFieldValue_WhenSlotOneAndNoDefaultWarehouseEmployee_ReturnsBlankLocation.
///
/// Language note: GetButtonCaption and every branch of GetScanFieldCaption are
/// now asserted against literal text, since BET FN MDE Free Movement
/// Mgt.GetFreeTakeCaption() / GetPutBoxLabelFreeTake's else-branch, and
/// BET FN MDE General Mgt.GetScanLocationLabel() / GetScanTargetBinLabel() /
/// GetScanSourceBinLabel(), are all plain Labels now visible in their source
/// (declared as Locked labels below, using the same names).
/// GetDisplayFieldCaption's own labels are declared directly in
/// BET FN MDE FreeTake Pro Def and are asserted against literal text as before.
///
/// Test order mirrors the method order in the implementation codeunit.
/// </summary>
codeunit 92134 FreeTakeProcessDefUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        FreeTakeCaptionLbl: Label 'Free Take', Locked = true;
        ChooseLocationLbl: Label 'Choose Location', Locked = true;
        ScanLocationLbl: Label 'Scan Location', Locked = true;
        ScanTargetBinLbl: Label 'Scan Target Bin', Locked = true;
        ScanSourceBinLbl: Label 'Scan Source Bin', Locked = true;
        ScanBarcodeOrSourceBinLbl: Label 'Scan GTIN or Source Bin', Locked = true;
        LocationTargetBinCaptionLbl: Label 'Location | Target Bin', Locked = true;
        LocationSourceBinCaptionLbl: Label 'Location | Source Bin', Locked = true;
        LastScanCaptionLbl: Label 'Last Scan (Bin | Quantity | GTIN)', Locked = true;
        LastItemCaptionLbl: Label 'Last Item', Locked = true;
        ItemDoesNotExistErr: Label 'The Item does not exist. Identification fields and values: No.=''%1''', Comment = '%1 = Item No.', Locked = true;

    // ------------------------------------------------------------------
    // Process
    // ------------------------------------------------------------------
    // Only the "scan value too long" defect-echo branch is covered - see the
    // scope note in the codeunit's documentation comment for everything else
    // excluded here (empty-scan branch, and all WhatIsScanned-classification
    // branches).

    [Test]
    procedure Process_WhenScanValueExceedsMaxLength_ReturnsFalse()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        ErrorText: Text;
        OversizedScanValue: Text;
        MaxScanValueLength: Integer;
    begin
        // [FEATURE] [FreeTake] [Process]
        // [SCENARIO] A scan value longer than 20 characters is rejected by
        //            CheckScanValueFormat, the same shared BET FN MDE General
        //            Mgt method used by BET FN MDE PutAway Process Def.
        //
        //            KNOWN DEFECT (same root cause as documented in
        //            PutAwayProcessDefUTest): BET FN MDE General
        //            Mgt.CheckScanValueFormat declares its ErrorText parameter
        //            WITHOUT "var", so the "too long" message it builds
        //            internally is discarded on return. This test documents the
        //            CURRENT behavior; it does not assert that this is correct.

        // [GIVEN] A scan value one character longer than CheckScanValueFormat's
        // hard-coded limit (not exposed as a constant there either - mirrored
        // here so the boundary intent stays explicit if it changes) and an
        // initialized MDE process record
        MaxScanValueLength := 20;
        OversizedScanValue := PadStr('', MaxScanValueLength + 1, '9');
        TempBETFNMDEProcess.Init();
        ErrorText := '';

        // [WHEN] Process is called with the oversized scan value
        // [THEN] Process returns false, and ErrorText remains empty due to the defect
        Assert.IsFalse(
            FreeTakeProcessDef.Process(TempBETFNMDEProcess, OversizedScanValue, ErrorText),
            'Process must return false for a scan value longer than 20 characters.');
        Assert.AreEqual(
            '',
            ErrorText,
            'Known defect: ErrorText is not propagated because CheckScanValueFormat''s ErrorText parameter is not declared as var.');
    end;

    // ------------------------------------------------------------------
    // GetButtonCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsEmpty_ReturnsChooseLocationCaption()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetButtonCaption]
        // [SCENARIO] GetButtonCaption returns "Choose Location" before a
        //            location has been selected.

        // [GIVEN] An MDE process record without a location
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetButtonCaption returns 'Choose Location'
        Assert.AreEqual(
            ChooseLocationLbl,
            FreeTakeProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Choose Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsSet_ReturnsFreeTakeCaption()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetButtonCaption]
        // [SCENARIO] GetButtonCaption returns "Free Take" after a location
        //            has been selected.

        // [GIVEN] An MDE process record with a location
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] GetButtonCaption returns 'Free Take'
        Assert.AreEqual(
            FreeTakeCaptionLbl,
            FreeTakeProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Free Take'' when Location Code is set.');
    end;

    // ------------------------------------------------------------------
    // IsButtonRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsButtonRelevant_WhenCalled_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsButtonRelevant]
        // [SCENARIO] The button is unconditionally relevant for FreeTake,
        //            regardless of the process record's state.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            FreeTakeProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must always be relevant for the FreeTake process.');
    end;

    // ------------------------------------------------------------------
    // GetScanFieldCaption
    // ------------------------------------------------------------------
    // The "requested once" guard is verified by forcing both branches on the
    // same FreeTakeProcessDef instance. All four branches of the downstream
    // BET FN MDE Free Movement Mgt.GetPutBoxLabelFreeTake are now covered, since
    // all of them resolve to plain Labels whose literal text is known.

    [Test]
    procedure GetScanFieldCaption_WhenCalledFirstTime_ReturnsScanLocationLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetScanFieldCaption]
        // [SCENARIO] The very first call initializes the process. With no
        //            default warehouse employee, the process remains without a
        //            location and returns 'Scan Location'.

        // [GIVEN] No default warehouse employee and a freshly created process
        //            definition instance
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] The first call returns 'Scan Location'
        Assert.AreEqual(
            ScanLocationLbl,
            FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The first call to GetScanFieldCaption must return ''Scan Location'' when no location is available.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledSecondTimeAndLocationCodeEmpty_ReturnsScanLocationLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetScanFieldCaption]
        // [SCENARIO] After the first call, GetScanFieldCaption delegates to
        //            BET FN MDE Free Movement Mgt.GetPutBoxLabelFreeTake. With no
        //            Location Code set, that method resolves to 'Scan Location'.

        // [GIVEN] No Location Code, and a first call already consumed on this instance
        TempBETFNMDEProcess.Init();
        ConsumeFirstScanFieldCaption(FreeTakeProcessDef, TempBETFNMDEProcess);

        // [WHEN/THEN] The second call returns 'Scan Location'
        Assert.AreEqual(
            ScanLocationLbl,
            FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The second call must return ''Scan Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledSecondTimeAndTransferBinCodeEmpty_ReturnsScanTargetBinLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetScanFieldCaption]
        // [SCENARIO] After the first call, with a Location Code set but no
        //            Transfer Bin Code, GetPutBoxLabelFreeTake resolves to
        //            'Scan Target Bin'.

        // [GIVEN] A Location Code set and no Transfer Bin Code, and a first call
        // already consumed on this instance
        TempBETFNMDEProcess.Init();
        ConsumeFirstScanFieldCaption(FreeTakeProcessDef, TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] The second call returns 'Scan Target Bin'
        Assert.AreEqual(
            ScanTargetBinLbl,
            FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The second call must return ''Scan Target Bin'' when Transfer Bin Code is empty.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledSecondTimeAndBinCodeEmpty_ReturnsScanSourceBinLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetScanFieldCaption]
        // [SCENARIO] After the first call, with Location Code and Transfer Bin
        //            Code set but no Bin Code, GetPutBoxLabelFreeTake resolves to
        //            'Scan Source Bin'.

        // [GIVEN] Location Code and Transfer Bin Code set, no Bin Code, and a
        // first call already consumed on this instance
        TempBETFNMDEProcess.Init();
        ConsumeFirstScanFieldCaption(FreeTakeProcessDef, TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        TempBETFNMDEProcess."Transfer Bin Code" := 'BIN-01';

        // [WHEN/THEN] The second call returns 'Scan Source Bin'
        Assert.AreEqual(
            ScanSourceBinLbl,
            FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The second call must return ''Scan Source Bin'' when Bin Code is empty.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalledSecondTimeAndAllFieldsSet_ReturnsScanBarcodeOrSourceBinLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetScanFieldCaption]
        // [SCENARIO] After the first call, with Location Code, Transfer Bin Code
        //            and Bin Code all set, GetPutBoxLabelFreeTake falls through
        //            to its else branch - a literal not sourced from
        //            BET FN MDE General Mgt.

        // [GIVEN] Location Code, Transfer Bin Code and Bin Code all set, and a
        // first call already consumed on this instance
        TempBETFNMDEProcess.Init();
        ConsumeFirstScanFieldCaption(FreeTakeProcessDef, TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        TempBETFNMDEProcess."Transfer Bin Code" := 'BIN-01';
        TempBETFNMDEProcess."Bin Code" := 'BIN-02';

        // [WHEN/THEN] The second call returns 'Scan GTIN or Source Bin'
        Assert.AreEqual(
            ScanBarcodeOrSourceBinLbl,
            FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'The second call must return ''Scan GTIN or Source Bin'' when Location Code, Transfer Bin Code and Bin Code are all set.');
    end;

    // ------------------------------------------------------------------
    // IsFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsFieldRelevant_WhenQuantityFieldNo_ReturnsTrue()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsFieldRelevant]
        // [SCENARIO] The Quantity field is the only relevant field for the FreeTake process.

        // [GIVEN] The field number of the Quantity field
        // [WHEN/THEN] IsFieldRelevant returns true
        Assert.IsTrue(
            FreeTakeProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Quantity)),
            'Quantity field must be relevant for the FreeTake process.');
    end;

    [Test]
    procedure IsFieldRelevant_WhenOtherFieldNo_ReturnsFalse()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsFieldRelevant]
        // [SCENARIO] Fields other than Quantity are not relevant for the FreeTake process.

        // [GIVEN] The field number of the Barcode field (not Quantity)
        // [WHEN/THEN] IsFieldRelevant returns false
        Assert.IsFalse(
            FreeTakeProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Barcode)),
            'Barcode field must not be relevant for the FreeTake process.');
    end;

    // ------------------------------------------------------------------
    // IsDisplayFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsInRange_ReturnsTrue()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        SlotNo: Integer;
    begin
        // [FEATURE] [FreeTake] [IsDisplayFieldRelevant]
        // [SCENARIO] Slots 1 to 4 are all relevant display slots for the FreeTake process.

        // [GIVEN] Each valid slot number 1..4
        for SlotNo := 1 to 4 do
            // [WHEN/THEN] IsDisplayFieldRelevant returns true
            Assert.IsTrue(
                FreeTakeProcessDef.IsDisplayFieldRelevant(SlotNo),
                StrSubstNo('Slot %1 must be relevant for the FreeTake process.', SlotNo));
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsBelowRange_ReturnsFalse()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 0 is below the valid range and must not be relevant.

        // [GIVEN] Slot number 0
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            FreeTakeProcessDef.IsDisplayFieldRelevant(0),
            'Slot 0 must not be relevant for the FreeTake process.');
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsAboveRange_ReturnsFalse()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 5 is above the valid range and must not be relevant.

        // [GIVEN] Slot number 5
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            FreeTakeProcessDef.IsDisplayFieldRelevant(5),
            'Slot 5 must not be relevant for the FreeTake process.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOne_ReturnsLocationTargetBin()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 1 displays the "Location | Target Bin" caption.

        // [GIVEN] Slot number 1
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Location | Target Bin'
        Assert.AreEqual(
            LocationTargetBinCaptionLbl,
            FreeTakeProcessDef.GetDisplayFieldCaption(1),
            'Slot 1 caption must be ''Location | Target Bin''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsTwo_ReturnsLocationSourceBin()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 2 displays the "Location | Source Bin" caption.

        // [GIVEN] Slot number 2
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Location | Source Bin'
        Assert.AreEqual(
            LocationSourceBinCaptionLbl,
            FreeTakeProcessDef.GetDisplayFieldCaption(2),
            'Slot 2 caption must be ''Location | Source Bin''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsThree_ReturnsLastScanLabel()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 3 displays the Last Scan caption including Bin, Quantity and GTIN.

        // [GIVEN] Slot number 3
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Scan (Bin | Quantity | GTIN)'
        Assert.AreEqual(
            LastScanCaptionLbl,
            FreeTakeProcessDef.GetDisplayFieldCaption(3),
            'Slot 3 caption must be ''Last Scan (Bin | Quantity | GTIN)''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFour_ReturnsLastItem()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 4 displays the Last Item caption.

        // [GIVEN] Slot number 4
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Item'
        Assert.AreEqual(
            LastItemCaptionLbl,
            FreeTakeProcessDef.GetDisplayFieldCaption(4),
            'Slot 4 caption must be ''Last Item''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldCaption]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text.

        // [GIVEN] Slot number 99, which is not defined in the case statement
        // [WHEN/THEN] GetDisplayFieldCaption returns an empty text
        Assert.AreEqual(
            '',
            FreeTakeProcessDef.GetDisplayFieldCaption(99),
            'An undefined slot must return an empty caption.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldValue
    // ------------------------------------------------------------------
    // Slot 1's no-default-location path is covered below; the success path
    // remains dependent on user setup.

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneAndNoDefaultWarehouseEmployee_ReturnsBlankLocation()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        SlotNoLocationTargetBin: Integer;
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldValue]
        // [SCENARIO] Slot 1 triggers InitializeProcessOnce. With no default
        //            Warehouse Employee record for the current user,
        //            SetMDEProcessLocation leaves the Location Code blank.

        // [GIVEN] User Setup exists, but no default Warehouse Employee record for the current user
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();
        SlotNoLocationTargetBin := 1;

        // [WHEN] GetDisplayFieldValue initializes the process
        // [THEN] The location remains blank and the display has no location value
        Assert.AreEqual(
            ' | ',
            FreeTakeProcessDef.GetDisplayFieldValue(SlotNoLocationTargetBin, TempBETFNMDEProcess),
            'Slot 1 must show an empty location and transfer-bin description when no default warehouse employee exists.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Location Code",
            'The process location must remain blank when no default warehouse employee exists.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsTwo_ReturnsLocationAndBinScannedDescr()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldValue]
        // [SCENARIO] Slot 2 concatenates Location Code and Bin Scanned Descr.,
        //            separated by ' | '.

        // [GIVEN] An MDE process record with a Location Code and a Bin Scanned Descr.
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        TempBETFNMDEProcess."Bin Scanned Descr." := 'BIN-05';

        // [WHEN/THEN] GetDisplayFieldValue returns the concatenated value
        Assert.AreEqual(
            'MAIN | BIN-05',
            FreeTakeProcessDef.GetDisplayFieldValue(2, TempBETFNMDEProcess),
            'Slot 2 display value must concatenate Location Code and Bin Scanned Descr. with '' | ''.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsThree_ReturnsLastScanText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldValue]
        // [SCENARIO] Slot 3 returns the Last Scan Text from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text" := 'BIN-05 | 2 | GTIN0000000001';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text
        Assert.AreEqual(
            'BIN-05 | 2 | GTIN0000000001',
            FreeTakeProcessDef.GetDisplayFieldValue(3, TempBETFNMDEProcess),
            'Slot 3 display value must return the Last Scan Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFour_ReturnsLastItemDescription()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldValue]
        // [SCENARIO] Slot 4 returns the Last Item Description Scanned from the MDE process record.

        // [GIVEN] An MDE process record with a Last Item Description Scanned value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item Description Scanned" := 'Jacket Blue M';

        // [WHEN/THEN] GetDisplayFieldValue returns the last item description
        Assert.AreEqual(
            'Jacket Blue M',
            FreeTakeProcessDef.GetDisplayFieldValue(4, TempBETFNMDEProcess),
            'Slot 4 display value must return the Last Item Description Scanned field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [GetDisplayFieldValue]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text. Slot 99 also does
        //            not trigger InitializeProcessOnce, since that only fires for Slot 1.

        // [GIVEN] An initialized MDE process record and slot number 99
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetDisplayFieldValue returns an empty text
        Assert.AreEqual(
            '',
            FreeTakeProcessDef.GetDisplayFieldValue(99, TempBETFNMDEProcess),
            'An undefined slot must return an empty display value.');
    end;

    // ------------------------------------------------------------------
    // IsActionRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsActionRelevant_WhenActionNoIsInRange_ReturnsTrue()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [FreeTake] [IsActionRelevant]
        // [SCENARIO] Actions 1 and 2 (Bins, Picture) are relevant for FreeTake.

        // [GIVEN] Each valid action number 1..2
        for ActionNo := 1 to 2 do
            // [WHEN/THEN] IsActionRelevant returns true
            Assert.IsTrue(
                FreeTakeProcessDef.IsActionRelevant(ActionNo),
                StrSubstNo('Action %1 must be relevant for the FreeTake process.', ActionNo));
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsBelowRange_ReturnsFalse()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsActionRelevant]
        // [SCENARIO] Action 0 is below the valid range and must not be relevant.

        // [GIVEN] Action number 0
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            FreeTakeProcessDef.IsActionRelevant(0),
            'Action 0 must not be relevant for the FreeTake process.');
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsAboveRange_ReturnsFalse()
    var
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [IsActionRelevant]
        // [SCENARIO] Action 3 is above the valid range and must not be relevant.

        // [GIVEN] Action number 3
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            FreeTakeProcessDef.IsActionRelevant(3),
            'Action 3 must not be relevant for the FreeTake process.');
    end;

    // ------------------------------------------------------------------
    // ExecuteAction
    // ------------------------------------------------------------------
    // Only Action 2 "Picture" is covered, and only its side-effect-free
    // early-exit branch plus the platform-level Item.Get() failure branch -
    // same structure as BET FN MDE PutAway Process Def's Action 2. Action 1
    // is ALWAYS blocking (see scope note above).

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemNoIsEmpty_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) exits immediately when Last Item No.
        //            Scanned is empty, without attempting to look up an item or
        //            open a page.

        // [GIVEN] An MDE process record with no Last Item No. Scanned
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item No. Scanned" := '';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreeTakeProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemDoesNotExist_ThrowsError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
        NonExistentItemNo: Code[20];
    begin
        // [FEATURE] [FreeTake] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) fails with a platform Record.Get error
        //            when Last Item No. Scanned is set but no such item exists.

        // [GIVEN] An MDE process record with a Last Item No. Scanned guaranteed not to exist
        NonExistentItemNo := GenerateNonExistentItemNo();
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item No. Scanned" := NonExistentItemNo;

        // [WHEN/THEN] ExecuteAction raises the Item.Get failure
        asserterror FreeTakeProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
        Assert.ExpectedErrorCode('DB:RecordNotFound');
        Assert.ExpectedError(StrSubstNo(ItemDoesNotExistErr, NonExistentItemNo));
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsBelowRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 0 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 0
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreeTakeProcessDef.ExecuteAction(0, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsAboveRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def";
    begin
        // [FEATURE] [FreeTake] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 3 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 3
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreeTakeProcessDef.ExecuteAction(3, TempBETFNMDEProcess);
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

    local procedure ConsumeFirstScanFieldCaption(var FreeTakeProcessDef: Codeunit "BET FN MDE FreeTake Pro Def"; var TempBETFNMDEProcess: Record "BET FN MDE Process" temporary)
    begin
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        FreeTakeProcessDef.GetScanFieldCaption(TempBETFNMDEProcess);
    end;

    local procedure EnsureUserSetupExists()
    var
        UserSetup: Record "User Setup";
        NormalizedUserId: Code[50];
    begin
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(UserSetup."User ID"));
        if UserSetup.Get(NormalizedUserId) then
            exit;

        UserSetup.Init();
        UserSetup."User ID" := NormalizedUserId;
        UserSetup.Insert(false);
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
}
