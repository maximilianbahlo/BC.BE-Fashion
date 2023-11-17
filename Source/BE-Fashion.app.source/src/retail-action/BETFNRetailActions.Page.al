/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079259 "BET FN Retail Actions"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Retail Actions';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Retail Action Assigned";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Action"; Rec.Action)
                {
                    ToolTip = 'Specifies the Action.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Page"; Rec.Page)
                {
                    ToolTip = 'Specifies the Page.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ToolTip = 'Specifies the Current Inventory.';
                }
                // beterna KWE 18.02.2020 ...
                // The FlowFiter field 'Date Filter' in the Repeater control 'Control1117300000' cannot be displayed by the Web client.AL(AW0007)
                // field("Date Filter"; "Date Filter")
                // {
                //    ApplicationArea = All;
                //    Tooltip = 'Specifies the Date Filter.';
                // }
                // ... beterna KWE 18.02.2020
                field("Quantity in Order"; Rec."Quantity in Order")
                {
                    ToolTip = 'Specifies the Quantity in Order.';
                }
                field("Quantity Saled"; Rec."Quantity Saled")
                {
                    ToolTip = 'Specifies the Quantity Saled.';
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

