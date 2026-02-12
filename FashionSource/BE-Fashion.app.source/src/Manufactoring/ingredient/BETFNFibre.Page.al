/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
page 5079400 "BET FN Fibre"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fibre';
    PageType = List;
    SourceTable = "BET FN Fibre";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079378; Links)
            {
            }
            systempart(Control5079379; Notes)
            {
            }
        }
    }

    actions
    {
    }
}