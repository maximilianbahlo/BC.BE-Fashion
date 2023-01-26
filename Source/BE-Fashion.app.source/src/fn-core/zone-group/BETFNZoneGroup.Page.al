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
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Zones assigned"; Rec."No. of Zones assigned")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No. of Zones assigned.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(AllocatedZones)
            {
                ApplicationArea = All;
                Caption = 'Allocated Zones';
                Image = Line;
                RunObject = Page "BET FN Zone Assigned";
                RunPageLink = "Zone Group" = FIELD(Code);
                RunPageView = SORTING("Zone Group", "Location Code");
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

