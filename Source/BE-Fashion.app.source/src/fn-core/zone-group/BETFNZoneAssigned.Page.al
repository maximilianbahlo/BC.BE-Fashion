/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
page 5232657 "BET FN Zone Assigned"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Zone Assigned';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Zone Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Zone Group"; Rec."Zone Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Group.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Code.';
                }
                field("Zone Description"; Rec."Zone Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Zone Description.';
                }
            }
        }
    }

    actions
    {
    }
}

