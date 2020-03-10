page 5079389 "Sales Area"
{
    Caption = 'Sales Area';
    PageType = List;
    SourceTable = "Sales Area";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Area Code"; "Area Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field(Type; Type)
                {
                }
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Area"; Area)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

