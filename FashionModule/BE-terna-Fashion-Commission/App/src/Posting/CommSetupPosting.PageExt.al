namespace BeTerna.Fashion.Commission.Posting;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Shows the Posting implementation selectors on Commission Setup.
/// </summary>
pageextension 5595071 CommSetupPosting extends CommissionSetup
{
    layout
    {
        addlast(Interfaces)
        {
            field("Sales Entry Poster Type"; Rec."Sales Entry Poster Type")
            {
                ApplicationArea = All;
            }
            field("Purchase Entry Poster Type"; Rec."Purchase Entry Poster Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
