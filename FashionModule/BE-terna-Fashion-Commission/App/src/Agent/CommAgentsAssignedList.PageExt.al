namespace BeTerna.Fashion.Commission.Agent;

using BeTerna.Fashion.Commission.Setup;

pageextension 5595068 CommAgentsAssignedList extends "BET FN Agents Assigned List"
{
    layout
    {
        addafter("Name (Sub Agent)")
        {
            field("BETFN Comm. Code (Sub Agent)"; Rec."BETFN Comm Code (Sub Agent)")
            {
                ApplicationArea = All;
            }
            field("BETFN Commission % (Sub Agent)"; Rec."BETFN Comm Rate (Sub Agent)")
            {
                ApplicationArea = All;
            }
        }
    }
}