namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Sales.Customer;
using Microsoft.Sales.Document;
using System.IO;
using System.TestLibraries.Utilities;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

// [FEATURE] [Commission] [Calculator] [Rate Calculation]
codeunit 91038 "Commission Calculator UTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit Assert;
        CommissionScenario: Codeunit "Commission Scenario";
        IsInitialized: Boolean;

    [Test]
    procedure FxDocumentFirstPostingDateUsesFactorTwo()
    begin
        // [FEATURE] Commission / CALC-03 / Posting-date exchange rate
        // [SCENARIO] Document 200 at factor 2 reaches the LCY minimum 100.
        // [GIVEN] Currency factors 2 and 4 on consecutive fixed dates.
        // [WHEN] The document is calculated on the first date.
        // [THEN] The selected rate is 7 and the document-currency base is 200.
        VerifyFxDocumentRate(20260115D, 7);
    end;

    [Test]
    procedure FxDocumentSecondPostingDateUsesFactorFour()
    begin
        // [FEATURE] Commission / CALC-03 / Posting-date exchange rate
        // [SCENARIO] Document 200 at factor 4 remains below LCY minimum 100.
        // [GIVEN] Currency factors 2 and 4 on consecutive fixed dates.
        // [WHEN] The document is calculated on the second date.
        // [THEN] The selected rate is 5 and the document-currency base is 200.
        VerifyFxDocumentRate(20260116D, 5);
    end;

    [Test]
    procedure FxEntryFirstDateHasExactThreeCurrencyAmounts()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-03 / Three-currency amounts
        // [SCENARIO] LCY 100 produces document 200 and agent commission 15.
        // [GIVEN] Fixed rate 5, document factor 2 and agent factor 3.
        // [WHEN] The entry is calculated on 2026-01-15 with precision 0.01.
        CalculateFxEntry(CalculationLine, 20260115D, 100, 0.01, 0.01);

        // [THEN] Bases are LCY 100/document 200; commissions are 5/10/15.
        VerifyFxEntryAmounts(CalculationLine, 100, 200, 5, 10, 15);
    end;

    [Test]
    procedure FxEntrySecondDateHasExactThreeCurrencyAmounts()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-03 / Three-currency amounts
        // [SCENARIO] LCY 100 produces document 400 and agent commission 30.
        // [GIVEN] Fixed rate 5, document factor 4 and agent factor 6.
        // [WHEN] The entry is calculated on 2026-01-16 with precision 0.01.
        CalculateFxEntry(CalculationLine, 20260116D, 100, 0.01, 0.01);

        // [THEN] Bases are LCY 100/document 400; commissions are 5/20/30.
        VerifyFxEntryAmounts(CalculationLine, 100, 400, 5, 20, 30);
    end;

    [Test]
    procedure FxEntryCentPrecisionRoundsEachCurrency()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-04 / Currency rounding
        // [SCENARIO] LCY half-cent rounding precedes conversion to agent currency.
        // [GIVEN] LCY 100.10, rate 5, factors 2/3 and precision 0.01.
        // [WHEN] The entry is calculated on the first fixed date.
        CalculateFxEntry(CalculationLine, 20260115D, 100.10, 0.01, 0.01);

        // [THEN] Independent exact commissions are LCY 5.01/document 10.01/agent 15.03.
        VerifyFxEntryAmounts(CalculationLine, 100.10, 200.20, 5.01, 10.01, 15.03);
    end;

    [Test]
    procedure FxEntryDocumentNickelPrecisionKeepsAgentCents()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-04 / Currency rounding
        // [SCENARIO] Document precision 0.05 does not alter agent precision 0.01.
        // [GIVEN] LCY 100.10, rate 5, factors 2/3 and precisions 0.05/0.01.
        // [WHEN] The entry is calculated on the first fixed date.
        CalculateFxEntry(CalculationLine, 20260115D, 100.10, 0.05, 0.01);

        // [THEN] Exact commissions are LCY 5.01/document 10.00/agent 15.03.
        VerifyFxEntryAmounts(CalculationLine, 100.10, 200.20, 5.01, 10.00, 15.03);
    end;

    [Test]
    procedure FxEntryAgentNickelPrecisionKeepsDocumentCents()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-04 / Currency rounding
        // [SCENARIO] Agent precision 0.05 does not alter document precision 0.01.
        // [GIVEN] LCY 100.10, rate 5, factors 2/3 and precisions 0.01/0.05.
        // [WHEN] The entry is calculated on the first fixed date.
        CalculateFxEntry(CalculationLine, 20260115D, 100.10, 0.01, 0.05);

        // [THEN] Exact commissions are LCY 5.01/document 10.01/agent 15.05.
        VerifyFxEntryAmounts(CalculationLine, 100.10, 200.20, 5.01, 10.01, 15.05);
    end;

    [Test]
    procedure FxEntryBothNickelPrecisionsAreIndependent()
    var
        CalculationLine: Record CommissionCalculationLine;
    begin
        // [FEATURE] Commission / CALC-04 / Currency rounding
        // [SCENARIO] Both foreign currencies round independently to 0.05.
        // [GIVEN] LCY 100.10, rate 5, factors 2/3 and precisions 0.05/0.05.
        // [WHEN] The entry is calculated on the first fixed date.
        CalculateFxEntry(CalculationLine, 20260115D, 100.10, 0.05, 0.05);

        // [THEN] Exact commissions are LCY 5.01/document 10.00/agent 15.05.
        VerifyFxEntryAmounts(CalculationLine, 100.10, 200.20, 5.01, 10.00, 15.05);
    end;

    [Test]
    procedure FxDocumentBeforeFirstRateFailsWithoutEntry()
    begin
        // [FEATURE] Commission / CALC-03 / Missing exchange rate
        // [SCENARIO] A valid currency without an effective rate is rejected.
        // [GIVEN] Currency rates start after the fixed document posting date.
        // [WHEN] A nonzero document amount is calculated.
        // [THEN] The specific rate lookup fails without creating an entry or base.
        VerifyMissingFxRateRejected(false);
    end;

    [Test]
    procedure FxZeroAmountStillRequiresEffectiveRate()
    begin
        // [FEATURE] Commission / CALC-03 / CALC-05 / Missing exchange rate
        // [SCENARIO] Rate resolution precedes the existing zero-amount shortcut.
        // [GIVEN] A zero line whose currency has no rate at the posting date.
        // [WHEN] The standard calculator processes that line.
        // [THEN] The rate lookup fails, not a silently successful zero result.
        VerifyMissingFxRateRejected(true);
    end;

    [Test]
    procedure NetTierAtMinimumSelectsUpperRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Net turnover exactly at minimum 100 selects rate 7.
        // [GIVEN] LCY tiers starting at 0 with rate 5 and at 100 with rate 7.
        // [WHEN] A net amount of 100 and gross amount of 119 are calculated.
        // [THEN] The selected rate is exactly 7 and the net base is 100.
        VerifyDocumentTierSelection(false, 100, 119, 0, 7);
    end;

    [Test]
    procedure GrossTierAtMinimumSelectsUpperRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Gross turnover exactly at minimum 100 selects rate 7.
        // [GIVEN] LCY tiers starting at 0 with rate 5 and at 100 with rate 7.
        // [WHEN] A net amount of 84.03 and gross amount of 100 are calculated.
        // [THEN] The selected rate is exactly 7 and the gross base is 100.
        VerifyDocumentTierSelection(true, 84.03, 100, 0, 7);
    end;

    [Test]
    procedure NetTierBelowMinimumSelectsLowerRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Net turnover below 100 stays in the lower tier.
        // [GIVEN] Rates 5 and 7 with the upper tier starting at 100.
        // [WHEN] Net 99.99 and gross 118.99 are calculated.
        // [THEN] The rate is exactly 5 and the net base is 99.99.
        VerifyDocumentTierSelection(false, 99.99, 118.99, 0, 5);
    end;

    [Test]
    procedure NetTierAboveMinimumSelectsUpperRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Net turnover above 100 uses the upper tier.
        // [GIVEN] Rates 5 and 7 with the upper tier starting at 100.
        // [WHEN] Net 100.01 and gross 119.01 are calculated.
        // [THEN] The rate is exactly 7 and the net base is 100.01.
        VerifyDocumentTierSelection(false, 100.01, 119.01, 0, 7);
    end;

    [Test]
    procedure GrossTierBelowMinimumSelectsLowerRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Gross turnover below 100 stays in the lower tier.
        // [GIVEN] Rates 5 and 7 with the upper tier starting at 100.
        // [WHEN] Net 84.03 and gross 99.99 are calculated.
        // [THEN] The rate is exactly 5 and the gross base is 99.99.
        VerifyDocumentTierSelection(true, 84.03, 99.99, 0, 5);
    end;

    [Test]
    procedure GrossTierAboveMinimumSelectsUpperRate()
    begin
        // [FEATURE] Commission / CALC-01 / Inclusive tier boundary
        // [SCENARIO] Gross turnover above 100 uses the upper tier.
        // [GIVEN] Rates 5 and 7 with the upper tier starting at 100.
        // [WHEN] Net 84.04 and gross 100.01 are calculated.
        // [THEN] The rate is exactly 7 and the gross base is 100.01.
        VerifyDocumentTierSelection(true, 84.04, 100.01, 0, 7);
    end;

    [Test]
    procedure NetDiscountBelowMaximumKeepsRate()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] A net discount below maximum 10 permits the upper tier.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Net 100 is calculated with discount 9.99.
        // [THEN] The rate remains exactly 7 and the net base remains 100.
        VerifyDocumentTierSelection(false, 100, 119, 9.99, 7);
    end;

    [Test]
    procedure NetDiscountAtMaximumKeepsRate()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] The maximum net discount is inclusive.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Net 100 is calculated with discount exactly 10.
        // [THEN] The rate remains exactly 7 and the net base remains 100.
        VerifyDocumentTierSelection(false, 100, 119, 10, 7);
    end;

    [Test]
    procedure NetDiscountAboveMaximumReturnsZero()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] An excessive net discount cannot fall back to another tier.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Net 100 is calculated with discount 10.01.
        // [THEN] No eligible tier remains, so the exact returned rate is zero.
        VerifyDocumentTierSelection(false, 100, 119, 10.01, 0);
    end;

    [Test]
    procedure GrossDiscountBelowMaximumKeepsRate()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] A gross discount below maximum 10 permits the upper tier.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Gross 100 is calculated with discount 9.99.
        // [THEN] The rate remains exactly 7 and the gross base remains 100.
        VerifyDocumentTierSelection(true, 84.03, 100, 9.99, 7);
    end;

    [Test]
    procedure GrossDiscountAtMaximumKeepsRate()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] The maximum gross discount is inclusive.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Gross 100 is calculated with discount exactly 10.
        // [THEN] The rate remains exactly 7 and the gross base remains 100.
        VerifyDocumentTierSelection(true, 84.03, 100, 10, 7);
    end;

    [Test]
    procedure GrossDiscountAboveMaximumReturnsZero()
    begin
        // [FEATURE] Commission / CALC-01 / Discount boundary
        // [SCENARIO] An excessive gross discount cannot fall back to another tier.
        // [GIVEN] Both tiers permit a maximum discount of 10.
        // [WHEN] Gross 100 is calculated with discount 10.01.
        // [THEN] No eligible tier remains, so the exact returned rate is zero.
        VerifyDocumentTierSelection(true, 84.03, 100, 10.01, 0);
    end;

    [Test]
    procedure NetEntryProducesExactFiveCommission()
    begin
        // [FEATURE] Commission / CALC-02 / Exact LCY amounts
        // [SCENARIO] Net 100 at rate 5 produces commission 5 in all LCY views.
        // [GIVEN] Net 100, gross 119, rate 5 and rounding precision 0.01.
        // [WHEN] The standard calculator processes the commission entry.
        // [THEN] Current/original bases are 100 and all commission amounts are 5.
        VerifyExactEntryCommission(false, 0, 5, 100, 5);
    end;

    [Test]
    procedure GrossEntryProducesExactFiveNinetyFive()
    begin
        // [FEATURE] Commission / CALC-02 / Exact LCY amounts
        // [SCENARIO] Gross 119 at rate 5 produces commission 5.95 in all LCY views.
        // [GIVEN] Net 100, gross 119, rate 5 and rounding precision 0.01.
        // [WHEN] The standard calculator processes the commission entry.
        // [THEN] Current/original bases are 119 and all commissions are 5.95.
        VerifyExactEntryCommission(true, 0, 5, 119, 5.95);
    end;

    [Test]
    procedure NetEntryDiscountBelowMaximumKeepsAmount()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Net entry discount just below maximum preserves commission.
        // [GIVEN] Net 100, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount 9.99.
        // [THEN] All commission amounts are 5 and a rate is found.
        VerifyExactEntryCommission(false, 9.99, 5, 100, 5);
    end;

    [Test]
    procedure NetEntryDiscountAtMaximumKeepsAmount()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Net entry discount exactly at maximum is permitted.
        // [GIVEN] Net 100, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount exactly 10.
        // [THEN] All commission amounts are 5 and a rate is found.
        VerifyExactEntryCommission(false, 10, 5, 100, 5);
    end;

    [Test]
    procedure NetEntryDiscountAboveMaximumReturnsZero()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Excessive net entry discount has no eligible rate.
        // [GIVEN] Net 100, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount 10.01.
        // [THEN] All commissions and the rate are zero; rate-found is false.
        VerifyExactEntryCommission(false, 10.01, 0, 100, 0);
    end;

    [Test]
    procedure GrossEntryDiscountBelowMaximumKeepsAmount()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Gross entry discount below maximum preserves commission.
        // [GIVEN] Gross 119, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount 9.99.
        // [THEN] All commission amounts are 5.95 and a rate is found.
        VerifyExactEntryCommission(true, 9.99, 5, 119, 5.95);
    end;

    [Test]
    procedure GrossEntryDiscountAtMaximumKeepsAmount()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Gross entry discount exactly at maximum is permitted.
        // [GIVEN] Gross 119, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount exactly 10.
        // [THEN] All commission amounts are 5.95 and a rate is found.
        VerifyExactEntryCommission(true, 10, 5, 119, 5.95);
    end;

    [Test]
    procedure GrossEntryDiscountAboveMaximumReturnsZero()
    begin
        // [FEATURE] Commission / CALC-01 / Entry discount boundary
        // [SCENARIO] Excessive gross entry discount has no eligible rate.
        // [GIVEN] Gross 119, rate 5 and maximum discount 10.
        // [WHEN] The entry is calculated with discount 10.01.
        // [THEN] All commissions and the rate are zero; rate-found is false.
        VerifyExactEntryCommission(true, 10.01, 0, 119, 0);
    end;

    /// <summary>
    /// CP-038: The selected calculator returns the prepared fixed agent rate of ten.
    /// </summary>
    [Test]
    procedure CalcRateFromDocLineUsesFixedAgentPercent()
    var
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
        ActualRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C1: CalcRateFromDocLine uses fixed agent percentage

        // [GIVEN] Setup FN demonstration data
        InitializeContract();

        ActualRate := CalculatorTestLib.CalculateDocument(BETFNDocumentCommissionLn, 10, 100, 119);
        CalculatorTestLib.VerifyDocumentRate(ActualRate, 10);
    end;

    [Test]
    procedure CalcRateFromDocLineUsesCommissionCodeWhenSet()
    var
        BETFNAgent: Record "BET FN Agent";
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionCalculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
        ExpectedRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C2: A net amount of 50 uses the lower tier rate 5.

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Rate 5 below minimum 100; rate 7 from minimum 100 inclusive.
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 5, 0);
        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 100, 7, 0);

        // [GIVEN] Agent with commission code
        CommissionScenario.CreateAgent(BETFNAgent);
        BETFNAgent.Validate("BETFN Commission Code", BETFNCommission.Code);
        BETFNAgent.Modify(false);

        // [GIVEN] Document commission line with DocAmt = 50
        BETFNDocumentCommissionLn.Init();
