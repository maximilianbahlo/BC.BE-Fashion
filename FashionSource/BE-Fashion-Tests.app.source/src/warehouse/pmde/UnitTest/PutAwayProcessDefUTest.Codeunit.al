namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Warehouse.Setup;
using Microsoft.Inventory.Item;

/// <summary>
/// Unit tests for BET FN MDE PutAway Process Def interface methods.
///
/// BET FN MDE Put Away Mgt's source is now available. It confirmed every
/// existing assertion in this file (Process's five scenarios, all four
/// IsButtonRelevant scenarios, and all seven GetScanFieldCaption scenarios trace
/// through exactly as originally written - none needed correction), and closed
/// the previously-excluded Slot 1 success path (see below).
///
/// Scope note - what is intentionally NOT covered here, and why:
///   - Process: the input combination "empty scan value AND empty Location Code"
///     always reaches BET FN MDE General Mgt.LookupWarehouseEmployee with an empty
///     barcode, which unconditionally opens a Warehouse Employee lookup page
///     (Page.RunModal). Not unit-testable without a ModalPageHandler.
///   - Process / HandleScanFieldValidate: branches beyond the format check and the
///     "Location Code empty, scanned value not a known Warehouse Employee location"
///     path are excluded - WhatIsScanned touches ten-plus tables (same
///     IntegrationTest-scope reasoning as the other three implementations), and
///     ScanEANAndBin delegates to BET FN MDE Post Documents, whose own
///     ProcessInputPutAwayWhseReceipt would additionally need a real Bin,
///     put-away document, and inventory to reach - also IntegrationTest scope.
///     ScanPutAwayDocument's fallback (no matching document number scanned)
///     opens a selection list page regardless.
///   - GetDisplayFieldValue, Slot 1: both branches of InitializeProcessOnce are
///     now covered - no default Warehouse Employee (Location Code unchanged),
///     and a default Warehouse Employee found, both with and without the
///     resolved location using the Put-away Worksheet (confirmed via
///     InitMDEProcessForPutAwayFromReceipt's now-known trivial, side-effect-free
///     behavior). Not covered: the UserLocation.Get() failure branch inside
///     InitializeProcessOnce (a default Warehouse Employee pointing to a
///     Location Code that itself doesn't exist) - a data-inconsistency edge
///     case not worth manufacturing.
///   - ExecuteAction, Action 1 "Bins": SKUInformationShowBinsFromItemVariant
///     unconditionally opens a modal page in every branch. Not unit-testable.
///   - ExecuteAction, Action 3 "Change Location": always resets Location Code to ''
///     before calling ScanLocation with an empty scan value, which always reaches
///     the same blocking Warehouse Employee lookup page described above for Process.
///     Not unit-testable.
///   - ExecuteAction, Action 2 "Picture", existing-item branch: opens a modal page.
///
/// Known defect documented by a test in this file (Process_WhenScanValueExceedsMaxLength):
///   BET FN MDE General Mgt.CheckScanValueFormat declares its ErrorText parameter
///   without "var". The "too long" message it builds is discarded on return, so
///   Process/HandleScanFieldValidate report failure without a reason. See the test
///   for details; do not treat this as intended behavior.
///
/// Language note: expected caption and error texts below are declared as Locked
/// labels (e.g. SelectLocationLbl, LocationDoesNotExistErr) so the base-language
/// (EN) assumption is explicit. These tests compare against the EN wording of the
/// Labels in BET FN MDE PutAway Process Def / BET FN MDE Put Away Mgt and will
/// fail if the test container's language is switched and those source Labels are
/// translated.
/// </summary>
codeunit 92148 PutAwayProcessDefUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        LocationDoesNotExistErr: Label 'Location %1 doesn''t exist.', Comment = '%1 = Location Code', Locked = true;
        NoPutAwayDocumentsErr: Label 'No put-away documents found for location %1.', Comment = '%1 = Location Code', Locked = true;
        UserNotWarehouseEmployeeErr: Label 'User is not set up as a warehouse employee for location %1.', Comment = '%1 = Location Code', Locked = true;
        SelectLocationLbl: Label 'Select Location', Locked = true;
        SelectPutAwayLbl: Label 'Select Put-Away', Locked = true;
        ScanLocationLbl: Label 'Scan Location', Locked = true;
        ScanGTINLbl: Label 'Scan GTIN', Locked = true;
        ScanBinLbl: Label 'Scan Bin', Locked = true;
        SelectPutAwayDocumentLbl: Label 'Select Put-Away Document', Locked = true;
        LocationCodeCaptionLbl: Label 'Location Code', Locked = true;
        BarcodeCaptionLbl: Label 'Barcode', Locked = true;
        ItemDescCaptionLbl: Label 'Item Desc.', Locked = true;
        BinProposalCaptionLbl: Label 'Bin Proposal', Locked = true;
        LastScanCaptionLbl: Label 'Last Scan (GTIN | Quantity | Bin)', Locked = true;
        LastItemCaptionLbl: Label 'Last Item', Locked = true;
        ItemDoesNotExistErr: Label 'The Item does not exist. Identification fields and values: No.=''%1''', Comment = '%1 = Item No.', Locked = true;
        NoSuchLocationTok: Label 'UTESTNOLOC', Locked = true;
        WorksheetLocationTok: Label 'UTESTWS1', Locked = true;
        NoWorksheetLocationTok: Label 'UTESTWS0', Locked = true;
        NoSuchEmployeeLocationTok: Label 'UTESTNOEMP', Locked = true;
        PresetLocationTok: Label 'UTESTPRESET', Locked = true;
        SlotMustBeRelevantLbl: Label 'Slot %1 must be relevant for the PutAway process.', Comment = '%1 = Slot number', Locked = true;

    [Test]
    procedure Process_WhenScanValueEmptyAndLocationDoesNotExist_ReturnsFalseWithError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] An empty scan with a Location Code already set, where the
        //            location does not exist, is rejected.

        // [GIVEN] An MDE process record with a Location Code that has no Location record
        EnsureLocationDoesNotExist(NoSuchLocationTok);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoSuchLocationTok;

        // [WHEN] Process is called with an empty scan value
        // [THEN] Process returns false with the location-not-existing error
        Assert.IsFalse(
            PutAwayProcessDef.Process(TempBETFNMDEProcess, '', ErrorText),
            'Process must return false when the location does not exist.');
        Assert.AreEqual(
            StrSubstNo(LocationDoesNotExistErr, NoSuchLocationTok),
            ErrorText,
            'ErrorText must report that the location does not exist.');
    end;

    [Test]
    procedure Process_WhenScanValueEmptyAndLocationUsesPutAwayWorksheet_ReturnsTrueAndSetsProcessType()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] An empty scan with a Location Code already set, where the
        //            location uses the Put-away Worksheet, succeeds and initializes
        //            the process for "Put-away from Receipt".

        // [GIVEN] An MDE process record with a Location Code that uses the Put-away Worksheet
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := WorksheetLocationTok;

        // [WHEN] Process is called with an empty scan value
        // [THEN] Process returns true and sets Process Type to "Put-away from Receipt"
        Assert.IsTrue(
            PutAwayProcessDef.Process(TempBETFNMDEProcess, '', ErrorText),
            'Process must return true when the location uses the Put-away Worksheet.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt",
            TempBETFNMDEProcess."Process Type",
            'Process Type must be set to "Put-away from Receipt".');
    end;

    [Test]
    procedure Process_WhenScanValueEmptyAndLocationHasNoPutAwayWorksheetAndNoDocument_ReturnsFalseWithError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] An empty scan with a Location Code already set, where the
        //            location does not use the Put-away Worksheet and no put-away
        //            document exists for it, is rejected. Assumes the dedicated test
        //            location code has no pre-existing Warehouse Activity Header of
        //            type Put-away attached.

        // [GIVEN] An MDE process record with a Location Code that does not use the
        // Put-away Worksheet and has no put-away documents
        CreateLocationWithPutAwayWorksheet(NoWorksheetLocationTok, false);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoWorksheetLocationTok;

        // [WHEN] Process is called with an empty scan value
        // [THEN] Process returns false with the no-document-found error
        Assert.IsFalse(
            PutAwayProcessDef.Process(TempBETFNMDEProcess, '', ErrorText),
            'Process must return false when no put-away document exists for the location.');
        Assert.AreEqual(
            StrSubstNo(NoPutAwayDocumentsErr, NoWorksheetLocationTok),
            ErrorText,
            'ErrorText must report that no put-away documents were found.');
    end;

    [Test]
    procedure Process_WhenScanValueExceedsMaxLength_ReturnsFalse()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ErrorText: Text;
        OversizedScanValue: Text;
        MaxScanValueLength: Integer;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] A scan value longer than 20 characters is rejected by
        //            CheckScanValueFormat.
        //
        //            KNOWN DEFECT: BET FN MDE General Mgt.CheckScanValueFormat
        //            declares its ErrorText parameter WITHOUT "var", so the
        //            "too long" message it builds internally is discarded on
        //            return. The caller only learns that Process failed (false),
        //            not why - ErrorText stays whatever it was before the call.
        //            This test documents the CURRENT behavior; it does not assert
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
            PutAwayProcessDef.Process(TempBETFNMDEProcess, OversizedScanValue, ErrorText),
            'Process must return false for a scan value longer than 20 characters.');
        Assert.AreEqual(
            '',
            ErrorText,
            'Known defect: ErrorText is not propagated because CheckScanValueFormat''s ErrorText parameter is not declared as var.');
    end;

    [Test]
    procedure Process_WhenScanValueDoesNotMatchWarehouseEmployeeLocation_ReturnsFalseWithError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ErrorText: Text;
    begin
        // [FEATURE] [PutAway] [Process]
        // [SCENARIO] A non-empty scan value, with no Location Code set yet, is
        //            treated as a location scan. If the current user has no
        //            Warehouse Employee record for that value, the scan is rejected.

        // [GIVEN] An MDE process record with no Location Code, and a scan value that
        // is not assigned to the current user as a Warehouse Employee location
        EnsureWarehouseEmployeeDoesNotExist(NoSuchEmployeeLocationTok);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := '';

        // [WHEN] Process is called with the scan value
        // [THEN] Process returns false with the not-assigned error
        Assert.IsFalse(
            PutAwayProcessDef.Process(TempBETFNMDEProcess, NoSuchEmployeeLocationTok, ErrorText),
            'Process must return false when the scanned value is not a location assigned to the current user.');
        Assert.AreEqual(
            StrSubstNo(UserNotWarehouseEmployeeErr, NoSuchEmployeeLocationTok),
            ErrorText,
            'ErrorText must report that the user is not assigned to the location.');
    end;

    // ------------------------------------------------------------------
    // GetButtonCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsEmpty_ReturnsSelectLocation()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetButtonCaption]
        // [SCENARIO] When Location Code is empty, GetButtonCaption returns 'Select Location'.

        // [GIVEN] An MDE process record with no Location Code
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := '';

        // [WHEN/THEN] GetButtonCaption returns 'Select Location'
        Assert.AreEqual(
            SelectLocationLbl,
            PutAwayProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'Caption must be ''Select Location'' when Location Code is empty.');
    end;

    [Test]
    procedure GetButtonCaption_WhenLocationCodeIsFilled_ReturnsSelectPutAway()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetButtonCaption]
        // [SCENARIO] When Location Code is set, GetButtonCaption returns 'Select Put-Away'.

        // [GIVEN] An MDE process record with a Location Code
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := 'MAIN';

        // [WHEN/THEN] GetButtonCaption returns 'Select Put-Away'
        Assert.AreEqual(
            SelectPutAwayLbl,
            PutAwayProcessDef.GetButtonCaption(TempBETFNMDEProcess),
            'Caption must be ''Select Put-Away'' when Location Code is set.');
    end;

    // ------------------------------------------------------------------
    // IsButtonRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsButtonRelevant_WhenLocationCodeIsEmpty_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsButtonRelevant]
        // [SCENARIO] When Location Code is empty, the button is always relevant.

        // [GIVEN] An MDE process record with no Location Code
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := '';

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            PutAwayProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must be relevant when Location Code is empty.');
    end;

    [Test]
    procedure IsButtonRelevant_WhenLocationDoesNotExist_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsButtonRelevant]
        // [SCENARIO] When the Location Code is set but no Location record exists,
        //            UsesPutAwayWorksheet returns false, so the button stays relevant.

        // [GIVEN] A Location Code guaranteed to have no Location record
        EnsureLocationDoesNotExist(NoSuchLocationTok);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoSuchLocationTok;

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            PutAwayProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must be relevant when the location does not exist.');
    end;

    [Test]
    procedure IsButtonRelevant_WhenLocationUsesPutAwayWorksheet_ReturnsFalse()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsButtonRelevant]
        // [SCENARIO] When the location uses the Put-away Worksheet, the button
        //            is not relevant (the worksheet process takes over).

        // [GIVEN] A Location with "Use Put-away Worksheet" = true
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := WorksheetLocationTok;

        // [WHEN/THEN] IsButtonRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must not be relevant when the location uses the Put-away Worksheet.');
    end;

    [Test]
    procedure IsButtonRelevant_WhenLocationDoesNotUsePutAwayWorksheet_ReturnsTrue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsButtonRelevant]
        // [SCENARIO] When the location does not use the Put-away Worksheet,
        //            the button remains relevant.

        // [GIVEN] A Location with "Use Put-away Worksheet" = false
        CreateLocationWithPutAwayWorksheet(NoWorksheetLocationTok, false);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoWorksheetLocationTok;

        // [WHEN/THEN] IsButtonRelevant returns true
        Assert.IsTrue(
            PutAwayProcessDef.IsButtonRelevant(TempBETFNMDEProcess),
            'Button must be relevant when the location does not use the Put-away Worksheet.');
    end;

    // ------------------------------------------------------------------
    // GetScanFieldCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetScanFieldCaption_WhenLocationCodeIsEmpty_ReturnsScanLocation()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When Location Code is empty, the scan field prompts to scan a location.

        // [GIVEN] An MDE process record with no Location Code
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := '';

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan Location'
        Assert.AreEqual(
            ScanLocationLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan Location'' when no location is set.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationDoesNotExistAndScanStateIsDefault_ReturnsScanGTIN()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When Location is set but does not exist and Scan State is 0,
        //            NeedsPutAwayDocSelection returns false, prompting to scan a GTIN.

        // [GIVEN] A non-existent location and Scan State = 0
        EnsureLocationDoesNotExist(NoSuchLocationTok);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoSuchLocationTok;
        TempBETFNMDEProcess."Scan State" := 0;

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan GTIN'
        Assert.AreEqual(
            ScanGTINLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan GTIN'' when location does not exist and Scan State is 0.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationDoesNotExistAndScanStateIsBin_ReturnsScanBin()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When Location is set but does not exist and Scan State is 1,
        //            prompts to scan a bin.

        // [GIVEN] A non-existent location and Scan State = 1
        EnsureLocationDoesNotExist(NoSuchLocationTok);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoSuchLocationTok;
        TempBETFNMDEProcess."Scan State" := 1;

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan Bin'
        Assert.AreEqual(
            ScanBinLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan Bin'' when location does not exist and Scan State is 1.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationUsesPutAwayWorksheetAndScanStateIsDefault_ReturnsScanGTIN()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When the location uses the Put-away Worksheet,
        //            NeedsPutAwayDocSelection is false regardless of Source
        //            Document No., and Scan State 0 prompts to scan a GTIN.

        // [GIVEN] A location using the Put-away Worksheet and Scan State = 0
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := WorksheetLocationTok;
        TempBETFNMDEProcess."Scan State" := 0;

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan GTIN'
        Assert.AreEqual(
            ScanGTINLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan GTIN'' when the location uses the Put-away Worksheet and Scan State is 0.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationUsesPutAwayWorksheetAndScanStateIsBin_ReturnsScanBin()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When the location uses the Put-away Worksheet and Scan State
        //            is 1, prompts to scan a bin.

        // [GIVEN] A location using the Put-away Worksheet and Scan State = 1
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := WorksheetLocationTok;
        TempBETFNMDEProcess."Scan State" := 1;

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan Bin'
        Assert.AreEqual(
            ScanBinLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan Bin'' when the location uses the Put-away Worksheet and Scan State is 1.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationNeedsPutAwayDocSelection_ReturnsSelectPutAwayDocument()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When the location does not use the Put-away Worksheet and no
        //            document has been selected yet, prompts to select a put-away
        //            document.

        // [GIVEN] A location that does not use the Put-away Worksheet and no Source Document No.
        CreateLocationWithPutAwayWorksheet(NoWorksheetLocationTok, false);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoWorksheetLocationTok;
        TempBETFNMDEProcess."Source Document No." := '';

        // [WHEN/THEN] GetScanFieldCaption returns 'Select Put-Away Document'
        Assert.AreEqual(
            SelectPutAwayDocumentLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Select Put-Away Document'' when a put-away document still needs to be selected.');
    end;

    [Test]
    procedure GetScanFieldCaption_WhenLocationHasNoWorksheetButDocumentAlreadySelected_ReturnsScanGTIN()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetScanFieldCaption]
        // [SCENARIO] When the location does not use the Put-away Worksheet but a
        //            put-away document has already been selected, prompts to scan
        //            a GTIN like any other active process.

        // [GIVEN] A location that does not use the Put-away Worksheet and a Source Document No. already set
        CreateLocationWithPutAwayWorksheet(NoWorksheetLocationTok, false);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := NoWorksheetLocationTok;
        TempBETFNMDEProcess."Source Document No." := 'PA-001';
        TempBETFNMDEProcess."Scan State" := 0;

        // [WHEN/THEN] GetScanFieldCaption returns 'Scan GTIN'
        Assert.AreEqual(
            ScanGTINLbl,
            PutAwayProcessDef.GetScanFieldCaption(TempBETFNMDEProcess),
            'Scan field caption must be ''Scan GTIN'' once a put-away document has been selected.');
    end;

    // ------------------------------------------------------------------
    // IsFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsFieldRelevant_WhenQuantityFieldNo_ReturnsTrue()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsFieldRelevant]
        // [SCENARIO] The Quantity field is the only relevant field for the PutAway process.

        // [GIVEN] The field number of the Quantity field
        // [WHEN/THEN] IsFieldRelevant returns true
        Assert.IsTrue(
            PutAwayProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Quantity)),
            'Quantity field must be relevant for the PutAway process.');
    end;

    [Test]
    procedure IsFieldRelevant_WhenOtherFieldNo_ReturnsFalse()
    var
        BETFNMDEProcess: Record "BET FN MDE Process";
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsFieldRelevant]
        // [SCENARIO] Fields other than Quantity are not relevant for the PutAway process.

        // [GIVEN] The field number of the Barcode field (not Quantity)
        // [WHEN/THEN] IsFieldRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsFieldRelevant(BETFNMDEProcess.FieldNo(Barcode)),
            'Barcode field must not be relevant for the PutAway process.');
    end;

    // ------------------------------------------------------------------
    // IsDisplayFieldRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsInRange_ReturnsTrue()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        SlotNo: Integer;
    begin
        // [FEATURE] [PutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slots 1 to 6 are all relevant display slots for the PutAway process.

        // [GIVEN] Each valid slot number 1..6
        for SlotNo := 1 to 6 do
            // [WHEN/THEN] IsDisplayFieldRelevant returns true
            Assert.IsTrue(
                PutAwayProcessDef.IsDisplayFieldRelevant(SlotNo),
                StrSubstNo(SlotMustBeRelevantLbl, SlotNo));
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsBelowRange_ReturnsFalse()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 0 is below the valid range and must not be relevant.

        // [GIVEN] Slot number 0
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsDisplayFieldRelevant(0),
            'Slot 0 must not be relevant for the PutAway process.');
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenSlotNoIsAboveRange_ReturnsFalse()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsDisplayFieldRelevant]
        // [SCENARIO] Slot 7 is above the valid range and must not be relevant.

        // [GIVEN] Slot number 7
        // [WHEN/THEN] IsDisplayFieldRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsDisplayFieldRelevant(7),
            'Slot 7 must not be relevant for the PutAway process.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldCaption
    // ------------------------------------------------------------------

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOne_ReturnsLocationCode()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 1 displays the Location Code caption.

        // [GIVEN] Slot number 1
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Location Code'
        Assert.AreEqual(
            LocationCodeCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(1),
            'Slot 1 caption must be ''Location Code''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsTwo_ReturnsBarcode()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 2 displays the Barcode caption.

        // [GIVEN] Slot number 2
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Barcode'
        Assert.AreEqual(
            BarcodeCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(2),
            'Slot 2 caption must be ''Barcode''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsThree_ReturnsItemDesc()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 3 displays the Item Description caption.

        // [GIVEN] Slot number 3
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Item Desc.'
        Assert.AreEqual(
            ItemDescCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(3),
            'Slot 3 caption must be ''Item Desc.''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFour_ReturnsBinProposal()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 4 displays the Bin Proposal caption.

        // [GIVEN] Slot number 4
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Bin Proposal'
        Assert.AreEqual(
            BinProposalCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(4),
            'Slot 4 caption must be ''Bin Proposal''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsFive_ReturnsLastScanLabel()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 5 displays the Last Scan caption including GTIN, Quantity and Bin.

        // [GIVEN] Slot number 5
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Scan (GTIN | Quantity | Bin)'
        Assert.AreEqual(
            LastScanCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(5),
            'Slot 5 caption must be ''Last Scan (GTIN | Quantity | Bin)''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsSix_ReturnsLastItem()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] Slot 6 displays the Last Item caption.

        // [GIVEN] Slot number 6
        // [WHEN/THEN] GetDisplayFieldCaption returns 'Last Item'
        Assert.AreEqual(
            LastItemCaptionLbl,
            PutAwayProcessDef.GetDisplayFieldCaption(6),
            'Slot 6 caption must be ''Last Item''.');
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldCaption]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text.

        // [GIVEN] Slot number 99, which is not defined in the case statement
        // [WHEN/THEN] GetDisplayFieldCaption returns an empty text
        Assert.AreEqual(
            '',
            PutAwayProcessDef.GetDisplayFieldCaption(99),
            'An undefined slot must return an empty caption.');
    end;

    // ------------------------------------------------------------------
    // GetDisplayFieldValue
    // ------------------------------------------------------------------
    // Slot 1's failure-free branches are covered further below by the
    // GetDisplayFieldValue_WhenSlotOne... tests.

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsTwo_ReturnsBarcodeFieldValue()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 2 returns the Barcode value from the MDE process record.

        // [GIVEN] An MDE process record with a Barcode value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess.Barcode := 'BC-001';

        // [WHEN/THEN] GetDisplayFieldValue returns the barcode
        Assert.AreEqual(
            'BC-001',
            PutAwayProcessDef.GetDisplayFieldValue(2, TempBETFNMDEProcess),
            'Slot 2 display value must return the Barcode field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsThree_ReturnsItemDescriptionParts()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ExpectedValue: Text;
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 3 concatenates Item Description, Colour Description and Size.

        // [GIVEN] An MDE process record with item description parts
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item Descr." := 'Jacket';
        TempBETFNMDEProcess."Colour Description" := 'Blue';
        TempBETFNMDEProcess.Size := 'M';
        ExpectedValue := 'Jacket Blue M';

        // [WHEN/THEN] GetDisplayFieldValue returns the concatenated description
        Assert.AreEqual(
            ExpectedValue,
            PutAwayProcessDef.GetDisplayFieldValue(3, TempBETFNMDEProcess),
            'Slot 3 display value must concatenate Item Descr., Colour Description and Size.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFour_ReturnsFirstBinText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 4 returns the First Bin Text from the MDE process record.

        // [GIVEN] An MDE process record with a First Bin Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."First Bin Text" := 'ZONE-A / BIN-01';

        // [WHEN/THEN] GetDisplayFieldValue returns the bin text
        Assert.AreEqual(
            'ZONE-A / BIN-01',
            PutAwayProcessDef.GetDisplayFieldValue(4, TempBETFNMDEProcess),
            'Slot 4 display value must return the First Bin Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsFive_ReturnsLastScanText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 5 returns the Last Scan Text from the MDE process record.

        // [GIVEN] An MDE process record with a Last Scan Text value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Scan Text" := 'BC-001 | 2 | BIN-01';

        // [WHEN/THEN] GetDisplayFieldValue returns the last scan text
        Assert.AreEqual(
            'BC-001 | 2 | BIN-01',
            PutAwayProcessDef.GetDisplayFieldValue(5, TempBETFNMDEProcess),
            'Slot 5 display value must return the Last Scan Text field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsSix_ReturnsLastItemDescription()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 6 returns the Last Item Description Scanned from the MDE process record.

        // [GIVEN] An MDE process record with a Last Item Description Scanned value
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Last Item Description Scanned" := 'Jacket Blue M';

        // [WHEN/THEN] GetDisplayFieldValue returns the last item description
        Assert.AreEqual(
            'Jacket Blue M',
            PutAwayProcessDef.GetDisplayFieldValue(6, TempBETFNMDEProcess),
            'Slot 6 display value must return the Last Item Description Scanned field value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotNoIsOutOfRange_ReturnsEmptyText()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] The case statement has no else branch, so an undefined slot
        //            falls through and returns an empty text. Slot 99 also does
        //            not trigger InitializeProcessOnce, since that only fires for Slot 1.

        // [GIVEN] An initialized MDE process record and slot number 99
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] GetDisplayFieldValue returns an empty text
        Assert.AreEqual(
            '',
            PutAwayProcessDef.GetDisplayFieldValue(99, TempBETFNMDEProcess),
            'An undefined slot must return an empty display value.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneAndNoDefaultWarehouseEmployee_ReturnsLocationCodeUnchanged()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] Slot 1 triggers InitializeProcessOnce. When the current user
        //            has no default Warehouse Employee record, FindFirst() returns
        //            false and the existing Location Code is returned unchanged.
        //            This is the one branch of InitializeProcessOnce that is
        //            deterministic without a ModalPageHandler - see the scope note
        //            in the codeunit's documentation comment for what remains excluded.

        // [GIVEN] No default Warehouse Employee record for the current user, and an
        // MDE process record with a Location Code already set
        EnsureNoDefaultWarehouseEmployee();
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := PresetLocationTok;

        // [WHEN/THEN] GetDisplayFieldValue returns the unchanged Location Code
        Assert.AreEqual(
            PresetLocationTok,
            PutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'Slot 1 must return the Location Code unchanged when no default Warehouse Employee record exists.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneCalledTwice_InitializesOnlyOnce()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] The ProcessInitialized guard means InitializeProcessOnce runs
        //            only on the first Slot 1 call on a given PutAwayProcessDef
        //            instance. A default Warehouse Employee record created between
        //            two calls must not affect the second call's result.

        // [GIVEN] No default Warehouse Employee record and an MDE process record
        // with a Location Code already set
        EnsureNoDefaultWarehouseEmployee();
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Location Code" := PresetLocationTok;

        // [WHEN] Slot 1 is read once, then a default Warehouse Employee record is
        // created, then Slot 1 is read a second time on the same instance
        PutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess);
        CreateDefaultWarehouseEmployee(WorksheetLocationTok);

        // [THEN] The second call still returns the original Location Code, proving
        // InitializeProcessOnce did not run again
        Assert.AreEqual(
            PresetLocationTok,
            PutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'InitializeProcessOnce must not run a second time on the same PutAwayProcessDef instance.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneAndDefaultEmployeeFoundWithoutWorksheet_SetsLocationCodeOnly()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] When a default Warehouse Employee record IS found,
        //            InitializeProcessOnce sets Location Code from it. Since the
        //            resolved location does not use the Put-away Worksheet,
        //            BET FN MDE Put Away Mgt.InitMDEProcessForPutAwayFromReceipt
        //            is never called, so Process Type stays unset. Confirmed
        //            testable now that InitMDEProcessForPutAwayFromReceipt's own
        //            source is known (a trivial, side-effect-free field
        //            assignment) - previously excluded as unverified.

        // [GIVEN] A default Warehouse Employee record for the current user,
        // pointing to a location that does not use the Put-away Worksheet
        CreateLocationWithPutAwayWorksheet(NoWorksheetLocationTok, false);
        EnsureNoDefaultWarehouseEmployee();
        CreateDefaultWarehouseEmployee(NoWorksheetLocationTok);
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] Slot 1 returns the resolved Location Code, and Process
        // Type is not set to "Put-away from Receipt"
        Assert.AreEqual(
            NoWorksheetLocationTok,
            PutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'Slot 1 must return the Location Code resolved from the default Warehouse Employee record.');
        Assert.AreNotEqual(
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt",
            TempBETFNMDEProcess."Process Type",
            'Process Type must not be set to "Put-away from Receipt" when the resolved location does not use the Put-away Worksheet.');
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenSlotOneAndDefaultEmployeeFoundWithWorksheet_SetsLocationCodeAndProcessType()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [GetDisplayFieldValue]
        // [SCENARIO] When a default Warehouse Employee record is found and the
        //            resolved location uses the Put-away Worksheet,
        //            InitMDEProcessForPutAwayFromReceipt is called and sets
        //            Process Type to "Put-away from Receipt".

        // [GIVEN] A default Warehouse Employee record for the current user,
        // pointing to a location that uses the Put-away Worksheet
        CreateLocationWithPutAwayWorksheet(WorksheetLocationTok, true);
        EnsureNoDefaultWarehouseEmployee();
        CreateDefaultWarehouseEmployee(WorksheetLocationTok);
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] Slot 1 returns the resolved Location Code, and Process
        // Type is set to "Put-away from Receipt"
        Assert.AreEqual(
            WorksheetLocationTok,
            PutAwayProcessDef.GetDisplayFieldValue(1, TempBETFNMDEProcess),
            'Slot 1 must return the Location Code resolved from the default Warehouse Employee record.');
        Assert.AreEqual(
            TempBETFNMDEProcess."Process Type"::"Put-away from Receipt",
            TempBETFNMDEProcess."Process Type",
            'Process Type must be set to "Put-away from Receipt" when the resolved location uses the Put-away Worksheet.');
    end;

    // ------------------------------------------------------------------
    // IsActionRelevant
    // ------------------------------------------------------------------

    [Test]
    procedure IsActionRelevant_WhenActionNoIsInRange_ReturnsTrue()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [PutAway] [IsActionRelevant]
        // [SCENARIO] Actions 1, 2 and 3 (Bins, Picture, Change Location) are relevant for PutAway.

        // [GIVEN] Each valid action number 1..3
        for ActionNo := 1 to 3 do
            // [WHEN/THEN] IsActionRelevant returns true
            Assert.IsTrue(
                PutAwayProcessDef.IsActionRelevant(ActionNo),
                StrSubstNo('Action %1 must be relevant for the PutAway process.', ActionNo));
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsBelowRange_ReturnsFalse()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsActionRelevant]
        // [SCENARIO] Action 0 is below the valid range and must not be relevant.

        // [GIVEN] Action number 0
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsActionRelevant(0),
            'Action 0 must not be relevant for the PutAway process.');
    end;

    [Test]
    procedure IsActionRelevant_WhenActionNoIsAboveRange_ReturnsFalse()
    var
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [IsActionRelevant]
        // [SCENARIO] Action 4 (Statistics) is not relevant for PutAway.

        // [GIVEN] Action number 4
        // [WHEN/THEN] IsActionRelevant returns false
        Assert.IsFalse(
            PutAwayProcessDef.IsActionRelevant(4),
            'Action 4 must not be relevant for the PutAway process.');
    end;

    // ------------------------------------------------------------------
    // ExecuteAction
    // ------------------------------------------------------------------
    // Only Action 2 "Picture" is covered, and only its side-effect-free
    // early-exit branch plus the platform-level Item.Get() failure branch.
    // Actions 1 and 3 are ALWAYS blocking (see scope note above) - not a
    // matter of missing information, but confirmed from the source of
    // BET FN MDE General Mgt and BET FN MDE Put Away Mgt.

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemNoIsEmpty_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) exits immediately when Item No. is empty,
        //            without attempting to look up an item or open a page.

        // [GIVEN] An MDE process record with no Item No.
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item No." := '';

        // [WHEN/THEN] ExecuteAction completes without raising an error
        PutAwayProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionTwoAndItemDoesNotExist_ThrowsError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
        NonExistentItemNo: Code[20];
    begin
        // [FEATURE] [PutAway] [ExecuteAction]
        // [SCENARIO] Action 2 (Picture) attempts Item.Get when Item No. is set,
        //            and reports its expected missing-item failure when the item
        //            does not exist.

        // [GIVEN] An MDE process record with an Item No. guaranteed not to exist
        NonExistentItemNo := GenerateNonExistentItemNo();
        TempBETFNMDEProcess.Init();
        TempBETFNMDEProcess."Item No." := NonExistentItemNo;

        // [WHEN/THEN] ExecuteAction raises the Item.Get missing-item error
        asserterror PutAwayProcessDef.ExecuteAction(2, TempBETFNMDEProcess);
        Assert.ExpectedError(StrSubstNo(ItemDoesNotExistErr, NonExistentItemNo));
        Assert.ExpectedErrorCode('DB:RecordNotFound');
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsBelowRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 0 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 0
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        PutAwayProcessDef.ExecuteAction(0, TempBETFNMDEProcess);
    end;

    [Test]
    procedure ExecuteAction_WhenActionNoIsAboveRange_DoesNotThrow()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        PutAwayProcessDef: Codeunit "BET FN MDE PutAway Process Def";
    begin
        // [FEATURE] [PutAway] [ExecuteAction]
        // [SCENARIO] The case statement has no else branch, so Action 4 falls
        //            through silently without raising an error or side effect.

        // [GIVEN] An initialized MDE process record and Action number 4
        TempBETFNMDEProcess.Init();

        // [WHEN/THEN] ExecuteAction completes without raising an error
        PutAwayProcessDef.ExecuteAction(4, TempBETFNMDEProcess);
    end;

    // ------------------------------------------------------------------
    // Test data helpers (local to this codeunit; not promoted to a shared
    // lib Fixture, since no other test codeunit currently needs them - see
    // Test-Library-Types-and-Test-Levels.md, section *Fixture, "Use when").
    // Tokens are declared in the var section at the top of this codeunit.
    // ------------------------------------------------------------------

    local procedure EnsureLocationDoesNotExist(LocationCode: Code[10])
    var
        Location: Record Location;
    begin
        if Location.Get(LocationCode) then
            Location.Delete(true);
    end;

    local procedure CreateLocationWithPutAwayWorksheet(LocationCode: Code[10]; UsesWorksheet: Boolean)
    var
        Location: Record Location;
    begin
        if Location.Get(LocationCode) then
            Location.Delete(true);

        Location.Init();
        Location.Validate(Code, LocationCode);
        Location.Validate("Use Put-away Worksheet", UsesWorksheet);
        Location.Insert(true);
    end;

    local procedure GenerateNonExistentItemNo(): Code[20]
    var
        Item: Record Item;
    begin
        // GUID-derived value avoids relying on Item.Delete succeeding, which
        // could fail on related ledger entries or remove data other tests expect.
        exit(CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(Item."No.")));
    end;

    local procedure EnsureWarehouseEmployeeDoesNotExist(LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NormalizedUserId: Code[50];
    begin
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID"));
        if WarehouseEmployee.Get(NormalizedUserId, LocationCode) then
            WarehouseEmployee.Delete(true);
    end;

    local procedure EnsureNoDefaultWarehouseEmployee()
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NormalizedUserId: Code[50];
    begin
        // Mirrors the exact query used by InitializeProcessOnce, so the test
        // controls precisely the condition the SUT branches on.
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID"));
        WarehouseEmployee.SetRange("User ID", NormalizedUserId);
        WarehouseEmployee.SetRange(Default, true);
        WarehouseEmployee.DeleteAll(true);
    end;

    local procedure CreateDefaultWarehouseEmployee(LocationCode: Code[10])
    var
        WarehouseEmployee: Record "Warehouse Employee";
        NormalizedUserId: Code[50];
    begin
        NormalizedUserId := CopyStr(UserId(), 1, MaxStrLen(WarehouseEmployee."User ID"));
        if WarehouseEmployee.Get(NormalizedUserId, LocationCode) then begin
            // A pre-existing non-default record would otherwise make
            // InitializeProcessOnce's Default = true filter find nothing.
            WarehouseEmployee.Validate(Default, true);
            WarehouseEmployee.Modify(true);
            exit;
        end;
        WarehouseEmployee.Init();
        WarehouseEmployee.Validate("User ID", NormalizedUserId);
        WarehouseEmployee.Validate("Location Code", LocationCode);
        WarehouseEmployee.Validate(Default, true);
        WarehouseEmployee.Insert(true);
    end;
}
