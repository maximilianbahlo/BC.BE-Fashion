page 5407601 "HTTP Request Commands"
{
    // BE.Commerce

    Caption = 'HTTP Request Commands';
    PageType = List;
    SourceTable = "HTTP Request Command";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Request; Request)
                {
                }
                field("Request Command"; "Request Command")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}