#pragma warning disable PC0037 // OnValidate marks the line as manual commission; the test needs a calculated line.
        BETFNDocumentCommissionLn."Commission Code 20" := BETFNCommission.Code;
#pragma warning restore PC0037
        BETFNDocumentCommissionLn.Validate(Amount, 50);
        BETFNDocumentCommissionLn.Validate("Amount Including VAT", 59.5);
        BETFNDocumentCommissionLn.Validate("Currency Code", '');
        BETFNDocumentCommissionLn.Validate("Posting Date", WorkDate());

        ExpectedRate := 5;

        // [WHEN] CalculateRateFromDocLine is called
        CommissionCalculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := CommissionCalculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 50, 59.5, 0);

        // [THEN] Result = 5
        Assert.AreEqual(ExpectedRate, ActualRate, 'Rate should be 5 for net amount 50 below minimum 100.');
    end;

    [Test]
    procedure CalcRateFromDocLineUsesCommissionCodeAboveBreak()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionCalculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
        ExpectedRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C3: CalcRateFromDocLine uses commission code above break (>100 → 7%)

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Rate 5 below minimum 100; rate 7 from minimum 100 inclusive.
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 5, 0);
        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 100, 7, 0);

        // [GIVEN] Document commission line with DocAmt = 200
        BETFNDocumentCommissionLn.Init();
