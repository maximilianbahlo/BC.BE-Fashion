page 5079229 "Programs Assigned"
{
    Caption = 'Programs Assigned';
    DataCaptionFields = "Vendor No.", Brand;
    PageType = List;
    SourceTable = "Programs Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Brand; Brand)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Program"; "Program")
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

