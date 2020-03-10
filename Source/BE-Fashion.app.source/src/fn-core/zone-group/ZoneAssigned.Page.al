page 5232657 "Zone Assigned"
{
    Caption = 'Zone Assigned';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Zone assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Zone Group"; "Zone Group")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Zone Code"; "Zone Code")
                {
                }
                field("Zone Description"; "Zone Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

