page 5079265 "Opening Times"
{
    Caption = 'Opening Times';
    DataCaptionFields = "Location Code";
    PageType = List;
    SourceTable = "Opening Times";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                }
                field(Weekday; Weekday)
                {
                }
                field("Start Date"; "Start Date")
                {
                    Visible = false;
                }
                field("Open from"; "Open from")
                {
                }
                field("Open till"; "Open till")
                {
                }
                field("Open from (2)"; "Open from (2)")
                {
                    Visible = false;
                }
                field("Open till (2)"; "Open till (2)")
                {
                    Visible = false;
                }
                field(Hours; Hours)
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

