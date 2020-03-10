page 5079222 "Vendor Oversizes"
{
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    PageType = List;
    SourceTable = "Vendor Oversizes";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Oversize Charge %"; "Oversize Charge %")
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

