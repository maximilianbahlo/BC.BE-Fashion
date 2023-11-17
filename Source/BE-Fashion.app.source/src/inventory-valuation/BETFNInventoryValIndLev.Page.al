/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594086 "BET FN Inventory Val. Ind. Lev"
{
    // version FN,LB

    Caption = 'Inventory Valuation individual Levels';
    PageType = List;
    SourceTable = "BET FN Inventory Val. Ind. Lev";
    UsageCategory = Administration;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ReferenceType; Rec."Reference Type")
                {
                    ToolTip = 'Specifies the Reference Type.';
                }
                field(SourceNo1; Rec."Source No. 1")
                {
                    ToolTip = 'Specifies the Source No. 1.';
                }
                field(SourceNo2; Rec."Source No. 2")
                {
                    ToolTip = 'Specifies the Source No. 2.';
                }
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