#pragma warning disable PC0037 // OnValidate marks the line as manual commission; the test needs a calculated line.
        BETFNDocumentCommissionLn."Commission Code 20" := BETFNCommission.Code;
#pragma warning restore PC0037
        BETFNDocumentCommissionLn.Validate(Amount, 200);
        BETFNDocumentCommissionLn.Validate("Amount Including VAT", 238);
        BETFNDocumentCommissionLn.Validate("Currency Code", '');
        BETFNDocumentCommissionLn.Validate("Posting Date", WorkDate());

        ExpectedRate := 7;

        // [WHEN] CalculateRateFromDocLine is called
        CommissionCalculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := CommissionCalculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 200, 238, 0);

        // [THEN] Result = 7
        Assert.AreEqual(ExpectedRate, ActualRate, 'Rate should be 7 for amount >100');
    end;

    [Test]
    procedure CalcRateFromDocLineRespectsDiscountGrossTurnover()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionCalculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
        ExpectedRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C4: CalcRateFromDocLine respects discount (Gross Turnover)

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Commission code with discount filter
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Gross Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 10, 100);

        // [GIVEN] Document commission line
        BETFNDocumentCommissionLn.Init();
#pragma warning disable PC0037 // OnValidate marks the line as manual commission; the test needs a calculated line.
        BETFNDocumentCommissionLn."Commission Code 20" := BETFNCommission.Code;
#pragma warning restore PC0037
        BETFNDocumentCommissionLn.Validate(Amount, 90);
        BETFNDocumentCommissionLn.Validate("Amount Including VAT", 107.1);
        BETFNDocumentCommissionLn.Validate("Currency Code", '');
        BETFNDocumentCommissionLn.Validate("Posting Date", WorkDate());
        BETFNDocumentCommissionLn.Validate("Discount Rate", 10);

        ExpectedRate := 10;

        // [WHEN] CalculateRateFromDocLine is called
        CommissionCalculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := CommissionCalculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 90, 107.1, 10);

        // [THEN] Base Amount is set to Amount Including VAT
        Assert.AreEqual(BETFNDocumentCommissionLn."Amount Including VAT", BETFNDocumentCommissionLn."Base Amount", 'Base Amount should be Amount Including VAT for Gross Turnover');
        Assert.AreEqual(ExpectedRate, ActualRate, 'Rate should be 10');
    end;

    [Test]
    procedure CalcRateFromDocLineRespectsDiscountNetTurnover()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionCalculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
        ExpectedRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C4: CalcRateFromDocLine respects discount (Net Turnover)

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Commission code with discount filter
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 10, 100);

        // [GIVEN] Document commission line
        BETFNDocumentCommissionLn.Init();
#pragma warning disable PC0037 // OnValidate marks the line as manual commission; the test needs a calculated line.
        BETFNDocumentCommissionLn."Commission Code 20" := BETFNCommission.Code;
#pragma warning restore PC0037
        BETFNDocumentCommissionLn.Validate(Amount, 90);
        BETFNDocumentCommissionLn.Validate("Amount Including VAT", 107.1);
        BETFNDocumentCommissionLn.Validate("Currency Code", '');
        BETFNDocumentCommissionLn.Validate("Posting Date", WorkDate());
        BETFNDocumentCommissionLn.Validate("Discount Rate", 10);

        ExpectedRate := 10;

        // [WHEN] CalculateRateFromDocLine is called
        CommissionCalculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := CommissionCalculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 90, 107.1, 10);

        // [THEN] Base Amount is set to Amount (Net)
        Assert.AreEqual(BETFNDocumentCommissionLn.Amount, BETFNDocumentCommissionLn."Base Amount", 'Base Amount should be Amount for Net Turnover');
        Assert.AreEqual(ExpectedRate, ActualRate, 'Rate should be 10');
    end;

    [Test]
    procedure CalcRateFromDocLineZeroAmountReturnsZero()
    var
        BETFNDocumentCommissionLn: Record DocumentCommissionLine;
        Calculator: Codeunit CommissionCalculatorDefault;
        ActualRate: Decimal;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C5: CalcRateFromDocLine returns 0 when Amount is zero

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Document commission line with zero Amount
        BETFNDocumentCommissionLn.Init();
#pragma warning disable PC0037 // OnValidate marks the line as manual commission; the test needs a calculated line.
        BETFNDocumentCommissionLn."Commission Rate" := 10;
