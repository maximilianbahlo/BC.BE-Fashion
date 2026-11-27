namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Resolver] [Interface] [Mock]
codeunit 91037 "Comm Interface Dispatch UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        IsInitialized: Boolean;
        ExpectedMockRate: Decimal;

    [Test]
    procedure MockCalculatorIsUsedWhenSetupPointsToIt()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
    begin
        // [FEATURE] [Commission] [Mock]
        // [SCENARIO] D1: Mock calculator is used when setup points to it

        // [GIVEN] Setup FN demonstration data
        Initialize();
        ExpectedMockRate := 99.99;

        // [GIVEN] Setup points to Mock implementation
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;

        BETFNCommissionSetup.Validate("Calculator Type", BETFNCommissionSetup."Calculator Type"::"Test Mock");
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [WHEN] GetCalculator is called and rate is calculated
        Calculator := CommissionCalculatorResolver.GetCalculator();
        BETFNDocumentCommissionLn.Init();
        ActualRate := Calculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 100, 119, 0);

        // [THEN] Result contains the unique mock constant (99.99)
        Assert.AreEqual(ExpectedMockRate, ActualRate, 'Mock calculator should return 99.99');
    end;

    [Test]
    procedure RevertingSetupSwitchesBackToDefault()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
    begin
        // [FEATURE] [Commission] [Mock]
        // [SCENARIO] D2: Reverting setup switches back to default

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup points to Mock implementation
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;

        BETFNCommissionSetup.Validate("Line Mgr Ext. Mode", BETFNCommissionSetup."Line Mgr Ext. Mode"::Interface);
        BETFNCommissionSetup.Validate("Calculator Type", BETFNCommissionSetup."Calculator Type"::"Test Mock");
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [GIVEN] Verify mock is used
        Calculator := CommissionCalculatorResolver.GetCalculator();
        PrepareFixedRateDocumentLine(BETFNDocumentCommissionLn);
        ActualRate := Calculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 100, 119, 0);
        Assert.AreEqual(99.99, ActualRate, 'Mock calculator should return 99.99');

        // [WHEN] Setup is reverted to Default
        if not BETFNCommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNCommissionSetup.TableCaption(), '');
        BETFNCommissionSetup.Validate("Calculator Type", BETFNCommissionSetup."Calculator Type"::Default);
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [WHEN] Calculator is called again
        Calculator := CommissionCalculatorResolver.GetCalculator();
        PrepareFixedRateDocumentLine(BETFNDocumentCommissionLn);
        ActualRate := Calculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 100, 119, 0);

        // [THEN] The standard calculator returns the exact fixed rate and net base.
        Assert.AreEqual(5, ActualRate, 'Default calculator must return the configured fixed rate 5.');
        BETFNDocumentCommissionLn.TestField("Base Amount", 100);
        BETFNDocumentCommissionLn.TestField("Manual Commission", false);
        CommissionSetupCache.InvalidateCache();
    end;

    #region local
    local procedure PrepareFixedRateDocumentLine(var DocumentCommissionLine: Record DocumentCommissionLine)
    begin
        Clear(DocumentCommissionLine);
        DocumentCommissionLine.Init();
#pragma warning disable PC0037
        DocumentCommissionLine."Commission Rate" := 5;
#pragma warning restore PC0037
        DocumentCommissionLine.Validate(Amount, 100);
        DocumentCommissionLine.Validate("Amount Including VAT", 119);
        DocumentCommissionLine.Validate("Currency Code", '');
        DocumentCommissionLine.Validate("Posting Date", 20260115D);
    end;

    local procedure Initialize()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        BETFNLazySetup: Codeunit "LazySetupFixture";
        CommissionSetupCache: Codeunit CommissionSetupCache;
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        // Ensure clean setup state
        if BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Validate("Calculator Type", BETFNCommissionSetup."Calculator Type"::Default);
            BETFNCommissionSetup.Modify(false);
        end;
        CommissionSetupCache.InvalidateCache();

        IsInitialized := true;
        Commit(); // Preserve the one-time setup across test transaction rollbacks.
    end;
    #endregion
}
