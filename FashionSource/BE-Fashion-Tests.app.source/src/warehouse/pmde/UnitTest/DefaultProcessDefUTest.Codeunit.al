namespace BeTerna.Fashion.Test.Warehouse;

using System.TestLibraries.Utilities;

/// <summary>
/// Unit tests for BET FN MDE Default Process Def.
/// The default implementation is the fallback assigned to unmapped enum values
/// of BET FN Universal Scan Process. It is a guard: every interface method must
/// fail loudly instead of returning a neutral value, so that a misconfigured
/// process tile cannot silently open an empty Universal Scan Page.
/// Test order mirrors the method order in the implementation codeunit.
/// </summary>
codeunit 92149 DefaultProcessDefUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        GuardErrorTok: Label 'The default implementation of BETFNScanProcessDefinition is not intended for use. The page must be opened via a process tile with a valid process type.', Locked = true;
        TestGtinTok: Label 'GTIN0000000001', Locked = true;

    [Test]
    procedure Process_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        ErrorText: Text;
    begin
        // [FEATURE] [Default Process Def] [Process]
        // [SCENARIO] The default implementation must not process a scanned value.

        // [GIVEN] An initialized MDE process record and a scanned value
        TempBETFNMDEProcess.Init();

        // [WHEN] Process is called on the default implementation
        asserterror DefaultProcessDef.Process(TempBETFNMDEProcess, TestGtinTok, ErrorText);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure GetButtonCaption_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
    begin
        // [FEATURE] [Default Process Def] [GetButtonCaption]
        // [SCENARIO] The default implementation must not supply a button caption.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN] GetButtonCaption is called on the default implementation
        asserterror DefaultProcessDef.GetButtonCaption(TempBETFNMDEProcess);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure IsButtonRelevant_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
    begin
        // [FEATURE] [Default Process Def] [IsButtonRelevant]
        // [SCENARIO] The default implementation must not decide button relevance.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN] IsButtonRelevant is called on the default implementation
        asserterror DefaultProcessDef.IsButtonRelevant(TempBETFNMDEProcess);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure GetScanFieldCaption_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
    begin
        // [FEATURE] [Default Process Def] [GetScanFieldCaption]
        // [SCENARIO] The default implementation must not supply a scan field caption.

        // [GIVEN] An initialized MDE process record
        TempBETFNMDEProcess.Init();

        // [WHEN] GetScanFieldCaption is called on the default implementation
        asserterror DefaultProcessDef.GetScanFieldCaption(TempBETFNMDEProcess);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure IsFieldRelevant_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
    begin
        // [FEATURE] [Default Process Def] [IsFieldRelevant]
        // [SCENARIO] The default implementation must not decide field relevance.

        // [GIVEN] The field number of an existing field
        TempBETFNMDEProcess.Init();

        // [WHEN] IsFieldRelevant is called on the default implementation
        asserterror DefaultProcessDef.IsFieldRelevant(TempBETFNMDEProcess.FieldNo(Quantity));

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure IsDisplayFieldRelevant_WhenCalled_ThrowsGuardError()
    var
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        DisplaySlotNo: Integer;
    begin
        // [FEATURE] [Default Process Def] [IsDisplayFieldRelevant]
        // [SCENARIO] The default implementation must not decide display slot relevance.

        // [GIVEN] A valid display slot number
        DisplaySlotNo := 1;

        // [WHEN] IsDisplayFieldRelevant is called on the default implementation
        asserterror DefaultProcessDef.IsDisplayFieldRelevant(DisplaySlotNo);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure GetDisplayFieldCaption_WhenCalled_ThrowsGuardError()
    var
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        DisplaySlotNo: Integer;
    begin
        // [FEATURE] [Default Process Def] [GetDisplayFieldCaption]
        // [SCENARIO] The default implementation must not supply a display slot caption.

        // [GIVEN] A valid display slot number
        DisplaySlotNo := 1;

        // [WHEN] GetDisplayFieldCaption is called on the default implementation
        asserterror DefaultProcessDef.GetDisplayFieldCaption(DisplaySlotNo);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure GetDisplayFieldValue_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        DisplaySlotNo: Integer;
    begin
        // [FEATURE] [Default Process Def] [GetDisplayFieldValue]
        // [SCENARIO] The default implementation must not supply a display slot value.
        //            This method is also the lazy-init entry point of the Universal
        //            Scan Page, so a silent empty return would be particularly harmful.

        // [GIVEN] An initialized MDE process record and a valid display slot number
        TempBETFNMDEProcess.Init();
        DisplaySlotNo := 1;

        // [WHEN] GetDisplayFieldValue is called on the default implementation
        asserterror DefaultProcessDef.GetDisplayFieldValue(DisplaySlotNo, TempBETFNMDEProcess);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure IsActionRelevant_WhenCalled_ThrowsGuardError()
    var
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [Default Process Def] [IsActionRelevant]
        // [SCENARIO] The default implementation must not decide action relevance.

        // [GIVEN] A valid action number
        ActionNo := 1;

        // [WHEN] IsActionRelevant is called on the default implementation
        asserterror DefaultProcessDef.IsActionRelevant(ActionNo);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;

    [Test]
    procedure ExecuteAction_WhenCalled_ThrowsGuardError()
    var
        TempBETFNMDEProcess: Record "BET FN MDE Process" temporary;
        DefaultProcessDef: Codeunit "BET FN MDE Default Process Def";
        ActionNo: Integer;
    begin
        // [FEATURE] [Default Process Def] [ExecuteAction]
        // [SCENARIO] The default implementation must not execute an action.

        // [GIVEN] An initialized MDE process record and a valid action number
        TempBETFNMDEProcess.Init();
        ActionNo := 1;

        // [WHEN] ExecuteAction is called on the default implementation
        asserterror DefaultProcessDef.ExecuteAction(ActionNo, TempBETFNMDEProcess);

        // [THEN] The guard error is raised
        Assert.ExpectedError(GuardErrorTok);
    end;
}
