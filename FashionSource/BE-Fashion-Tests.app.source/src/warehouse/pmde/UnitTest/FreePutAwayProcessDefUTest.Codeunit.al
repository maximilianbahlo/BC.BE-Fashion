namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Item;
using System.Security.User;
using Microsoft.Warehouse.Setup;

/// <summary>
/// Unit tests for BET FN MDE FreePutAway Pro Def interface methods.
///
/// Scope note - what is intentionally NOT covered here, and why (same reasoning
/// as FreeTakeProcessDefUTest, since both delegate into the same
/// BET FN MDE Free Movement Mgt / BET FN MDE General Mgt sources):
///   - Process, empty scan value branch: unconditionally calls
///     BET FN MDE General Mgt.LookupWarehouseEmployee with an empty barcode,
///     confirmed from that method's own source to unconditionally open a
///     Warehouse Employee lookup page (Page.RunModal). Not unit-testable without
///     a ModalPageHandler.
///   - Process, non-empty scan value branch beyond the format check: delegates to
///     BET FN MDE Free Movement Mgt.HandleScanFieldValidateFreePutAway, which
///     classifies the scanned value via BET FN MDE General Mgt.WhatIsScanned.
///     Driving that deterministically into a specific classification (Location /
///     Bin / EAN / invalid) needs controlling ten-plus unrelated tables at once -
///     IntegrationTest scope, not UnitTest (see FreeTakeProcessDefUTest's scope
///     note for the full table list). Only the CheckScanValueFormat
///     length-defect branch (shared with both other Process Def implementations,
///     since it is the same General Mgt method) is covered below.
///   - GetDisplayFieldValue, Slot 1, success path: InitializeProcessOnce's own
///     effect is fully known (InitMDEProcessForFreePutAway just sets Process
///     Type), and GetUserLocation()'s failure path is deterministic and covered
///     below (no TryFunction guard, so a missing default Warehouse Employee - or
///     a missing User Setup record, whichever check GetUserLocation() reaches
///     first - throws). The SUCCESS path would additionally require a User Setup
///     record, a default Warehouse Employee record, and a Location with
///     "Bin Mandatory" = true - IntegrationTest-scope setup, so it stays excluded
///     here.
///   - ExecuteAction, Action 1 "Bins": SKUInformationShowBinsFromItemVariant is
///     confirmed from its own source to unconditionally call
///     BETFNMDEBinContents.RunModal() in every case, wrapped only in
///     [TryFunction] to suppress errors, not to avoid the modal page. Not
///     unit-testable.
///   - ExecuteAction, Action 2 "Picture", existing-item branch: opens a modal
///     page. Note this codeunit's ShowPicture guards on "Item No." (not
///     "Last Item No. Scanned" like FreeTake's) - the empty-check and
///     Item.Get() failure tests below use that field accordingly.
///
/// Design note (not a test finding, but worth a look in review): the Label
/// backing Slot 1's caption is named LocationTargetBinCaptionLbl but holds the
/// text 'Location | Source Bin' - name and value disagree. The tests below
/// assert the actual literal text, not the variable name.
///
/// Language note: every asserted caption/text below is a literal or a Label
/// declared directly in BET FN MDE FreePutAway Pro Def / BET FN MDE Free
/// Movement Mgt / BET FN MDE General Mgt, all of which are visible in their
/// source. Declared as Locked labels below, using the same names as their
/// source counterparts where they exist.
///
/// Test order mirrors the method order in the implementation codeunit.
/// </summary>
codeunit 92139 FreePutAwayProcessDefUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        FreePutAwayCaptionLbl: Label 'Free Put Away', Locked = true;
        ChooseLocationLbl: Label 'Choose Location', Locked = true;
        ScanLocationLbl: Label 'Scan Location', Locked = true;
        ScanSourceBinLbl: Label 'Scan Source Bin', Locked = true;
        ScanGTINLbl: Label 'Scan GTIN', Locked = true;
        ScanTargetBinLbl: Label 'Scan Target Bin', Locked = true;
        LocationSourceBinCaptionLbl: Label 'Location | Source Bin', Locked = true;
        BarcodeCaptionLbl: Label 'Barcode', Locked = true;
        ItemDescCaptionLbl: Label 'Item Desc.', Locked = true;
        BinProposalCaptionLbl: Label 'Bin Proposal', Locked = true;
        LastScanCaptionLbl: Label 'Last Scan (GTIN | Quantity | Bin)', Locked = true;
        LastItemCaptionLbl: Label 'Last Item', Locked = true;

    // ------------------------------------------------------------------
    // Process
    // ------------------------------------------------------------------
    // Only the "scan value too long" defect-echo branch is covered - see the
    // scope note in the codeunit's documentation comment for everything else
    // excluded here.

    [Test]
    procedure Process_WhenScanValueExceedsMaxLength_ReturnsFalse()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        ErrorText: Text;
        OversizedScanValue: Text;
        MaxScanValueLength: Integer;
    begin
        // [FEATURE] [FreePutAway] [Process]
        // [SCENARIO] A scan value longer than 20 characters is rejected by
        //            CheckScanValueFormat, the same shared BET FN MDE General
        //            Mgt method used by the other two Process Def
        //            implementations.
        //
        //            KNOWN DEFECT (same root cause as documented in
        //            PutAwayProcessDefUTest / FreeTakeProcessDefUTest):
        //            BET FN MDE General Mgt.CheckScanValueFormat declares its
        //            ErrorText parameter WITHOUT "var", so the "too long"
        //            message it builds internally is discarded on return. This
        //            test documents the CURRENT behavior; it does not assert
        //            that this is correct.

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
            FreePutAwayProcessDef.Process(TempBETFNMDEProcess, OversizedScanValue, ErrorText),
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
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetButtonCaption]
        // [SCENARIO] GetButtonCaption returns "Choose Location" before a
        //            location has been selected.

        // [GIVEN] An MDE process record without a location
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetButtonCaption returns 'Choose Location'
        Assert.AreEqual(
            ChooseLocationLbl,
            FreePutAwayProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Choose Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsSet_ReturnsFreePutAwayCaption()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetButtonCaption]
        // [SCENARIO] GetButtonCaption returns "Free Put Away" after a
        //            location has been selected.

        // [GIVEN] An MDE process record with a location
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] GetButtonCaption returns 'Free Put Away'
        Assert.AreEqual(
            FreePutAwayCaptionLbl,
            FreePutAwayProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'GetButtonCaption must return ''Free Put Away'' when Location Code is set.');
    end;

    // ------------------------------------------------------------------
    // IsButtonRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsButtonRelevant_WhenCalled_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsButtonRelevant]
        // [SCENARIO] The button is unconditionally relevant for Free Put Away,
        //            regardless of the process record's state.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            FreePutAwayProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must always be relevant for the FreePutAway process.');
    end;

    // ------------------------------------------------------------------
    // GetScanFieldCaption
    // ------------------------------------------------------------------
    // Unlike FreeTakeProcessDefUTest's equivalent, GetScanFieldCaption here has
    // no "requested once" guard - it delegates to GetPutBoxLabelFreePutAway on
    // every call, so each of its three branches is tested independently with a
    // single, direct call.

    [Test]
    procedure GetScanFieldCaption_WhenLocationCodeIsEmptyOnInitialization_ReturnsScanLocationLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetScanFieldCaption]
        // [SCENARIO] The first call initializes the process. With no default
        //            warehouse employee, the process remains without a
        //            location and returns 'Scan Location'.

        // [GIVEN] No default warehouse employee and a freshly created process
        //            definition instance
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan Location'
        Assert.AreEqual(
            ScanLocationLbl,
            FreePutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan Location'' when no location is available.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenTransferBinCodeSetAndBarcodeEmpty_ReturnsScanGTINLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetScanFieldCaption]
        // [SCENARIO] After initialization, with a location and Transfer Bin
        //            Code set but no Barcode, the caption is 'Scan GTIN'.

        // [GIVEN] A process initialized without a default location, then a
        //            location and Transfer Bin Code set
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();
        FreePutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        TempBETFNMDEProcess."Transfer Bin Code" := 'BIN-01';

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan GTIN'
        Assert.AreEqual(
            ScanGTINLbl,
            FreePutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan GTIN'' when Transfer Bin Code is set and Barcode is empty.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenTransferBinCodeAndBarcodeSet_ReturnsScanTargetBinLabel()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetScanFieldCaption]
        // [SCENARIO] After initialization, with a location, Transfer Bin Code
        //            and Barcode set, the caption is 'Scan Target Bin'.

        // [GIVEN] A process initialized without a default location, then a
        //            location, Transfer Bin Code and Barcode set
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();
        FreePutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess);
        TempBETFNMDEProcess."Location Code" := 'MAIN';
        TempBETFNMDEProcess."Transfer Bin Code" := 'BIN-01';
        TempBETFNMDEProcess.Barcode := 'GTIN0000000001';

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan Target Bin'
        Assert.AreEqual(
            ScanTargetBinLbl,
            FreePutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan Target Bin'' when Transfer Bin Code and Barcode are both set.');
    end;

    // ------------------------------------------------------------------
    // IsFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsFieldRelevant_WhenQuantityFieldNo_ReturnsTrue()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsFieldRelevant]
        // [SCENARIO] The Quantity field is the only relevant field for the FreePutAway process.

        // [GIVEN] The field number of the Quantity field
        // [WHEN/THEN] IsFieldRelevant returns true
        Assert.IsTrue(
            FreePutAwayProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Quantity)),
            'Quantity field must be relevant for the FreePutAway process.');
    end;

    [Test]
    procedure IsFieldRelevant_WhenOtherFieldNo_ReturnsFalse()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsFieldRelevant]
        // [SCENARIO] Fields other than Quantity are not relevant for the FreePutAway process.

        // [GIVEN] The field number of the Barcode field (not Quantity)
        // [WHEN/THEN] IsFieldRelevant returns false
        Assert.IsFalse(
            FreePutAwayProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Barcode)),
            'Barcode field must not be relevant for the FreePutAway process.');
    end;

    // ------------------------------------------------------------------
    // IsDisplayFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsInRange_ReturnsTrue()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        SlotNo: Integer;
    begin
        // [FEATURE] [FreePutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slots 1 to 6 are all relevant display slots for the FreePutAway process.

        // [GIVEN] Each valid slot number 1..6
        for SlotNo := 1 to 6 do
            // [WHEN/THEN] IsDisplayFieldRelevant returns true
            Assert.IsTrue(
                FreePutAwayProcessDef.IsDisplayFieldRelevant(SlotNo),
                StrSubstNo('Slot %1 must be relevant for the FreePutAway process.', SlotNo));
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsBelowRange_ReturnsFalse()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 0 is below the valid range and must not be relevant.

        // [GIVEN] Slot number 0
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            FreePutAwayProcessDef.IsDisplayFieldRelevant(0),
            'Slot 0 must not be relevant for the FreePutAway process.');
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsAboveRange_ReturnsFalse()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 7 is above the valid range and must not be relevant.

        // [GIVEN] Slot number 7
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            FreePutAwayProcessDef.IsDisplayFieldRelevant(7),
            'Slot 7 must not be relevant for the FreePutAway process.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOne_ReturnsLocationSourceBin()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 1 displays the "Location | Source Bin" caption. See
        //            the design note in the codeunit's documentation comment
        //            about the backing Label's misleading name.

        // [GIVEN] Slot number 1
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Location | Source Bin'
        Assert.AreEqual(
            LocationSourceBinCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(1),
            'Slot 1 caption must be ''Location | Source Bin''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsTwo_ReturnsBarcode()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 2 displays the "Barcode" caption.

        // [GIVEN] Slot number 2
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Barcode'
        Assert.AreEqual(
            BarcodeCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(2),
            'Slot 2 caption must be ''Barcode''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsThree_ReturnsItemDesc()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 3 displays the "Item Desc." caption.

        // [GIVEN] Slot number 3
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Item Desc.'
        Assert.AreEqual(
            ItemDescCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(3),
            'Slot 3 caption must be ''Item Desc.''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFour_ReturnsBinProposal()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 4 displays the "Bin Proposal" caption.

        // [GIVEN] Slot number 4
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Bin Proposal'
        Assert.AreEqual(
            BinProposalCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(4),
            'Slot 4 caption must be ''Bin Proposal''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFive_ReturnsLastScanLabel()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 5 displays the Last Scan caption including GTIN, Quantity and Bin.

        // [GIVEN] Slot number 5
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Scan (GTIN | Quantity | Bin)'
        Assert.AreEqual(
            LastScanCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(5),
            'Slot 5 caption must be ''Last Scan (GTIN | Quantity | Bin)''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsSix_ReturnsLastItem()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 6 displays the Last Item caption.

        // [GIVEN] Slot number 6
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Item'
        Assert.AreEqual(
            LastItemCaptionLbl,
            FreePutAwayProcessDef.GetDisplayFieldCaption(6),
            'Slot 6 caption must be ''Last Item''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldCaption]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text.

        // [GIVEN] Slot number 99, which is not defined in the case statement
        // [WHEN/THEN] GetDisplayFieldCaption returns an empty text
        Assert.AreEqual(
            '',
            FreePutAwayProcessDef.GetDisplayFieldCaption(99),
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
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 1 triggers InitializeProcessOnce. With no default
        //            Warehouse Employee record for the current user,
        //            SetMDEProcessLocation leaves the Location Code blank.

        // [GIVEN] A User Setup record for the current user and no default Warehouse Employee record
        EnsureUserSetupExists();
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();

        // [WHEN] GetDisplayFieldValue initializes the process
        // [THEN] The location remains blank and the display has no location value
        Assert.AreEqual(
            ' | ',
            FreePutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'Slot 1 must show an empty location and transfer-bin description when no default warehouse employee exists.');
        Assert.AreEqual(
            '',
            TempBETFNMDEProcess."Location Code",
            'The process location must remain blank when no default warehouse employee exists.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsTwo_ReturnsBarcode()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 2 returns the Barcode from the MDE process record.

        // [GIVEN] An MDE process record with a Barcode value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess.Barcode := 'GTIN0000000001';

        // [WHEN/THEN] GetDisplayFieldValue returns the barcode
        Assert.AreEqual(
            'GTIN0000000001',
            FreePutAwayProcessDef.GetDisplayFieldValue(2, TempBETFNMDEProcess),
            'Slot 2 display value must return the Barcode field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsThree_ReturnsItemDescriptionColourAndSize()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 3 concatenates Item Descr., Colour Description and
        //            Size, separated by single spaces (not ' | ' like the other
        //            slots).

        // [GIVEN] An MDE process record with Item Descr., Colour Description and Size set
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item Descr." := 'Jacket';
        TempBETFNMDEProcess."Colour Description" := 'Blue';
        TempBETFNMDEProcess.Size := 'M';

        // [WHEN/THEN] GetDisplayFieldValue returns the concatenated value
        Assert.AreEqual(
            'Jacket Blue M',
            FreePutAwayProcessDef.GetDisplayFieldValue(3, TempBETFNMDEProcess),
            'Slot 3 display value must concatenate Item Descr., Colour Description and Size with single spaces.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFour_ReturnsFirstBinText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 4 returns the First Bin Text from the MDE process record.

        // [GIVEN] An MDE process record with a First Bin Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."First Bin Text" := 'BIN-05';

        // [WHEN/THEN] GetDisplayFieldValue returns the first bin text
        Assert.AreEqual(
            'BIN-05',
            FreePutAwayProcessDef.GetDisplayFieldValue(4, TempBETFNMDEProcess),
            'Slot 4 display value must return the First Bin Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFive_ReturnsLastScanText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 5 returns the Last Scan Text from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text" := 'GTIN0000000001 | 2 | BIN-05';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text
        Assert.AreEqual(
            'GTIN0000000001 | 2 | BIN-05',
            FreePutAwayProcessDef.GetDisplayFieldValue(5, TempBETFNMDEProcess),
            'Slot 5 display value must return the Last Scan Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsSix_ReturnsLastItemDescription()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 6 returns the Last Item Description Scanned from the MDE process record.

        // [GIVEN] An MDE process record with a Last Item Description Scanned value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item Description Scanned" := 'Jacket Blue M';

        // [WHEN/THEN] GetDisplayFieldValue returns the last item description
        Assert.AreEqual(
            'Jacket Blue M',
            FreePutAwayProcessDef.GetDisplayFieldValue(6, TempBETFNMDEProcess),
            'Slot 6 display value must return the Last Item Description Scanned field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [GetDisplayFieldValue]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text. Slot 99 also does
        //            not trigger InitializeProcessOnce, since that only fires for Slot 1.

        // [GIVEN] An initialized MDE process record and slot number 99
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetDisplayFieldValue returns an empty text
        Assert.AreEqual(
            '',
            FreePutAwayProcessDef.GetDisplayFieldValue(99, TempBETFNMDEProcess),
            'An undefined slot must return an empty display value.');
    end;

    // ------------------------------------------------------------------
    // IsActionRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsActionRelevant_WhenActionNoIsInRange_ReturnsTrue()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [FreePutAway] [IsActionRelevant]
        // [SCENARIO] Actions 1 and 2 (Bins, Picture) are relevant for FreePutAway.

        // [GIVEN] Each valid action number 1..2
        for ActionNo := 1 to 2 do
            // [WHEN/THEN] IsActionRelevant returns true
            Assert.IsTrue(
                FreePutAwayProcessDef.IsActionRelevant(ActionNo),
                StrSubstNo('Action %1 must be relevant for the FreePutAway process.', ActionNo));
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsBelowRange_ReturnsFalse()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsActionRelevant]
        // [SCENARIO] Action 0 is below the valid range and must not be relevant.

        // [GIVEN] Action number 0
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            FreePutAwayProcessDef.IsActionRelevant(0),
            'Action 0 must not be relevant for the FreePutAway process.');
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsAboveRange_ReturnsFalse()
    var
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [IsActionRelevant]
        // [SCENARIO] Action 3 is above the valid range and must not be relevant.

        // [GIVEN] Action number 3
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            FreePutAwayProcessDef.IsActionRelevant(3),
            'Action 3 must not be relevant for the FreePutAway process.');
    end;

    // ------------------------------------------------------------------
    // ExecuteAction
    // ------------------------------------------------------------------
    // Only Action 2 "Picture" is covered, and only its side-effect-free
    // early-exit branch plus the platform-level Item.Get() failure branch -
    // same structure as the other two Process Def implementations' Action 2,
    // except this codeunit guards on "Item No.", not "Last Item No. Scanned".
    // Action 1 is ALWAYS blocking (see scope note above).

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemNoIsEmpty_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) exits immediately when Item No. is
        //            empty, without attempting to look up an item or open a page.

        // [GIVEN] An MDE process record with no Item No.
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item No." := '';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreePutAwayProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemDoesNotExist_ThrowsError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
        NonExistentItemNo: Code[20];
    begin
        // [FEATURE] [FreePutAway] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) fails when Item No. is set but no such
        //            item exists. Assert the platform Record.Get failure code
        //            and the missing item number.

        // [GIVEN] An MDE process record with an Item No. guaranteed not to exist
        NonExistentItemNo := GenerateNonExistentItemNo();
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item No." := NonExistentItemNo;

        // [WHEN/THEN] ExecuteAction raises an error
        asserterror FreePutAwayProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
        Assert.ExpectedErrorCode('DB:RecordNotFound');
        Assert.ExpectedError(NonExistentItemNo);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsBelowRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 0 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 0
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreePutAwayProcessDef.ExecuteAction(0, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsAboveRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        FreePutAwayProcessDef: Codeunit "BET FN MDE FreePutAway Pro Def";
    begin
        // [FEATURE] [FreePutAway] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 3 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 3
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        FreePutAwayProcessDef.ExecuteAction(3, TempBETFNMDEProcess);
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

    local procedure EnsureUserSetupExists()
    var
        UserSetup: Record "User Setup";
        NormalizedUserId: Code[50];
    begin
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(UserSetup."User ID"));
        if not UserSetup.Get(NormalizedUserId) then begin
            UserSetup.Init();
            UserSetup."User ID" := NormalizedUserId;
            UserSetup.Insert(false);
        end;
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
