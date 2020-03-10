page 5407861 "External Links"
{
    // beterna GVO 09.11.2018 - Anlage Objekt

    Caption = 'External Links';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "External Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Type; Type)
                {
                }
                field(Path1; Path1)
                {
                }
                field(Path2; Path2)
                {
                }
                field(Path3; Path3)
                {
                }
            }
        }
        area(factboxes)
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

