/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
page 5594084 "BET FN Inventory Val. Levels"
{
    AccessByPermission = tabledata "BET FN Inventory Val. Header" = R;
    Caption = 'Inventory Valuation Levels';
    PageType = List;
    SourceTable = "BET FN Inventory Val. Level";
    UsageCategory = Administration;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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

