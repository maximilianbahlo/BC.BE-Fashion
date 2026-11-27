namespace BeTerna.Fashion.Commission.RateCalculation;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Ledger;

interface ICommissionCalculator
{
    Access = Public;

    /// <summary>
    /// Calculates the commission rate for a document commission line.
    /// </summary>
    /// <param name="DocCommissionLine">The document commission-line context.</param>
    /// <param name="DocAmt">The document amount used for rate calculation.</param>
    /// <param name="DocAmtVAT">The VAT amount used for rate calculation.</param>
    /// <param name="DocDiscPercent">The document discount percentage.</param>
    /// <returns>The calculated commission rate.</returns>
    procedure CalculateRateFromDocLine(var DocCommissionLine: Record DocumentCommissionLine; DocAmt: Decimal; DocAmtVAT: Decimal; DocDiscPercent: Decimal): Decimal;

    /// <summary>
    /// Calculates and finalizes a commission calculation line from a commission entry.
    /// </summary>
    /// <param name="CommissionEntry">The source commission entry.</param>
    /// <param name="CommissionCalcLine">The calculation line to update.</param>
    /// <param name="DocAmtInclVATLCY">The source document amount including VAT in LCY.</param>
    /// <param name="DocAmtLCY">The source document amount excluding VAT in LCY.</param>
    procedure CalculateRateFromEntry(CommissionEntry: Record CommissionEntry; var CommissionCalcLine: Record CommissionCalculationLine; DocAmtInclVATLCY: Decimal; DocAmtLCY: Decimal);
}
