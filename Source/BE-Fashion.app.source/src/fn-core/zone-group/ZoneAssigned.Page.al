page 5232657 "Zone Assigned"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field("Zone Code"; "Zone Code")
                {
                    ApplicationArea = All;
                }
                field("Zone Description"; "Zone Description")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

