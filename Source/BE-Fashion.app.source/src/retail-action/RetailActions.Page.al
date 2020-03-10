page 5079259 "Retail Actions"
{
    Caption = 'Retail Actions';
    Editable = false;
    PageType = List;
    SourceTable = "Retail Action Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Action"; Action)
                {
                }
                field(Description; Description)
                {
                }
                field("Page"; Page)
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Current Inventory"; "Current Inventory")
                {
                }
                // beterna KWE 18.02.2020 ...
                // The FlowFiter field 'Date Filter' in the Repeater control 'Control1117300000' cannot be displayed by the Web client.AL(AW0007)
                // field("Date Filter"; "Date Filter")
                // {
                // }
                // ... beterna KWE 18.02.2020
                field("Quantity in Order"; "Quantity in Order")
                {
                }
                field("Quantity Saled"; "Quantity Saled")
                {
                }
            }
        }
        area(factboxes)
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

