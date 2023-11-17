/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232676 "BET FN Quality Check Criterias"
{
    ApplicationArea = All;
    Caption = 'Quality Check Criterias';
    PageType = List;
    SourceTable = "BET FN Quality Check Criteria";
    UsageCategory = Lists;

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