#pragma warning restore PC0037
        BETFNDocumentCommissionLn.Validate(Amount, 0);

        // [WHEN] CalculateRateFromDocLine is called
        ActualRate := Calculator.CalculateRateFromDocLine(BETFNDocumentCommissionLn, 0, 0, 0);

        // [THEN] Rate = 0
        Assert.AreEqual(0, ActualRate, 'Rate should be 0 when Amount is 0');
    end;

    /// <summary>
    /// CP-039: The selected calculator preserves the fixed-rate contract and all original bases.
    /// </summary>
    [Test]
    procedure CalcRateFromEntryUsesFixedCommissionPercent()
    var
        BETFNCommissionCalcLn: Record CommissionCalculationLine;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C-E1: CalcRateFromEntry uses fixed Commission % when no commission code is set

        // [GIVEN] Setup FN demonstration data
        InitializeContract();

        CalculatorTestLib.CalculateEntry(BETFNCommissionCalcLn, CreateCalcHeaderForTest(), 5, 100, 119);
        CalculatorTestLib.VerifyEntryAmounts(BETFNCommissionCalcLn, 5, 100, 5, 5, 5);
    end;

    [Test]
    procedure CalcRateFromEntryNetTurnoverSelectsCorrectBracket()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNCommissionEntry: Record CommissionEntry;
        BETFNCommissionCalcLn: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C-E2: CalcRateFromEntry Net Turnover code selects upper tier (>100 → 7%)

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Rate 5 below minimum 100; rate 7 from minimum 100 inclusive.
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 5, 0);
        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 100, 7, 0);

        // [GIVEN] Commission entry with Amount (LCY) = 200
        BETFNCommissionEntry.Init();
        BETFNCommissionEntry.Validate("Commission Code", BETFNCommission.Code);
        BETFNCommissionEntry.Validate("Amount (LCY)", 200);
        BETFNCommissionEntry.Validate("Amount Including VAT (LCY)", 238);

        BETFNCommissionCalcLn.Init();
        BETFNCommissionCalcLn.Validate("Document No.", CreateCalcHeaderForTest());
        BETFNCommissionCalcLn.Validate("Source Document Type", BETFNCommissionCalcLn."Source Document Type"::"Sales Invoice");
        BETFNCommissionCalcLn.Validate("Currency Code (Document)", '');

        // [WHEN] CalculateRateFromEntry is called
        Calculator.CalculateRateFromEntry(BETFNCommissionEntry, BETFNCommissionCalcLn, 238, 200);

        // [THEN] Commission % = 7, Base Amount (LCY) = 200 (net amount)
        Assert.AreEqual(7, BETFNCommissionCalcLn."Commission Rate", 'Rate should be 7 for Amount > 100');
        Assert.AreEqual(200, BETFNCommissionCalcLn."Base Amount (LCY)", 'Base Amount (LCY) should be Amount (LCY) for Net Turnover');
    end;

    [Test]
    procedure CalcRateFromEntryGrossTurnoverUsesAmtInclVATAsBase()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNCommissionEntry: Record CommissionEntry;
        BETFNCommissionCalcLn: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C-E3: CalcRateFromEntry Gross Turnover uses Amount Including VAT (LCY) as base amount

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Commission code Gross Turnover (≥0 → 8%)
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Gross Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 8, 0);

        // [GIVEN] Commission entry
        BETFNCommissionEntry.Init();
        BETFNCommissionEntry.Validate("Commission Code", BETFNCommission.Code);
        BETFNCommissionEntry.Validate("Amount (LCY)", 100);
        BETFNCommissionEntry.Validate("Amount Including VAT (LCY)", 119);

        BETFNCommissionCalcLn.Init();
        BETFNCommissionCalcLn.Validate("Document No.", CreateCalcHeaderForTest());
        BETFNCommissionCalcLn.Validate("Source Document Type", BETFNCommissionCalcLn."Source Document Type"::"Sales Invoice");
        BETFNCommissionCalcLn.Validate("Currency Code (Document)", '');

        // [WHEN] CalculateRateFromEntry is called
        Calculator.CalculateRateFromEntry(BETFNCommissionEntry, BETFNCommissionCalcLn, 119, 100);

        // [THEN] Commission % = 8, Base Amount (LCY) = 119 (Amount Including VAT)
        Assert.AreEqual(8, BETFNCommissionCalcLn."Commission Rate", 'Rate should be 8');
        Assert.AreEqual(119, BETFNCommissionCalcLn."Base Amount (LCY)", 'Base Amount (LCY) should be Amount Including VAT (LCY) for Gross Turnover');
    end;

    [Test]
    procedure CalcRateFromEntryCreditMemoNegatesAmountForTierLookup()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNCommissionEntry: Record CommissionEntry;
        BETFNCommissionCalcLn: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C-E4: CalcRateFromEntry credit memo negates amount for tier bracket lookup

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Commission code Net Turnover (≥0 → 6%)
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 0, 6, 0);

        // [GIVEN] Commission entry with negative amounts (credit memo)
        BETFNCommissionEntry.Init();
        BETFNCommissionEntry.Validate("Commission Code", BETFNCommission.Code);
        BETFNCommissionEntry.Validate("Amount (LCY)", -150);
        BETFNCommissionEntry.Validate("Amount Including VAT (LCY)", -178.5);

        // [GIVEN] Commission calc line for a sales credit memo
        BETFNCommissionCalcLn.Init();
        BETFNCommissionCalcLn.Validate("Document No.", CreateCalcHeaderForTest());
        BETFNCommissionCalcLn.Validate("Source Document Type", BETFNCommissionCalcLn."Source Document Type"::"Sales Credit Memo");
        BETFNCommissionCalcLn.Validate("Currency Code (Document)", '');

        // [WHEN] CalculateRateFromEntry is called with negated amounts
        Calculator.CalculateRateFromEntry(BETFNCommissionEntry, BETFNCommissionCalcLn, -178.5, -150);

        // [THEN] Commission % = 6 (bracket found after negation to positive 150)
        Assert.AreEqual(6, BETFNCommissionCalcLn."Commission Rate", 'Rate should be 6 for credit memo');
        Assert.IsFalse(BETFNCommissionCalcLn."No Commission Rate found", 'Commission % should be found');
        BETFNCommissionCalcLn.TestField("Base Amount", -150);
        BETFNCommissionCalcLn.TestField("Base Amount (LCY)", -150);
        BETFNCommissionCalcLn.TestField("Original Base Amount", -150);
        BETFNCommissionCalcLn.TestField("Original Base Amount (LCY)", -150);
        BETFNCommissionCalcLn.TestField("Commission (Document)", -9);
        BETFNCommissionCalcLn.TestField("Commission (LCY)", -9);
        BETFNCommissionCalcLn.TestField("Commission (Agent)", -9);
    end;

    [Test]
    procedure CalcRateFromEntryNoMatchingBracketSetsNoCommissionFound()
    var
        BETFNCommission: Record "Commission";
        BETFNCommissionLine2: Record CommissionLine;
        BETFNCommissionEntry: Record CommissionEntry;
        BETFNCommissionCalcLn: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        // [FEATURE] [Commission] [Calculator]
        // [SCENARIO] C-E5: CalcRateFromEntry sets No Commission % found when no bracket matches

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Commission code with minimum amount = 10000 (bracket starts very high)
        CommissionScenario.CreateCommission(BETFNCommission);
        BETFNCommission.Validate(Type, BETFNCommission.Type::"Net Turnover");
        BETFNCommission.Modify(false);

        CreateCommissionLine(BETFNCommissionLine2, BETFNCommission.Code, 10000, 5, 0);

        // [GIVEN] Commission entry with Amount (LCY) = 50 (below minimum bracket)
        BETFNCommissionEntry.Init();
        BETFNCommissionEntry.Validate("Commission Code", BETFNCommission.Code);
        BETFNCommissionEntry.Validate("Amount (LCY)", 50);
        BETFNCommissionEntry.Validate("Amount Including VAT (LCY)", 59.5);

        BETFNCommissionCalcLn.Init();
        BETFNCommissionCalcLn.Validate("Document No.", CreateCalcHeaderForTest());
        BETFNCommissionCalcLn.Validate("Source Document Type", BETFNCommissionCalcLn."Source Document Type"::"Sales Invoice");
        BETFNCommissionCalcLn.Validate("Currency Code (Document)", '');

        // [WHEN] CalculateRateFromEntry is called
        Calculator.CalculateRateFromEntry(BETFNCommissionEntry, BETFNCommissionCalcLn, 59.5, 50);

        // [THEN] Commission % = 0 and No Commission % found = true
        Assert.AreEqual(0, BETFNCommissionCalcLn."Commission Rate", 'Commission % should be 0 when no bracket matches');
        Assert.IsTrue(BETFNCommissionCalcLn."No Commission Rate found", 'No Commission % found should be true');
    end;

    [Test]
    procedure CustomerRateIncludesStartDate()
    begin
        VerifyCustomerValidityDate(20260101D, 7);
    end;

    [Test]
    procedure CustomerRateIncludesEndDate()
    begin
        VerifyCustomerValidityDate(20260131D, 7);
    end;

    [Test]
    procedure ExpiredCustomerRateFallsBackToGeneral()
    begin
        VerifyCustomerValidityDate(20260201D, 5);
    end;

    [Test]
    procedure ZeroCustomerRateDoesNotFallBack()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 0, 100, 'SELL-TO', 0D, 0D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 0);
        CalculationLine.TestField("Base Amount (LCY)", 100);
        CalculationLine.TestField("Commission (LCY)", 0);
    end;

    [Test]
    procedure EntryValidityUsesStoredOrderDate()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        Commission.Validate("Validity Date Type", Commission."Validity Date Type"::"Order Date");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 4, 100, '', 20260101D, 20260131D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 8, 100, '', 20260201D, 20260228D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 8);
    end;

    [Test]
    procedure EntryValidityUsesStoredShipmentDate()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        Commission.Validate("Validity Date Type", Commission."Validity Date Type"::"Shipment Date");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 4, 100, '', 20260101D, 20260131D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100, '', 20260301D, 20260331D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 9);
    end;

    [Test]
    procedure PurchaseUsesOnlyUndatedGeneralRates()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        Commission.Validate("Validity Date Type", Commission."Validity Date Type"::"Shipment Date");
        Commission.Modify(true);
        CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Purchase Invoice");
        CalculationLine.Validate("Source Document Type", CalculationLine."Source Document Type"::"Purchase Invoice");
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 50, 9, 100, '', 20260101D, 20261231D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 12, 100, 'SELL-TO', 0D, 0D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 5);
    end;

    [Test]
    procedure TierSelectionDoesNotFollowLineNumbers()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CreateCommissionLine(CommissionLine, Commission.Code, 100, 7, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 7);
    end;

    [Test]
    procedure MissingDateRejectsBoundedRates()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
        TranslationHelper: Codeunit "Translation Helper";
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CommissionEntry.Validate("Document Date", 0D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, '', 20260101D, 20260131D);

        TranslationHelper.SetGlobalLanguageById(1033);
        asserterror Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);
        TranslationHelper.RestoreGlobalLanguage();

        Assert.ExpectedError('required by commission code');
    end;

    [Test]
    procedure ZeroCreditEntryRejectsShipmentDate()
    var
        Commission: Record Commission;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
        TranslationHelper: Codeunit "Translation Helper";
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        Commission.Validate("Validity Date Type", Commission."Validity Date Type"::"Shipment Date");
        Commission.Modify(true);
        CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Sales Credit Memo");
        CommissionEntry.Validate("Amount (LCY)", 0);
        CommissionEntry.Validate("Amount Including VAT (LCY)", 0);
        CalculationLine.Validate("Source Document Type", CalculationLine."Source Document Type"::"Sales Credit Memo");

        TranslationHelper.SetGlobalLanguageById(1033);
        asserterror Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 0, 0);
        TranslationHelper.RestoreGlobalLanguage();

        Assert.ExpectedError('Shipment date cannot be used');
    end;

    [Test]
    procedure ZeroCreditDocumentRejectsShipmentDate()
    var
        Commission: Record Commission;
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        Calculator: Codeunit CommissionCalculatorDefault;
        TranslationHelper: Codeunit "Translation Helper";
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        Commission.Validate("Validity Date Type", Commission."Validity Date Type"::"Shipment Date");
        Commission.Modify(true);
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine."Source Document Type" := TempDocumentCommissionLine."Source Document Type"::"Credit Memo";
#pragma warning disable PC0037
        TempDocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037

        TranslationHelper.SetGlobalLanguageById(1033);
        asserterror Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 0, 0, 0);
        TranslationHelper.RestoreGlobalLanguage();

        Assert.ExpectedError('Shipment date cannot be used');
    end;

    [Test]
    procedure SalesDocumentUsesHeaderDocumentDate()
    begin
        VerifySalesDocumentValidityDate(CommissionDateType::"Document Date", 5);
    end;

    [Test]
    procedure SalesDocumentUsesHeaderOrderDate()
    begin
        VerifySalesDocumentValidityDate(CommissionDateType::"Order Date", 7);
    end;

    [Test]
    procedure SalesDocumentUsesLineShipmentDate()
    begin
        VerifySalesDocumentValidityDate(CommissionDateType::"Shipment Date", 9);
    end;

    [Test]
    procedure TemporarySalesCallKeepsUnrestrictedRates()
    var
        Commission: Record Commission;
        UnrelatedCommission: Record Commission;
        CommissionLine: Record CommissionLine;
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        Calculator: Codeunit CommissionCalculatorDefault;
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(UnrelatedCommission);
        CreateCommissionLine(CommissionLine, UnrelatedCommission.Code, 0, 7, 100, '', 20260101D, 20260131D);
        CommissionScenario.CreateCommission(Commission);
        Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);
        CommissionLine.TestField("Commission Code", Commission.Code);
        CommissionLine.TestField("Start Date", 0D);
        CommissionLine.TestField("End Date", 0D);
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine.Amount := 100;
#pragma warning disable PC0037
        TempDocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037

        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);

        Assert.AreEqual(5, ActualRate, 'Unrestricted rates must not require a persisted sales document.');
    end;

    [Test]
    procedure MissingSalesContextRejectsCustomerRates()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        Calculator: Codeunit CommissionCalculatorDefault;
        TranslationHelper: Codeunit "Translation Helper";
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, 'SELL-TO', 0D, 0D);
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine.Amount := 100;
#pragma warning disable PC0037
        TempDocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037

        TranslationHelper.SetGlobalLanguageById(1033);
        asserterror Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);
        TranslationHelper.RestoreGlobalLanguage();

        Assert.ExpectedError('sales-document context');
    end;

    [Test]
    procedure ExpiredRatesDoNotRequireCustomerContext()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
