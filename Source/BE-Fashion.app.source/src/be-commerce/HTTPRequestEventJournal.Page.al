page 5407602 "HTTP Request Event Journal"
{
    // BE.Commerce

    PageType = List;
    SourceTable = "HTTP Request Event Journal";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Event No."; "Event No.")
                {
                }
                field("Event Date"; "Event Date")
                {
                }
                field("Event Time"; "Event Time")
                {
                }
                field("HTTP-Request Command"; "HTTP-Request Command")
                {
                }
                field(Parameter; Parameter)
                {
                }
                field("Nos. Sent"; "Nos. Sent")
                {
                }
                field(Request; Request)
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

