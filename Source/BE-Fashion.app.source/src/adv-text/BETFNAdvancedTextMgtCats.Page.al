/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232641 "BET FN Advanced Text Mgt Cats"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Text Management Categories';
    PageType = List;
    SourceTable = "BET FN Advanced Text Mgt Cat";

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
            systempart(Control5079206; Notes)
            {
            }
        }
    }

    actions
    {
    }
}
