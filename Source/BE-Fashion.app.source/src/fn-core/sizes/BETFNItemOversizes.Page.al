/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079223 "BET FN Item Oversizes"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Oversizes';
    DataCaptionFields = "Item No.", "Size Run";
    PageType = List;
    SourceTable = "BET FN Item Oversizes";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Oversize Charge %"; Rec."Oversize Charge %")
                {
                    ToolTip = 'Specifies the Oversize Charge %.';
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

