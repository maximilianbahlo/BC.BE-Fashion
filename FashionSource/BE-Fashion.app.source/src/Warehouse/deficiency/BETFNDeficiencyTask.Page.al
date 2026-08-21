/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594095 "BET FN Deficiency Task"
{
    AccessByPermission = tabledata "BET FN Deficiency Header" = R;
    ApplicationArea = All;
    Caption = 'Deficiency Task';
    PageType = List;
    SourceTable = "BET FN Deficiency Task";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                }
                field("Price (LCY)"; Rec."Price (LCY)")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

