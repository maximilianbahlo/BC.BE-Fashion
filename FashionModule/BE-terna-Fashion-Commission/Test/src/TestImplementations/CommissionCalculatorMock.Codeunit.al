namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Mock implementation of I Commission Calculator for testing.
/// Returns constant, easily identifiable commission rates (99.99).
/// </summary>
codeunit 91035 "Commission Calculator Mock" implements ICommissionCalculator
{
    Access = Internal;

    procedure CalculateRateFromDocLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal): Decimal
    begin
        // Return constant mock value
        exit(99.99);
    end;

    procedure CalculateRateFromEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    begin
        // Set constant mock value
#pragma warning disable PC0037 // OnValidate requires an open calculation header; the mock only returns a sentinel rate.
        CommissionCalcLine."Commission Rate" := 99.99;
#pragma warning restore PC0037
        CommissionCalcLine.Validate("Commission (LCY)", DocAmtLCY * 99.99 / 100);
    end;
}
