/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
page 5232554 "BET FN Location Assigned"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Location Assigned';
    PageType = List;
    SourceTable = "BET FN Location Assigned";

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
                    ToolTip = 'Specifies the location code.';
                }
                field("Location Name"; "Location Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location name.';
                }
            }
        }
    }

    actions
    {
    }
}

