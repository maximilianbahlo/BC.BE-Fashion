namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Resolver] [Interface]
codeunit 91039 "Commission Resolver UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        IsInitialized: Boolean;

    [Test]
    procedure ResolverReturnsDefaultWhenSetupEmpty()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        DocCommLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        ActualRate: Decimal;
        Calculator: Interface ICommissionCalculator;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R1: Resolver returns Default implementation when setup is empty

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup record deleted
        if BETFNCommissionSetup.Get() then
            BETFNCommissionSetup.Delete(false);

        CommissionSetupCache.InvalidateCache();

        // [WHEN] GetCalculator is called
        Calculator := CommissionCalculatorResolver.GetCalculator();

        // [THEN] Default implementation returns 0 for empty input (Test Mock would return 99.99)
        ActualRate := Calculator.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);
        Assert.AreEqual(0, ActualRate, 'Default implementation must return 0 for empty input');
    end;

    [Test]
    procedure ResolverHonoursSetupValue()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        DocCommLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        ActualRate: Decimal;
        Calculator: Interface ICommissionCalculator;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R2: Resolver honours setup value

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup configured with Test Mock calculator
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;

        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::"Test Mock");
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [WHEN] GetCalculator is called
        Calculator := CommissionCalculatorResolver.GetCalculator();

        // [THEN] Test Mock implementation returns its sentinel value 99.99
        ActualRate := Calculator.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);
        Assert.AreEqual(99.99, ActualRate, 'Test Mock implementation must return 99.99');
    end;

    [Test]
    procedure ResolverCachesSetupAcrossCalls()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        DocCommLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Rate1: Decimal;
        Rate2: Decimal;
        Calculator1: Interface ICommissionCalculator;
        Calculator2: Interface ICommissionCalculator;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R3: Resolver caches setup across calls

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup configured with Test Mock calculator
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;

        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::"Test Mock");
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [GIVEN] Read calculator once — loads Test Mock (99.99) into cache
        Calculator1 := CommissionCalculatorResolver.GetCalculator();
        Rate1 := Calculator1.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);

        // [GIVEN] Change setup in DB to Default WITHOUT calling InvalidateCache
        if not BETFNCommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNCommissionSetup.TableCaption(), '');
        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::Default);
        BETFNCommissionSetup.Modify(false);

        // [WHEN] Read calculator again without InvalidateCache
        Calculator2 := CommissionCalculatorResolver.GetCalculator();
        Rate2 := Calculator2.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);

        // [THEN] Both calls return 99.99 — cache served Test Mock despite DB change to Default
        Assert.AreEqual(99.99, Rate1, 'First call must return Test Mock rate (99.99)');
        Assert.AreEqual(99.99, Rate2, 'Cached call must still return Test Mock rate after DB change');
    end;

    [Test]
    procedure InvalidateCacheReloadsSetup()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        DocCommLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Rate1: Decimal;
        Rate2: Decimal;
        Calculator1: Interface ICommissionCalculator;
        Calculator2: Interface ICommissionCalculator;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R4: InvalidateCache reloads setup

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup configured with Default calculator
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Validate("Key", '');
            BETFNCommissionSetup.Insert(false);
        end;

        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::Default);
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [GIVEN] Read calculator once — loads Default (0) into cache
        Calculator1 := CommissionCalculatorResolver.GetCalculator();
        Rate1 := Calculator1.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);

        // [GIVEN] Change setup to Test Mock and call InvalidateCache
        if not BETFNCommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(BETFNCommissionSetup.TableCaption(), '');
        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::"Test Mock");
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [WHEN] Read calculator again after InvalidateCache
        Calculator2 := CommissionCalculatorResolver.GetCalculator();
        Rate2 := Calculator2.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);

        // [THEN] First call returned Default (0); after InvalidateCache new call returns Test Mock (99.99)
        Assert.AreEqual(0, Rate1, 'Before InvalidateCache: Default implementation must return 0');
        Assert.AreEqual(99.99, Rate2, 'After InvalidateCache: Test Mock implementation must return 99.99');
    end;

    [Test]
    procedure ResolverGettersAllFiveInterfaces()
    var
        BETFNCommissionSetup: Record CommissionSetup;
        DocCommLine: Record DocumentCommissionLine;
        CommEntryPosterResolver: Codeunit CommEntryPosterResolver;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        ActualRate: Decimal;
        Calculator: Interface ICommissionCalculator;
        SalesEntryPoster: Interface ICommissionEntryPoster;
        PurchaseEntryPoster: Interface ICommissionEntryPoster;
        LineMgr: Interface ICommissionLineMgr;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R5: Resolver getters for all five interfaces

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Setup configured with Default calculator; the resolver cache is session-wide
        if not BETFNCommissionSetup.Get() then begin
            BETFNCommissionSetup.Init();
            BETFNCommissionSetup.Insert(false);
        end;
        BETFNCommissionSetup.Validate("Calculator Type", CommissionCalculatorType::Default);
        BETFNCommissionSetup.Modify(false);
        CommissionSetupCache.InvalidateCache();

        // [WHEN] All five getters are called
        Calculator := CommissionCalculatorResolver.GetCalculator();
        LineMgr := CommissionLineMgrResolver.GetSalesLineMgr();
        LineMgr := CommissionLineMgrResolver.GetPurchaseLineMgr();
        SalesEntryPoster := CommEntryPosterResolver.GetSalesEntryPoster();
        PurchaseEntryPoster := CommEntryPosterResolver.GetPurchaseEntryPoster();

        // [THEN] Calculator returns Default rate (0) for empty input; all other getters return without error
        ActualRate := Calculator.CalculateRateFromDocLine(DocCommLine, 0, 0, 0);
        Assert.AreEqual(0, ActualRate, 'Default Calculator implementation must return 0 for empty input');
    end;

    [Test]
    procedure GetLineMgrReturnsInterface()
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        LineMgr: Interface ICommissionLineMgr;
    begin
        // [FEATURE] [Commission] [Resolver]
        // [SCENARIO] R6: Resolver GetSalesLineMgr returns interface

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [WHEN] GetSalesLineMgr is called
        LineMgr := CommissionLineMgrResolver.GetSalesLineMgr();

        // [THEN] Interface is returned without error
        Assert.IsTrue(true, 'GetSalesLineMgr returns interface');
    end;

    #region local
    local procedure Initialize()
    var
        BETFNLazySetup: Codeunit "LazySetupFixture";
    begin
        if IsInitialized then
            exit;

        BETFNLazySetup.Run();

        IsInitialized := true;
        Commit(); // Preserve the one-time setup across test transaction rollbacks.
    end;
    #endregion
}