#pragma warning disable PC0037
        CommissionEntry."Sell-To Customer No." := '';
#pragma warning restore PC0037
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, 'SELL-TO', 20250101D, 20250131D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 5);
    end;

    [Test]
    procedure ZeroCreditDocumentKeepsMissingCodeShortcut()
    var
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        Calculator: Codeunit CommissionCalculatorDefault;
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine."Source Document Type" := TempDocumentCommissionLine."Source Document Type"::"Credit Memo";
#pragma warning disable PC0037
        TempDocumentCommissionLine."Commission Code 20" := CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(TempDocumentCommissionLine."Commission Code 20"));
#pragma warning restore PC0037

        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 0, 0, 0);

        Assert.AreEqual(0, ActualRate, 'A zero amount must retain its shortcut when no date strategy can be resolved.');
    end;

    /// <summary>Prefers a matching dated customer rate over all three fallback groups.</summary>
    [Test]
    procedure EntryDatedCustomerRateHasFirstPriority()
    begin
        VerifyEntryRatePriority(20260115D, 'SELL-TO', 7);
    end;

    /// <summary>Prefers an undated customer rate over a matching dated general rate.</summary>
    [Test]
    procedure EntryUndatedCustomerRatePrecedesDatedGeneral()
    begin
        VerifyEntryRatePriority(20260215D, 'SELL-TO', 6);
    end;

    /// <summary>Uses the dated general rate when no rate matches the sell-to customer.</summary>
    [Test]
    procedure EntryDatedGeneralRatePrecedesUndatedGeneral()
    begin
        VerifyEntryRatePriority(20260215D, 'OTHER', 9);
    end;

    /// <summary>Uses the unrestricted general rate outside the dated periods.</summary>
    [Test]
    procedure EntryUndatedGeneralRateIsLastFallback()
    begin
        VerifyEntryRatePriority(20260315D, 'OTHER', 5);
    end;

    /// <summary>Prefers the December rate despite the undated rate's closer discount threshold.</summary>
    [Test]
    procedure EntryDatedGeneralOverridesCloserDiscountTier()
    begin
        VerifyGeneralDatePriority(20261201D, 20261231D, 20261215D, 99);
    end;

    /// <summary>Recognizes a starting-date-only rate as dated rather than unrestricted.</summary>
    [Test]
    procedure EntryStartOnlyRatePrecedesUndatedGeneral()
    begin
        VerifyGeneralDatePriority(20260101D, 0D, 20260115D, 100);
    end;

    /// <summary>Recognizes an ending-date-only rate as dated rather than unrestricted.</summary>
    [Test]
    procedure EntryEndOnlyRatePrecedesUndatedGeneral()
    begin
        VerifyGeneralDatePriority(0D, 20260131D, 20260115D, 100);
    end;

    /// <summary>A matching zero-percent dated customer rate prevents every fallback.</summary>
    [Test]
    procedure DatedCustomerZeroRateStopsFallback()
    var
        Commission: Record Commission;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CreatePriorityRates(Commission.Code, 'SELL-TO', 0, 9);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 0);
        CalculationLine.TestField("Base Amount (LCY)", 100);
        CalculationLine.TestField("Commission (LCY)", 0);
    end;

    /// <summary>A matching zero-percent dated general rate prevents the unrestricted fallback.</summary>
    [Test]
    procedure DatedGeneralZeroRateStopsFallback()
    var
        Commission: Record Commission;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CreatePriorityRates(Commission.Code, 'OTHER', 7, 0);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", 0);
        CalculationLine.TestField("Base Amount (LCY)", 100);
        CalculationLine.TestField("Commission (LCY)", 0);
    end;

    /// <summary>The open-document entry point follows the same four priorities as entry calculation.</summary>
    [Test]
    procedure DocumentRateHonorsAllFourPriorities()
    var
        Commission: Record Commission;
        SellToCustomer: Record Customer;
        OtherCustomer: Record Customer;
        SalesHeader: Record "Sales Header";
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        Calculator: Codeunit CommissionCalculatorDefault;
        LibrarySales: Codeunit "Library - Sales";
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        LibrarySales.CreateCustomer(SellToCustomer);
        LibrarySales.CreateCustomer(OtherCustomer);
        CreatePriorityRates(Commission.Code, SellToCustomer."No.", 7, 9);
        CreatePrioritySalesContext(SalesHeader, TempDocumentCommissionLine, Commission.Code, SellToCustomer."No.");

        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);
        Assert.AreEqual(7, ActualRate, 'A dated customer rate must have first priority.');

