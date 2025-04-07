/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
page 5232554 "BET FN Location Assigned"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Location Assigned';
    PageType = List;
    SourceTable = "BET FN Location Assigned";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control5079202)
            {
                ShowCaption = false;
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Location Name"; Rec."Location Name")
                {
                }
            }
        }
    }

    actions
    {
    }
}

