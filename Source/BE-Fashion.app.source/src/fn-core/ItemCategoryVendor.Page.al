page 5079250 "Item Category Vendor"
{
    Caption = 'Item Category Vendor';
    DataCaptionFields = "Item Category Code";
    PageType = List;
    SourceTable = "Item Category Vendor";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Vendor No."; "Vendor No.")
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

