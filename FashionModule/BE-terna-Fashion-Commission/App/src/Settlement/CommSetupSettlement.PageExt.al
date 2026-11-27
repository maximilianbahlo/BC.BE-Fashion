namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission.Setup;

/// <summary>
/// Shows the Settlement implementation selectors on Commission Setup.
/// </summary>
pageextension 5595072 CommSetupSettlement extends CommissionSetup
{
    layout
    {
        addlast(Interfaces)
        {
            field("Sales Document Mgr Type"; Rec."Sales Document Mgr Type")
            {
                ApplicationArea = All;
            }
            field("Purchase Document Mgr Type"; Rec."Purchase Document Mgr Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
