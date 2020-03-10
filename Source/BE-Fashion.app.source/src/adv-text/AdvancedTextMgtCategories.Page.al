page 5232641 "Advanced Text Mgt. Categories"
{
    Caption = 'Text Management Categories';
    PageType = List;
    SourceTable = "Advanced Text Mgt. Category";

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
            }
        }
        area(factboxes)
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

