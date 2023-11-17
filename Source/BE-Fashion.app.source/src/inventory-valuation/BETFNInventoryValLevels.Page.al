/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594084 "BET FN Inventory Val. Levels"
{
    // version FN,LB

    Caption = 'Inventory Valuation Levels';
    PageType = List;
    SourceTable = "BET FN Inventory Val. Level";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(Level; Rec.Level)
                {
                    ToolTip = 'Specifies the Level.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Depreciation; Rec."Depreciation Pctg")
                {
                    ToolTip = 'Specifies the Depreciation %.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079206; Notes)
            {
            }
            systempart(Control5079207; Links)
            {
            }
        }
    }

    actions
    {
    }
}

