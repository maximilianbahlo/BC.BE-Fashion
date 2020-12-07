/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079250 "BET FN Item Category Vendor"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Item Category Vendor';
    DataCaptionFields = "Item Category Code";
    PageType = List;
    SourceTable = "BET FN Item Category Vendor";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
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

