/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079250 "BET FN Item Category Vendor"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Category Vendor';
    DataCaptionFields = "Item Category Code";
    PageType = List;
    SourceTable = "BET FN Item Category Vendor";

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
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

