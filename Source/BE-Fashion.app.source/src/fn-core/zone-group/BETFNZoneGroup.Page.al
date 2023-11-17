/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
page 5232656 "BET FN Zone Group"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Zone Group';
    PageType = List;
    SourceTable = "BET FN Zone Group";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Zones assigned"; Rec."No. of Zones assigned")
                {
                    ToolTip = 'Specifies the No. of Zones assigned.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AllocatedZones)
            {
                Caption = 'Allocated Zones';
                Image = Line;
                RunObject = page "BET FN Zone Assigned";
                RunPageLink = "Zone Group" = field(Code);
                RunPageView = sorting("Zone Group", "Location Code");
                ToolTip = 'Allocated Zones';
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(AllocatedZones_Promoted; AllocatedZones)
                {
                }
            }
        }
    }
}

