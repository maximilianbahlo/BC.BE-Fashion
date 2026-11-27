namespace BeTerna.Fashion.Commission.RateCalculation;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Shows the RateCalculation implementation selectors on Commission Setup.
/// </summary>
pageextension 5595069 CommSetupRateCalculation extends CommissionSetup
{
    layout
    {
        addlast(Interfaces)
        {
            field("Calculator Type"; Rec."Calculator Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
