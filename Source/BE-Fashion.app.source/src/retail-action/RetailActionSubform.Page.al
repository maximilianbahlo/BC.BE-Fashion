page 5079258 "Retail Action Subform"
{
    // beterna FD 05.09.18  - Übernahme ML/JF-Erweiterungen
    // beterna FD 24.09.18  - Feldeditierbarkeiten

    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Retail Action Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Page"; Page)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                    Editable = false;
                }
                field("Gross Sales Profit %"; "Gross Sales Profit %")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Action Reduction %"; "Action Reduction %")
                {
                }
                field("Campaign Unit Price"; "Campaign Unit Price")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Action Profit %"; "Action Profit %")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Visible = false;
                }
                field("Default Price"; "Default Price")
                {
                    Visible = false;
                }
                field("Current Inventory"; "Current Inventory")
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity in Order"; "Quantity in Order")
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity Saled"; "Quantity Saled")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

