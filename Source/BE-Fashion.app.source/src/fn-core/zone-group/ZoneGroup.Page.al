page 5232656 "Zone Group"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Zone Group';
    PageType = List;
    SourceTable = "Zone Group";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                }
                field("No. of Zones assigned"; "No. of Zones assigned")
                {
                    ApplicationArea = All;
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
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Zone Assigned";
                RunPageLink = "Zone Group" = FIELD(Code);
                RunPageView = SORTING("Zone Group", "Location Code");
            }
        }
    }
}

