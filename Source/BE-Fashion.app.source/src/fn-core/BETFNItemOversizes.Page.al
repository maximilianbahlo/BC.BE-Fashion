/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079223 "BET FN Item Oversizes"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Item Oversizes";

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
                    Tooltip = 'Specifies the Oversize Charge %.';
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

