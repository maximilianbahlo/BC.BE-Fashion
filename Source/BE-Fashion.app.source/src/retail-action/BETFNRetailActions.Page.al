/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079259 "BET FN Retail Actions"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Retail Actions';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Retail Action Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Action"; Action)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Page"; Page)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Page.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Current Inventory"; "Current Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Inventory.';
                }
                // beterna KWE 18.02.2020 ...
                // The FlowFiter field 'Date Filter' in the Repeater control 'Control1117300000' cannot be displayed by the Web client.AL(AW0007)
                // field("Date Filter"; "Date Filter")
                // {
                //    ApplicationArea = All;
                //    Tooltip = 'Specifies the Date Filter.';
                // }
                // ... beterna KWE 18.02.2020
                field("Quantity in Order"; "Quantity in Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Order.';
                }
                field("Quantity Saled"; "Quantity Saled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Saled.';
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

