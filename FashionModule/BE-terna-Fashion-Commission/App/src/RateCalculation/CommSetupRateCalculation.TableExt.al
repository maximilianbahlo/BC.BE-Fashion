namespace BeTerna.Fashion.Commission.RateCalculation;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Adds the RateCalculation implementation selectors to Commission Setup.
/// </summary>
tableextension 5595065 CommSetupRateCalculation extends CommissionSetup
{
    fields
    {
        field(100; "Calculator Type"; Enum CommissionCalculatorType)
        {
            Caption = 'Commission Calculator Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies which implementation of "I Commission Calculator" is used to determine commission rates.';
        }
    }
}
