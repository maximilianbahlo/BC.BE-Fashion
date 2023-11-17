/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
page 5232643 "BET FN Replenishment Locations"
{
    // Fashion NOS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Replenishment Locations';
    PageType = List;
    SourceTable = "BET FN Replenishment Locations";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Location Name"; Rec."Location Name")
                {
                    ToolTip = 'Specifies the Location Name.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079207; Links)
            {
                Visible = false;
            }
            systempart(Control5079206; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

