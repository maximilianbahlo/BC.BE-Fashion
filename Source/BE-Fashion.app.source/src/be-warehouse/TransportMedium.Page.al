page 5407675 "Transport Medium"
{
    Caption = 'Transport Medium';
    PageType = List;
    SourceTable = "Transport Medium";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("In Use in Whse. Act. Header"; "In Use in Whse. Act. Header")
                {
                }
            }
        }
        area(factboxes)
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

