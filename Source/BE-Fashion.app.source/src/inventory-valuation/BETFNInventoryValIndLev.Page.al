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
        area(content)
        {
            repeater(Group)
            {
                field(ReferenceType; Rec."Reference Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Reference Type.';
                }
                field(SourceNo1; Rec."Source No. 1")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source No. 1.';
                }
                field(SourceNo2; Rec."Source No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source No. 2.';
                }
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

