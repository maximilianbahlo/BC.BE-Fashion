namespace BeTerna.Fashion.Commission.Settlement;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595131 CommSalesAgentRoleCenter extends "BET FN Sales Agent Role Center"
{
    actions
    {
        addafter("Sales Credit Memos")
        {
            action(BETFNCommissionCalculationList)
            {
                ApplicationArea = All;
                Caption = 'Commission Calculations';
                ToolTip = 'Opens the list of commission calculations.';
                RunObject = page CommissionCalculationList;
            }
        }
        addafter("Salespeople/Purchasers")
        {
            action(BETFNAgent)
            {
                ApplicationArea = All;
                Caption = 'Agent';
                RunObject = page "BET FN Agent List";
                ToolTip = 'Opens the list of agents.';
            }
            action(BETFNCommission)
            {
                ApplicationArea = All;
                Caption = 'Commission';
                ToolTip = 'Opens the list of commission definitions.';
                RunObject = page CommissionList;
            }
        }
    }
}