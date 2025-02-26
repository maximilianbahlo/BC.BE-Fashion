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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Zone Group"; Rec."Zone Group")
                {
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Zone Code"; Rec."Zone Code")
                {
                }
                field("Zone Description"; Rec."Zone Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

