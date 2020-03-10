page 5079207 "Size Run Card"
{
    // FN ROP 25.06.18 #1139, Action Ländergrößen

    Caption = 'Size Run Card';
    PageType = ListPlus;
    SourceTable = "Size Runs Total";

    layout
    {
        area(content)
        {
            group(Options)
            {
                Caption = 'Options';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Short Description"; "Short Description")
                {
                }
                field("Size Run Group"; "Size Run Group")
                {
                }
                field("Size Run Group Sequence"; "Size Run Group Sequence")
                {
                }
                field("No. of Sizes"; "No. of Sizes")
                {
                }
            }
            part(Control11; "Sizes Assigned Subform")
            {
                SubPageLink = "Size Run" = FIELD(Code);
                SubPageView = SORTING("Size Run", Sequence, Size);
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Country Size Translation")
            {
                Caption = 'Country Size Translation';
                Image = CountryRegion;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "Country Size Translation";
                RunPageLink = "Size Run" = FIELD(Code);
            }
        }
    }
}

