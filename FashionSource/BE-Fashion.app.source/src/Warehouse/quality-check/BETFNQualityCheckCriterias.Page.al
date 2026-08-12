/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232676 "BET FN Quality Check Criterias"
{
    AccessByPermission = tabledata "BET FN Quality Check Setup" = R;
    ApplicationArea = All;
    Caption = 'Quality Check Criterias';
    PageType = List;
    SourceTable = "BET FN Quality Check Criteria";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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

