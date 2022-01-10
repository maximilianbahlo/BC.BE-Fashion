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
        area(content)
        {
            repeater(Group)
            {
                field(Level; Rec.Level)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Level.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field(Depreciation; Rec."Depreciation Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Depreciation %.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

