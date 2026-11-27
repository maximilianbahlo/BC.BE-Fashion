namespace BeTerna.Fashion.Commission.Test;

using BeTerna.Fashion.Commission;
using Microsoft.Finance.Currency;
using Microsoft.Finance.GeneralLedger.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.RateCalculation;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

/// <summary>
/// Independent fixed-rate test calculator; code-based cases explicitly delegate to Standard.
/// </summary>
codeunit 91054 "Commission Contract Calculator" implements ICommissionCalculator
{
    Access = Internal;
    Permissions = tabledata CommissionSetup = r,
        tabledata "General Ledger Setup" = r,
        tabledata Currency = r;

    procedure CalculateRateFromDocLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal): Decimal
    var
        DefaultCalculator: Codeunit CommissionCalculatorDefault;
        TestProfile: Codeunit "Commission Test Profile";
    begin
        TestProfile.RecordCall('Calculator', 'CalculateRateFromDocLine');
        if DocCommissionLine."Commission Code 20" <> '' then
            exit(DefaultCalculator.CalculateRateFromDocLine(DocCommissionLine, DocAmt, DocAmtVAT, DocDiscPercent));
        if DocCommissionLine.Amount = 0 then
            exit(0);
        DocCommissionLine.Validate("Base Amount", DocCommissionLine.Amount);
        exit(DocCommissionLine."Commission Rate");
    end;

    procedure CalculateRateFromEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal)
    var
        CommissionSetup: Record CommissionSetup;
        Currency: Record Currency;
        GeneralLedgerSetup: Record "General Ledger Setup";
        CommissionErrorHelper: Codeunit CommissionErrorHelper;
        DefaultCalculator: Codeunit CommissionCalculatorDefault;
        TestProfile: Codeunit "Commission Test Profile";
        Rate: Decimal;
        BaseAmountLCY: Decimal;
        BaseAmount: Decimal;
    begin
        TestProfile.RecordCall('Calculator', 'CalculateRateFromEntry');
        if CommissionEntry."Commission Code" <> '' then begin
            DefaultCalculator.CalculateRateFromEntry(CommissionEntry, CommissionCalcLine, DocAmtInclVATLCY, DocAmtLCY);
            exit;
        end;
        GeneralLedgerSetup.SetLoadFields("Amount Rounding Precision");
        if not GeneralLedgerSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(GeneralLedgerSetup.TableCaption(), '');
        GeneralLedgerSetup.TestField("Amount Rounding Precision");
        Rate := CommissionEntry."Commission Rate";
        CommissionSetup.SetLoadFields("Calculator Type");
        if not CommissionSetup.Get() then
            CommissionErrorHelper.ThrowErrorRecordNotFound(CommissionSetup.TableCaption(), '');
        if CommissionSetup."Calculator Type" = CommissionSetup."Calculator Type"::"Test Fixed Rate Fault" then
            Rate += 1;
        BaseAmountLCY := Round(CommissionEntry."Amount (LCY)", GeneralLedgerSetup."Amount Rounding Precision");
        BaseAmount := BaseAmountLCY;
        if CommissionCalcLine."Currency Code (Document)" <> '' then begin
            Currency.SetLoadFields("Amount Rounding Precision");
            if not Currency.Get(CommissionCalcLine."Currency Code (Document)") then
                CommissionErrorHelper.ThrowErrorRecordNotFound(Currency.TableCaption(), CommissionCalcLine."Currency Code (Document)");
            Currency.TestField("Amount Rounding Precision");
            BaseAmount := Round(BaseAmountLCY * CommissionCalcLine."Currency Factor (Document)", Currency."Amount Rounding Precision");
        end;
#pragma warning disable PC0037
        CommissionCalcLine."Commission Rate" := Rate;
        CommissionCalcLine."Base Amount (LCY)" := BaseAmountLCY;
        CommissionCalcLine."Base Amount" := BaseAmount;
#pragma warning restore PC0037
        CommissionCalcLine.Validate("No Commission Rate found", Rate = 0);
        CommissionCalcLine.Validate("Original Base Amount", BaseAmount);
        CommissionCalcLine.Validate("Original Base Amount (LCY)", BaseAmountLCY);
        CommissionCalcLine.Validate("Commission Rate");
    end;
}