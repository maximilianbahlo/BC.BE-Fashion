/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
page 5407861 "BET FN External Links"
{
    // beterna GVO 09.11.2018 - Anlage Objekt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'External Links';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN External Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Type; Type)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type.';
                }
                field(Path1; Path1)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Path1.';
                }
                field(Path2; Path2)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Path2.';
                }
                field(Path3; Path3)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Path3.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; MyNotes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079209; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