#pragma warning disable PC0037
        SalesHeader."Document Date" := 20260215D;
#pragma warning restore PC0037
        SalesHeader.Modify(false);
        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);
        Assert.AreEqual(6, ActualRate, 'An undated customer rate must precede dated general rates.');

#pragma warning disable PC0037
        SalesHeader."Sell-to Customer No." := OtherCustomer."No.";
#pragma warning restore PC0037
        SalesHeader.Modify(false);
        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);
        Assert.AreEqual(9, ActualRate, 'A dated general rate must precede the unrestricted fallback.');

#pragma warning disable PC0037
        SalesHeader."Document Date" := 20260315D;
#pragma warning restore PC0037
        SalesHeader.Modify(false);
        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);
        Assert.AreEqual(5, ActualRate, 'The unrestricted general rate must remain the last fallback.');
    end;

    /// <summary>Overlapping dated rates with identical customer and tier criteria remain invalid.</summary>
    [Test]
    procedure OverlappingDatedRatesStillRejected()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100, '', 20260101D, 20260131D);

        asserterror CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, '', 20260131D, 20260228D);

        Assert.ExpectedError('overlaps another rate');
    end;

    /// <summary>Two unrestricted fallback rates with identical customer and tier criteria remain invalid.</summary>
    [Test]
    procedure DuplicateUndatedRatesStillRejected()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);

        asserterror CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100);

        Assert.ExpectedError('overlaps another rate');
    end;

    /// <summary>Dated and unrestricted rates may coexist regardless of insertion order.</summary>
    [Test]
    procedure UndatedFallbacksCanFollowDatedRates()
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100, '', 20260101D, 20260228D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, 'SELL-TO', 20260101D, 20260131D);

        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 6, 100, 'SELL-TO', 0D, 0D);

        CommissionLine.SetRange("Commission Code", Commission.Code);
        Assert.AreEqual(4, CommissionLine.Count(), 'Both dated and unrestricted rates must be retained for each customer group.');
    end;

    #region Helpers
    local procedure VerifyEntryRatePriority(ValidityDate: Date; CustomerNo: Code[20]; ExpectedRate: Decimal)
    var
        Commission: Record Commission;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CommissionEntry.Validate("Document Date", ValidityDate);
#pragma warning disable PC0037
        CommissionEntry."Sell-To Customer No." := CustomerNo;
#pragma warning restore PC0037
        CreatePriorityRates(Commission.Code, 'SELL-TO', 7, 9);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", ExpectedRate);
        CalculationLine.TestField("Base Amount (LCY)", 100);
        CalculationLine.TestField("Commission (Document)", ExpectedRate);
        CalculationLine.TestField("Commission (LCY)", ExpectedRate);
        CalculationLine.TestField("Commission (Agent)", ExpectedRate);
    end;

    local procedure VerifyGeneralDatePriority(StartDate: Date; EndDate: Date; ValidityDate: Date; FallbackMaximumDiscount: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CommissionEntry.Validate("Document Date", ValidityDate);
        CommissionEntry.Validate("Amount (LCY)", 8.40);
        CommissionEntry.Validate("Amount Including VAT (LCY)", 10);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, FallbackMaximumDiscount);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100, '', StartDate, EndDate);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 10, 8.40);

        CalculationLine.TestField("Commission Rate", 9);
        CalculationLine.TestField("Base Amount (LCY)", 8.40);
        CalculationLine.TestField("Commission (Document)", 0.76);
        CalculationLine.TestField("Commission (LCY)", 0.76);
        CalculationLine.TestField("Commission (Agent)", 0.76);
    end;

    local procedure CreatePriorityRates(CommissionCode: Code[20]; CustomerNo: Code[20]; DatedCustomerRate: Decimal; DatedGeneralRate: Decimal)
    var
        CommissionLine: Record CommissionLine;
    begin
        CreateCommissionLine(CommissionLine, CommissionCode, 0, 5, 100);
        CreateCommissionLine(CommissionLine, CommissionCode, 0, DatedGeneralRate, 100, '', 20260101D, 20260228D);
        CreateCommissionLine(CommissionLine, CommissionCode, 0, 6, 100, CustomerNo, 0D, 0D);
        CreateCommissionLine(CommissionLine, CommissionCode, 0, DatedCustomerRate, 100, CustomerNo, 20260101D, 20260131D);
    end;

    local procedure CreatePrioritySalesContext(var SalesHeader: Record "Sales Header"; var TempDocumentCommissionLine: Record DocumentCommissionLine temporary; CommissionCode: Code[20]; CustomerNo: Code[20])
    begin
        SalesHeader.Init();
#pragma warning disable PC0037
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SalesHeader."No."));
        SalesHeader."Sell-to Customer No." := CustomerNo;
        SalesHeader."Bill-to Customer No." := CustomerNo;
        SalesHeader."Document Date" := 20260115D;
#pragma warning restore PC0037
        SalesHeader.Insert(false);
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine."Source Document Type" := SalesHeader."Document Type";
#pragma warning disable PC0037
        TempDocumentCommissionLine."Source Document No." := SalesHeader."No.";
        TempDocumentCommissionLine."Commission Code 20" := CommissionCode;
#pragma warning restore PC0037
        TempDocumentCommissionLine."Source Document Line No." := 10000;
        TempDocumentCommissionLine.Amount := 100;
        TempDocumentCommissionLine."Amount Including VAT" := 119;
        TempDocumentCommissionLine."Posting Date" := 20260115D;
    end;

    local procedure CreateValidityEntry(var Commission: Record Commission; var CommissionEntry: Record CommissionEntry; var CalculationLine: Record CommissionCalculationLine)
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        CommissionEntry.Init();
        CommissionEntry.Validate("Document Type", CommissionEntry."Document Type"::"Sales Invoice");
        CommissionEntry.Validate("Commission Code", Commission.Code);
#pragma warning disable PC0037
        CommissionEntry."Sell-To Customer No." := 'SELL-TO';
        CommissionEntry."Bill-to Customer No." := 'BILL-TO';
#pragma warning restore PC0037
        CommissionEntry.Validate("Document Date", 20260115D);
        CommissionEntry.Validate("Source Order Date", 20260215D);
        CommissionEntry.Validate("Shipment Date", 20260315D);
        CommissionEntry.Validate("Amount (LCY)", 100);
        CommissionEntry.Validate("Amount Including VAT (LCY)", 119);
        CalculationLine.Init();
        CalculationLine.Validate("Document No.", CreateCalcHeaderForTest());
        CalculationLine.Validate("Source Document Type", CalculationLine."Source Document Type"::"Sales Invoice");
        CalculationLine.Validate("Source Doc. Posting Date", 20260115D);
        CalculationLine.Validate("Currency Code (Document)", '');
    end;

    local procedure VerifyCustomerValidityDate(ValidityDate: Date; ExpectedRate: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationLine: Record CommissionCalculationLine;
        Calculator: Codeunit CommissionCalculatorDefault;
    begin
        CreateValidityEntry(Commission, CommissionEntry, CalculationLine);
        CommissionEntry.Validate("Document Date", ValidityDate);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, 'SELL-TO', 20260101D, 20260131D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 11, 100, 'BILL-TO', 20260101D, 20260131D);

        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", ExpectedRate);
    end;

    local procedure VerifySalesDocumentValidityDate(ValidityDateType: Enum CommissionDateType; ExpectedRate: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        SellToCustomer: Record Customer;
        BillToCustomer: Record Customer;
        TempDocumentCommissionLine: Record DocumentCommissionLine temporary;
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Calculator: Codeunit CommissionCalculatorDefault;
        LibrarySales: Codeunit "Library - Sales";
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission);
        Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Validate("Validity Date Type", ValidityDateType);
        Commission.Modify(true);
        LibrarySales.CreateCustomer(SellToCustomer);
        LibrarySales.CreateCustomer(BillToCustomer);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 3, 100);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 100, SellToCustomer."No.", 20260101D, 20260131D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 7, 100, SellToCustomer."No.", 20260201D, 20260228D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 9, 100, SellToCustomer."No.", 20260301D, 20260331D);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 15, 100, BillToCustomer."No.", 0D, 0D);
        SalesHeader.Init();
