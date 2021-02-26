/// <summary>
/// [program]
/// Modules: 
/// </summary>
page 5079229 "BET FN Programs Assigned"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Programs Assigned';
    DataCaptionFields = "Vendor No.", Brand;
    PageType = List;
    SourceTable = "BET FN Programs Assigned";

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
                    Editable = false;
                    ToolTip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Program"; Rec."Program")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Program.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

