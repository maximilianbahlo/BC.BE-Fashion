page 5079227 "Brands Assigned"
{
    Caption = 'Brands Assigned';
    DataCaptionFields = "Vendor No.", "Brand Code";
    PageType = List;
    SourceTable = "Brands Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Brand Code"; "Brand Code")
                {
                }
                field("Brand Name"; "Brand Name")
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
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Brand")
            {
                Caption = '&Brand';
                action(Programs)
                {
                    Caption = 'Programs';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Programs Assigned";
                    RunPageLink = "Vendor No." = FIELD("Vendor No."),
                                  Brand = FIELD("Brand Code");
                }
            }
        }
    }
}

