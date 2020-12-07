/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5232643 "BET FN Replenishment Locations"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Replenishment Locations';
    PageType = List;
    SourceTable = "BET FN Replenishment Locations";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Starting Date"; "Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; "Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Location Name"; "Location Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Name.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

