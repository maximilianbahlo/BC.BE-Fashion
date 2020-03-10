page 5232643 "Replenishment Locations"
{
    // Fashion NOS

    Caption = 'Replenishment Locations';
    PageType = List;
    SourceTable = "Replenishment Locations";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; "Location Code")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Location Name"; "Location Name")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

