page 5079227 "Brands Assigned"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                }
                field("Brand Code"; "Brand Code")
                {
                    ApplicationArea = All;
                }
                field("Brand Name"; "Brand Name")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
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

