/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
page 5079299 "BET FN Transport Medium"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Transport Medium';
    PageType = List;
    SourceTable = "BET FN Transport Medium";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079205; Links)
            {
            }
            systempart(Control5079206; MyNotes)
            {
            }
        }
    }

    actions
    {
    }
}

