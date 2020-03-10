page 5232656 "Zone Group"
{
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
                }
                field(Description; Description)
                {
                }
                field("No. of Zones assigned"; "No. of Zones assigned")
                {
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