#pragma warning disable PC0037
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader."No." := CopyStr(DelChr(Format(CreateGuid()), '=', '{}-'), 1, MaxStrLen(SalesHeader."No."));
        SalesHeader."Sell-to Customer No." := SellToCustomer."No.";
        SalesHeader."Bill-to Customer No." := BillToCustomer."No.";
        SalesHeader."Document Date" := 20260115D;
        SalesHeader."Order Date" := 20260215D;
#pragma warning restore PC0037
        SalesHeader.Insert(false);
        SalesLine.Init();
#pragma warning disable PC0037
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := 10000;
        SalesLine."Shipment Date" := 20260315D;
#pragma warning restore PC0037
        SalesLine.Insert(false);
        TempDocumentCommissionLine.Type := TempDocumentCommissionLine.Type::Sale;
        TempDocumentCommissionLine."Source Document Type" := SalesHeader."Document Type";
#pragma warning disable PC0037
        TempDocumentCommissionLine."Source Document No." := SalesHeader."No.";
        TempDocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037
        TempDocumentCommissionLine."Source Document Line No." := SalesLine."Line No.";
        TempDocumentCommissionLine.Amount := 100;
        TempDocumentCommissionLine."Amount Including VAT" := 119;
        TempDocumentCommissionLine."Posting Date" := 20260115D;

        ActualRate := Calculator.CalculateRateFromDocLine(TempDocumentCommissionLine, 100, 119, 0);

        Assert.AreEqual(ExpectedRate, ActualRate, 'The rate must use the selected source date and sell-to customer.');
    end;

    local procedure VerifyMissingFxRateRejected(UseZeroAmount: Boolean)
    var
        Currency: Record Currency;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        CommissionEntry: Record CommissionEntry;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
        EntryCountBeforeCalculation: Integer;
    begin
        InitializeDefaultCalculator();
        CreateCurrencyWithTwoRates(Currency, 2, 4, 0.01);
        DocumentCommissionLine.Init();
        if not UseZeroAmount then begin
            DocumentCommissionLine.Validate(Amount, 200);
            DocumentCommissionLine.Validate("Amount Including VAT", 238);
        end;
        DocumentCommissionLine.Validate("Currency Code", Currency.Code);
        DocumentCommissionLine.Validate("Posting Date", 20260114D);
        EntryCountBeforeCalculation := CommissionEntry.Count();
        Calculator := CommissionCalculatorResolver.GetCalculator();

        asserterror Calculator.CalculateRateFromDocLine(DocumentCommissionLine, DocumentCommissionLine.Amount, DocumentCommissionLine."Amount Including VAT", 0);

        Assert.ExpectedError(Currency.Code);
        Assert.ExpectedError(CurrencyExchangeRate.TableCaption());
        Assert.AreEqual(EntryCountBeforeCalculation, CommissionEntry.Count(), 'A missing exchange rate must not create commission entries.');
        DocumentCommissionLine.TestField("Base Amount", 0);
        DocumentCommissionLine.TestField("Commission Amount", 0);
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure CalculateFxEntry(var CalculationLine: Record CommissionCalculationLine; PostingDate: Date; BaseAmountLCY: Decimal; DocumentRoundingPrecision: Decimal; AgentRoundingPrecision: Decimal)
    var
        CommissionEntry: Record CommissionEntry;
        OriginalLine: Record CommissionCalculationLine;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
        CommissionSetupCache: Codeunit CommissionSetupCache;
        DocumentFactor: Decimal;
        AgentFactor: Decimal;
    begin
        InitializeContract();
        if PostingDate = 20260115D then begin
            DocumentFactor := 2;
            AgentFactor := 3;
        end else begin
            DocumentFactor := 4;
            AgentFactor := 6;
        end;
        CalculatorTestLib.PrepareFxEntry(CommissionEntry, CalculationLine, PostingDate, 5, BaseAmountLCY, BaseAmountLCY * 1.19, DocumentFactor, AgentFactor, DocumentRoundingPrecision, AgentRoundingPrecision);
        OriginalLine := CalculationLine;
        CalculatorTestLib.CalculatePreparedEntry(CommissionEntry, CalculationLine, BaseAmountLCY, BaseAmountLCY * 1.19);
        CalculatorTestLib.VerifyEntryContext(CalculationLine, OriginalLine);
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure VerifyFxEntryAmounts(CalculationLine: Record CommissionCalculationLine; ExpectedBaseLCY: Decimal; ExpectedDocumentBase: Decimal; ExpectedCommissionLCY: Decimal; ExpectedDocumentCommission: Decimal; ExpectedAgentCommission: Decimal)
    var
        TempExpectedCalculation: Record CommissionCalculationLine temporary;
        CalculatorTestLib: Codeunit "Commission Calculator Test Lib";
    begin
        TempExpectedCalculation := CalculationLine;
#pragma warning disable PC0037
        TempExpectedCalculation."Commission Rate" := 5;
        TempExpectedCalculation."Base Amount" := ExpectedDocumentBase;
        TempExpectedCalculation."Base Amount (LCY)" := ExpectedBaseLCY;
        TempExpectedCalculation."Original Base Amount" := ExpectedDocumentBase;
        TempExpectedCalculation."Original Base Amount (LCY)" := ExpectedBaseLCY;
        TempExpectedCalculation."Commission (LCY)" := ExpectedCommissionLCY;
        TempExpectedCalculation."Commission (Document)" := ExpectedDocumentCommission;
        TempExpectedCalculation."Commission (Agent)" := ExpectedAgentCommission;
        TempExpectedCalculation."No Commission Rate found" := false;
        TempExpectedCalculation."Manual Commission" := false;
#pragma warning restore PC0037
        CalculatorTestLib.VerifyPreparedEntry(CalculationLine, TempExpectedCalculation);
    end;

    local procedure VerifyFxDocumentRate(PostingDate: Date; ExpectedRate: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        Currency: Record Currency;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        CreateCurrencyWithTwoRates(Currency, 2, 4, 0.01);
        CommissionScenario.CreateCommission(Commission, 'CALC-03 posting-date FX tiers');
        Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 10);
        CreateCommissionLine(CommissionLine, Commission.Code, 100, 7, 10);
        DocumentCommissionLine.Init();
#pragma warning disable PC0037
        DocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037
        DocumentCommissionLine.Validate(Amount, 200);
        DocumentCommissionLine.Validate("Amount Including VAT", 238);
        DocumentCommissionLine.Validate("Currency Code", Currency.Code);
        DocumentCommissionLine.Validate("Posting Date", PostingDate);

        Calculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := Calculator.CalculateRateFromDocLine(DocumentCommissionLine, 200, 238, 0);

        Assert.AreEqual(ExpectedRate, ActualRate, 'The tier must use the exchange rate valid on the posting date.');
        DocumentCommissionLine.TestField("Base Amount", 200);
        DocumentCommissionLine.TestField("Currency Code", Currency.Code);
        DocumentCommissionLine.TestField("Posting Date", PostingDate);
        DocumentCommissionLine.TestField("Manual Commission", false);
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure CreateCurrencyWithTwoRates(var Currency: Record Currency; FirstFactor: Decimal; SecondFactor: Decimal; RoundingPrecision: Decimal)
    var
        LibraryERM: Codeunit "Library - ERM";
    begin
        LibraryERM.CreateCurrency(Currency);
        Currency.Validate("Amount Rounding Precision", RoundingPrecision);
        Currency.Modify(true);
        CreateFixedCurrencyRate(Currency.Code, 20260115D, FirstFactor);
        CreateFixedCurrencyRate(Currency.Code, 20260116D, SecondFactor);
    end;

    local procedure CreateFixedCurrencyRate(CurrencyCode: Code[10]; StartingDate: Date; CurrencyFactor: Decimal)
    var
        CurrencyExchangeRate: Record "Currency Exchange Rate";
    begin
        CurrencyExchangeRate.Init();
        CurrencyExchangeRate.Validate("Currency Code", CurrencyCode);
        CurrencyExchangeRate.Validate("Starting Date", StartingDate);
        CurrencyExchangeRate.Validate("Exchange Rate Amount", CurrencyFactor);
        CurrencyExchangeRate.Validate("Adjustment Exch. Rate Amount", CurrencyFactor);
        CurrencyExchangeRate.Validate("Relational Currency Code", '');
        CurrencyExchangeRate.Validate("Relational Exch. Rate Amount", 1);
        CurrencyExchangeRate.Validate("Relational Adjmt Exch Rate Amt", 1);
        CurrencyExchangeRate.Insert(true);
    end;

    local procedure VerifyDocumentTierSelection(UseGrossTurnover: Boolean; NetAmount: Decimal; GrossAmount: Decimal; DiscountRate: Decimal; ExpectedRate: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        DocumentCommissionLine: Record DocumentCommissionLine;
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
        ActualRate: Decimal;
    begin
        InitializeDefaultCalculator();
        CommissionScenario.CreateCommission(Commission, 'CALC-01 tier boundaries');
        if UseGrossTurnover then
            Commission.Validate(Type, Commission.Type::"Gross Turnover")
        else
            Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 10);
        CreateCommissionLine(CommissionLine, Commission.Code, 100, 7, 10);
        DocumentCommissionLine.Init();
