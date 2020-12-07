/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079222 "BET FN Vendor Oversizes"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Vendor Oversizes';
    DataCaptionFields = "Vendor No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Vendor Oversizes";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Oversize Charge %"; "Oversize Charge %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Oversize Charge Percentage.';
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

