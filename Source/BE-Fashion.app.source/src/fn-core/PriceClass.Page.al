page 5079240 "Price Class"
{
    Caption = 'Price Class';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Price Classes";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Price Ranges"; "No. of Price Ranges")
                {
                }
                field("No. of Low"; "No. of Low")
                {
                }
                field("No. of Normal"; "No. of Normal")
                {
                }
                field("No. of High"; "No. of High")
                {
                }
                field("No. of Exclusiv"; "No. of Exclusiv")
                {
                }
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
            group("&Price Classes")
            {
                Caption = '&Price Classes';
                action("&Track")
                {
                    Caption = '&Track';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Price Class Ranges";
                    RunPageLink = "Price Class Code" = FIELD(Code);
                }
            }
        }
    }
}

