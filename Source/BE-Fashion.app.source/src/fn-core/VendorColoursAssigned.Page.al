page 5407656 "Vendor Colours Assigned"
{
    // BEDAV USC 14.10.15

    Caption = 'Assigned Vendor Colours';
    PageType = List;
    SourceTable = "Vendor Colours Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Colour Code"; "Vendor Colour Code")
                {
                }
                field("Vendor Colour Description"; "Vendor Colour Description")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079209; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

