page 5079241 "Price Class Ranges"
{
    Caption = 'Price Class Ranges';
    DataCaptionFields = "Price Class Code";
    PageType = List;
    SourceTable = "Price Class Ranges";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price Class Code"; "Price Class Code")
                {
                    Visible = false;
                }
                field("Area"; Area)
                {
                }
                field("From Price"; "From Price")
                {
                }
                field("To Price"; "To Price")
                {
                }
                field("Price Class Sign"; "Price Class Sign")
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

