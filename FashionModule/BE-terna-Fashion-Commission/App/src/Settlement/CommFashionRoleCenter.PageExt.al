namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Posting;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595130 CommFashionRoleCenter extends "BET FN Fashion Role Center"
{
    actions
    {
        addafter("Sales Invoices")
        {
            action(BETFNCommissionCalculation)
            {
                ApplicationArea = All;
                Caption = 'Commission Calculation';
                ToolTip = 'Opens the list of commission calculations.';
                RunObject = page CommissionCalculationList;
            }
        }
        addafter("Salespeople/Purchasers")
        {
            action(BETFNAgents)
            {
                ApplicationArea = All;
                Caption = 'Agents';
                ToolTip = 'Opens the list of agents.';
                RunObject = page "BET FN Agent List";
            }
            action(BETFNCommission)
            {
                ApplicationArea = All;
                Caption = 'Commission';
                ToolTip = 'Opens the list of commission definitions.';
                RunObject = page CommissionList;
            }
        }
        addafter("Issued Reminders")
        {
            action(BETFNCommissionEntries)
            {
                ApplicationArea = All;
                Caption = 'Commission Entries';
                ToolTip = 'Opens the list of posted commission entries.';
                RunObject = page CommissionEntries;
            }
        }
    }
}