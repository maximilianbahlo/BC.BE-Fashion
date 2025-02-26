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
    Extensible = true;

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
                    Visible = false;
                }
                field(Brand; Rec.Brand)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Program"; Rec."Program")
                {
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

