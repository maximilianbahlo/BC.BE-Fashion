namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;

codeunit 91055 CommissionContractProfileUTest
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;

    /// <summary>
    /// RU-001/RU-009: Both unchanged fixed-rate contracts execute the selected alternative.
    /// </summary>
    [Test]
    procedure FixedContractsUseSelectedCalculator()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        SourceSelection: Codeunit "Commission Contract Selection";
        Selection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        SourceSelection.ConfigureCalculator(Enum::CommissionCalculatorType::"Test Contract");
        SourceSelection.CopyTo(Selection);
        SourceSelection.ConfigureCalculator(Enum::CommissionCalculatorType::Default);
        BindSubscription(Selection);
        CalculatorTests.CalcRateFromDocLineUsesFixedAgentPercent();
        Selection.AssertCalled('Calculator', 'CalculateRateFromDocLine');
        Selection.ClearCalls();
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        Assert.AreEqual(0, SourceSelection.CallCount('Calculator', 'CalculateRateFromEntry'), 'Call evidence must remain on the local selection instance.');
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-005: All six unchanged FX contracts execute the selected alternative.
    /// </summary>
    [Test]
    procedure FxContractsUseSelectedCalculator()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        Selection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Selection.ConfigureCalculator(Enum::CommissionCalculatorType::"Test Contract");
        BindSubscription(Selection);
        CalculatorTests.FxEntryFirstDateHasExactThreeCurrencyAmounts();
        CalculatorTests.FxEntrySecondDateHasExactThreeCurrencyAmounts();
        CalculatorTests.FxEntryCentPrecisionRoundsEachCurrency();
        CalculatorTests.FxEntryDocumentNickelPrecisionKeepsAgentCents();
        CalculatorTests.FxEntryAgentNickelPrecisionKeepsDocumentCents();
        CalculatorTests.FxEntryBothNickelPrecisionsAreIndependent();
        Assert.AreEqual(6, Selection.CallCount('Calculator', 'CalculateRateFromEntry'), 'Every FX contract must execute the selected calculator.');
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-002: A rate of six fails the existing independent expectation of five.
    /// </summary>
    [Test]
    procedure WrongCalculatorFailsUnchangedFixedContract()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        asserterror RunFaultyFixedContract();
        Assert.ExpectedError('Commission % should match entry Commission %');
        Assert.ExpectedError('Expected:<5>');
        Assert.ExpectedError('Actual:<6>');
        TestProfile.ApplyStandard();
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
    end;

    /// <summary>
    /// RU-003: A requested but unconfigured profile fails before calculator execution.
    /// </summary>
    [Test]
    procedure MissingProfileFailsBeforeCalculation()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        Selection: Codeunit "Commission Contract Selection";
        CopiedSelection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        asserterror Selection.CopyTo(CopiedSelection);
        Assert.ExpectedError('The configured commission contract profile has not been supplied.');
        BindSubscription(Selection);
        asserterror CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Assert.ExpectedError('The configured commission contract profile has not been supplied.');
        Assert.AreEqual(0, Selection.CallCount('Calculator', 'CalculateRateFromEntry'), 'An incomplete profile must not reach the calculator.');
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-003: Unknown enum selections are rejected instead of using enum fallback.
    /// </summary>
    [Test]
    procedure UnknownRoleFailsBeforeCalculation()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        Selection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Selection.ConfigureCalculator(Enum::CommissionCalculatorType.FromInteger(-1));
        BindSubscription(Selection);
        asserterror CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Assert.ExpectedError('unknown Calculator selection: -1');
        Assert.AreEqual(0, Selection.CallCount('Calculator', 'CalculateRateFromEntry'), 'Unknown roles must not reach the calculator.');
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-003: Multiple bound selections cannot silently choose the last subscriber.
    /// </summary>
    [Test]
    procedure AmbiguousProfileFailsBeforeCalculation()
    var
        FirstSelection: Codeunit "Commission Contract Selection";
        SecondSelection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        FirstSelection.ConfigureCalculator(Enum::CommissionCalculatorType::Default);
        SecondSelection.ConfigureCalculator(Enum::CommissionCalculatorType::"Test Contract");
        BindSubscription(FirstSelection);
        BindSubscription(SecondSelection);
        asserterror TestProfile.Apply();
        Assert.ExpectedError('Exactly one commission contract profile is allowed; 2 selections are bound.');
        UnbindSubscription(SecondSelection);
        UnbindSubscription(FirstSelection);
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-004: Mock, alternative and expected-error scopes cannot contaminate Standard.
    /// </summary>
    [Test]
    procedure ProfileScopesRestoreStandardAfterMockAndError()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        DispatchTests: Codeunit "Comm Interface Dispatch UTest";
        Selection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        DispatchTests.MockCalculatorIsUsedWhenSetupPointsToIt();
        TestProfile.ApplyStandard();
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Selection.ConfigureCalculator(Enum::CommissionCalculatorType::"Test Contract");
        BindSubscription(Selection);
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        UnbindSubscription(Selection);
        asserterror RunFaultyFixedContract();
        Assert.ExpectedError('Commission % should match entry Commission %');
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        TestProfile.ApplyStandard();
    end;

    /// <summary>
    /// RU-003/RU-004: Changed roles fail the precondition and all seven roles are reapplied.
    /// </summary>
    [Test]
    procedure ChangedRolesFailAndAreReapplied()
    var
        CommissionSetup: Record CommissionSetup;
        CalculatorTests: Codeunit "Commission Calculator UTest";
        Selection: Codeunit "Commission Contract Selection";
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Selection.Configure(
            Enum::CommissionCalculatorType::"Test Contract",
            Enum::CommissionSalesLineMgrType::"Test Contract",
            Enum::CommissionPurchLineMgrType::"Test Contract",
            Enum::CommSalesEntryPosterType::"Test Contract",
            Enum::CommPurchEntryPosterType::"Test Contract",
            Enum::CommSalesDocumentMgrType::"Test Contract",
            Enum::CommPurchDocumentMgrType::Default);
        BindSubscription(Selection);
        TestProfile.Apply();
        Selection.AssertApplied();
        CommissionSetup.SetLoadFields("Calculator Type", "Sales Line Mgr Type", "Purchase Line Mgr Type", "Sales Entry Poster Type", "Purchase Entry Poster Type", "Sales Document Mgr Type", "Purchase Document Mgr Type", "Line Mgr Ext. Mode");
        Assert.IsTrue(CommissionSetup.Get(), 'The applied commission contract setup must exist.');
        CommissionSetup.Validate("Calculator Type", CommissionSetup."Calculator Type"::Default);
        CommissionSetup.Validate("Sales Line Mgr Type", CommissionSetup."Sales Line Mgr Type"::"Sales Default");
        CommissionSetup.Validate("Purchase Line Mgr Type", CommissionSetup."Purchase Line Mgr Type"::"Purchase Default");
        CommissionSetup.Validate("Sales Entry Poster Type", CommissionSetup."Sales Entry Poster Type"::"Sales Default");
        CommissionSetup.Validate("Purchase Entry Poster Type", CommissionSetup."Purchase Entry Poster Type"::"Purchase Default");
        CommissionSetup.Validate("Sales Document Mgr Type", CommissionSetup."Sales Document Mgr Type"::Default);
        CommissionSetup.Modify(true);
        asserterror Selection.AssertApplied();
        Assert.ExpectedError(CommissionSetup.FieldCaption("Calculator Type"));
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
        Selection.AssertApplied();
        Selection.AssertCalled('Calculator', 'CalculateRateFromEntry');
        UnbindSubscription(Selection);
        TestProfile.ApplyStandard();
    end;

    local procedure RunFaultyFixedContract()
    var
        CalculatorTests: Codeunit "Commission Calculator UTest";
        Selection: Codeunit "Commission Contract Selection";
    begin
        Selection.ConfigureCalculator(Enum::CommissionCalculatorType::"Test Fixed Rate Fault");
        BindSubscription(Selection);
        CalculatorTests.CalcRateFromEntryUsesFixedCommissionPercent();
    end;
}