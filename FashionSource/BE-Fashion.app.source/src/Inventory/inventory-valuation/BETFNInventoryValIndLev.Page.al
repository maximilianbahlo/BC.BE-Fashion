/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594086 "BET FN Inventory Val. Ind. Lev"
{
    AccessByPermission = tabledata "BET FN Inventory Val. Header" = r;
    Caption = 'Inventory Valuation individual Levels';
    PageType = List;
    SourceTable = "BET FN Inventory Val. Ind. Lev";
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(ReferenceType; Rec."Reference Type")
                {
                }
                field(SourceNo1; Rec."Source No. 1")
                {
                }
                field(SourceNo2; Rec."Source No. 2")
                {
                }
                field(Level; Rec.Level)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(Depreciation; Rec."Depreciation Pctg")
                {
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

