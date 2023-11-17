/// <summary>
/// [brand]
/// Modules: 
/// </summary>
page 5079227 "BET FN Brands Assigned"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Brands Assigned';
    DataCaptionFields = "Vendor No.", "Brand Code";
    PageType = List;
    SourceTable = "BET FN Brands Assigned";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Brand Code"; Rec."Brand Code")
                {
                    ToolTip = 'Specifies the Brand Code.';
                }
                field("Brand Name"; Rec."Brand Name")
                {
                    ToolTip = 'Specifies the Brand Name.';
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("&Brand")
            {
                Caption = 'Brand';
                action(Programs)
                {
                    Caption = 'Programs';
                    Image = ViewPage;
                    RunObject = page "BET FN Programs Assigned";
                    RunPageLink = "Vendor No." = field("Vendor No."),
                                  Brand = field("Brand Code");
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

