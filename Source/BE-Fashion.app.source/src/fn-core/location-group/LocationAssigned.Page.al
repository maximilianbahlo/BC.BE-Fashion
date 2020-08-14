page 5232554 "Location Assigned"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Location Assigned';
    PageType = List;
    SourceTable = "Location assigned";

    layout
    {
        area(content)
        {
            repeater(Control5079202)
            {
                ShowCaption = false;
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                }
                field("Location Name"; "Location Name")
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

