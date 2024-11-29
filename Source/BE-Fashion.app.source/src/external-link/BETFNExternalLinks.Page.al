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
                }
                field(Type; Rec.Type)
                {
                }
                field(Path1; Rec.Path1)
                {
                }
                field(Path2; Rec.Path2)
                {
                }
                field(Path3; Rec.Path3)
                {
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

