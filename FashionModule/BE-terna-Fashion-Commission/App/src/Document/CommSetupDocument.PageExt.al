namespace BeTerna.Fashion.Commission.Document;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Shows the Document implementation selectors on Commission Setup.
/// </summary>
pageextension 5595070 CommSetupDocument extends CommissionSetup
{
    layout
    {
        addlast(Interfaces)
        {
            field("Sales Line Mgr Type"; Rec."Sales Line Mgr Type")
            {
                ApplicationArea = All;
            }
            field("Purchase Line Mgr Type"; Rec."Purchase Line Mgr Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
