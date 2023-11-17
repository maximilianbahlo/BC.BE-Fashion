/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232679 "BET FN Quality Check Ratings"
{
    ApplicationArea = All;
    Caption = 'Quality Check Ratings';
    PageType = List;
    SourceTable = "BET FN Quality Check Rating";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079206)
            {
                ShowCaption = false;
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
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

