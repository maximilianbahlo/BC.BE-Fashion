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
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    Editable = false;
                    ToolTip = 'Specifies the Brand.';
                    Visible = false;
                }
                field("Program"; Rec."Program")
                {
                    ToolTip = 'Specifies the Program.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

