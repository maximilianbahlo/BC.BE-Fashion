namespace BeTerna.Fashion.Commission.Agent;

using BeTerna.Fashion.Commission.Setup;

pageextension 5595067 CommissionAgentList extends "BET FN Agent List"
{
    layout
    {
        addafter("Code")
        {
            field("BETFN Commission %"; Rec."BETFN Commission Rate")
            {
                ApplicationArea = All;
            }
            field("BETFN Commission Code"; Rec."BETFN Commission Code")
            {
                ApplicationArea = All;
            }
        }
    }
}