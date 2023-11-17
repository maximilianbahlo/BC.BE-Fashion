/// <summary>
/// [external-link]
/// Modules: 
/// </summary>
page 5407861 "BET FN External Links"
{
    // beterna GVO 09.11.2018 - Anlage Objekt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'External Links';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN External Link";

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
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the Type.';
                }
                field(Path1; Rec.Path1)
                {
                    ToolTip = 'Specifies the Path1.';
                }
                field(Path2; Rec.Path2)
                {
                    ToolTip = 'Specifies the Path2.';
                }
                field(Path3; Rec.Path3)
                {
                    ToolTip = 'Specifies the Path3.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079208; MyNotes)
            {
            }
            systempart(Control5079209; Links)
            {
            }
        }
    }

    actions
    {
    }
}

