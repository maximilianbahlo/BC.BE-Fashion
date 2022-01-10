/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594083 "BET FN Inventory Val. Stat."
{
    // version FN,LB

    Caption = 'Statistics';
    Editable = false;
    PageType = CardPart;
    SourceTable = "BET FN Inventory Val. Header";

    layout
    {
        area(content)
        {
            field(Status; Rec.Status)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Status.';
            }
            field(Inventory; Rec.Inventory)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory.';
            }
            field(CostAmountTotActCostAmountTotExp; Rec."Cost Amount Tot. (Act)" + Rec."Cost Amount Tot. (Exp)")
            {
                Caption = 'Inventory Value (calculated)';
                Editable = false;
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Value (calculated).';
            }
            field(TotalDeprAmountExp; Rec."Total Depr. Amount (Exp.)")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Reduction Amount (Exp.).';
            }
            field(TotalRevaluationAmount; Rec."Total Revaluation Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Total Revaluation Amount.';
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        Rec.CalcFields("Cost Amount Tot. (Act)", "Cost Amount Tot. (Exp)");
    end;
}

