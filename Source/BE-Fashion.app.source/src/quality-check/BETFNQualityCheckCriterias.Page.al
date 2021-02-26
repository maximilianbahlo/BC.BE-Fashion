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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