#pragma warning disable PC0037
        DocumentCommissionLine."Commission Code 20" := Commission.Code;
#pragma warning restore PC0037
        DocumentCommissionLine.Validate(Amount, NetAmount);
        DocumentCommissionLine.Validate("Amount Including VAT", GrossAmount);
        DocumentCommissionLine.Validate("Discount Rate", DiscountRate);
        DocumentCommissionLine.Validate("Currency Code", '');
        DocumentCommissionLine.Validate("Posting Date", 20260115D);

        Calculator := CommissionCalculatorResolver.GetCalculator();
        ActualRate := Calculator.CalculateRateFromDocLine(DocumentCommissionLine, NetAmount, GrossAmount, DiscountRate);

        Assert.AreEqual(ExpectedRate, ActualRate, 'The selected tier rate must match the independent expected value.');
        if UseGrossTurnover then
            DocumentCommissionLine.TestField("Base Amount", GrossAmount)
        else
            DocumentCommissionLine.TestField("Base Amount", NetAmount);
        DocumentCommissionLine.TestField("Manual Commission", false);
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure VerifyExactEntryCommission(UseGrossTurnover: Boolean; DiscountRate: Decimal; ExpectedRate: Decimal; ExpectedBase: Decimal; ExpectedCommission: Decimal)
    var
        Commission: Record Commission;
        CommissionLine: Record CommissionLine;
        CommissionEntry: Record CommissionEntry;
        CalculationHeader: Record CommissionCalculationHeader;
        CalculationLine: Record CommissionCalculationLine;
        GeneralLedgerSetup: Record "General Ledger Setup";
        CommissionCalculatorResolver: Codeunit CommissionCalculatorResolver;
        CommissionSetupCache: Codeunit CommissionSetupCache;
        Calculator: Interface ICommissionCalculator;
    begin
        InitializeDefaultCalculator();
        Assert.IsTrue(GeneralLedgerSetup.Get(), 'The calculation fixture requires general ledger setup.');
        GeneralLedgerSetup.TestField("Amount Rounding Precision", 0.01);
        CommissionScenario.CreateCommission(Commission, 'CALC-02 exact LCY amounts');
        if UseGrossTurnover then
            Commission.Validate(Type, Commission.Type::"Gross Turnover")
        else
            Commission.Validate(Type, Commission.Type::"Net Turnover");
        Commission.Modify(true);
        CreateCommissionLine(CommissionLine, Commission.Code, 0, 5, 10);
        CalculationHeader.SetLoadFields("Currency Code (Agent)", "No.");
        Assert.IsTrue(CalculationHeader.Get(CreateCalcHeaderForTest()), 'The calculation header must exist.');
        CalculationHeader.TestField("Currency Code (Agent)", '');
        CommissionEntry.Init();
        CommissionEntry.Validate("Commission Code", Commission.Code);
        CommissionEntry.Validate("Amount (LCY)", 100);
        CommissionEntry.Validate("Amount Including VAT (LCY)", 119);
        CalculationLine.Init();
        CalculationLine.Validate("Document No.", CalculationHeader."No.");
        CalculationLine.Validate("Source Document Type", CalculationLine."Source Document Type"::"Sales Invoice");
        CalculationLine.Validate("Source Doc. Posting Date", 20260115D);
        CalculationLine.Validate("Currency Code (Document)", '');
        CalculationLine.Validate("Discount Rate", DiscountRate);

        Calculator := CommissionCalculatorResolver.GetCalculator();
        Calculator.CalculateRateFromEntry(CommissionEntry, CalculationLine, 119, 100);

        CalculationLine.TestField("Commission Rate", ExpectedRate);
        CalculationLine.TestField("Base Amount", ExpectedBase);
        CalculationLine.TestField("Base Amount (LCY)", ExpectedBase);
        CalculationLine.TestField("Original Base Amount", ExpectedBase);
        CalculationLine.TestField("Original Base Amount (LCY)", ExpectedBase);
        CalculationLine.TestField("Commission (Document)", ExpectedCommission);
        CalculationLine.TestField("Commission (LCY)", ExpectedCommission);
        CalculationLine.TestField("Commission (Agent)", ExpectedCommission);
        CalculationLine.TestField("No Commission Rate found", ExpectedRate = 0);
        CalculationLine.TestField("Manual Commission", false);
        CommissionSetupCache.InvalidateCache();
    end;

    local procedure InitializeContract()
    var
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Initialize();
        TestProfile.Apply();
    end;

    local procedure InitializeDefaultCalculator()
    var
        TestProfile: Codeunit "Commission Test Profile";
    begin
        Initialize();
        TestProfile.ApplyStandard();
    end;

    local procedure CreateCalcHeaderForTest(): Code[20]
    var
        BETFNCommissionCalcHdr: Record CommissionCalculationHeader;
    begin
        if not BETFNCommissionCalcHdr.Get('TEST-CALC-H') then begin
            BETFNCommissionCalcHdr.Init();
            BETFNCommissionCalcHdr.Validate("No.", 'TEST-CALC-H');
            BETFNCommissionCalcHdr.Insert(false);
        end;
        exit('TEST-CALC-H');
    end;

    local procedure CreateCommissionLine(var BETFNCommissionLine2: Record CommissionLine; CommissionCode: Code[20]; MinAmount: Decimal; CommissionPercent: Decimal; MaxLineDiscountPercent: Decimal)
    begin
        CreateCommissionLine(BETFNCommissionLine2, CommissionCode, MinAmount, CommissionPercent, MaxLineDiscountPercent, '', 0D, 0D);
    end;

    local procedure CreateCommissionLine(var BETFNCommissionLine2: Record CommissionLine; CommissionCode: Code[20]; MinAmount: Decimal; CommissionPercent: Decimal; MaxLineDiscountPercent: Decimal; CustomerNo: Code[20]; StartDate: Date; EndDate: Date)
    begin
        BETFNCommissionLine2.Init();
        BETFNCommissionLine2.Validate("Commission Code", CommissionCode);
        BETFNCommissionLine2.Validate("Line No.", 0);
#pragma warning disable PC0037
        BETFNCommissionLine2."Customer No." := CustomerNo;
#pragma warning restore PC0037
        BETFNCommissionLine2.Validate("Start Date", StartDate);
        BETFNCommissionLine2.Validate("End Date", EndDate);
        BETFNCommissionLine2.Validate("Minimum Amount (Document)", MinAmount);
        BETFNCommissionLine2.Validate("Commission Rate", CommissionPercent);
        BETFNCommissionLine2.Validate("Maximum Line Discount Rate", MaxLineDiscountPercent);
        BETFNCommissionLine2.Insert(true);
    end;
    #endregion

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
