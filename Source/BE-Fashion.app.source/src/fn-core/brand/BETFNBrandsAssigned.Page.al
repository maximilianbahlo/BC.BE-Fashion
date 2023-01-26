/// <summary>
/// [brand]
/// Modules: 
/// </summary>
page 5079227 "BET FN Brands Assigned"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Brands Assigned';
    DataCaptionFields = "Vendor No.", "Brand Code";
    PageType = List;
    SourceTable = "BET FN Brands Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Brand Code"; Rec."Brand Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Brand Code.';
                }
                field("Brand Name"; Rec."Brand Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Brand Name.';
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
                    RunObject = Page "BET FN Programs Assigned";
                    RunPageLink = "Vendor No." = FIELD("Vendor No."),
                                  Brand = FIELD("Brand Code");
                    ToolTip = 'Programs';
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Programs_Promoted; Programs)
                {
                }
            }
        }
    }
}

