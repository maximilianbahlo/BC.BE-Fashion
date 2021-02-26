/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079258 "BET FN Retail Action Subpage"
{
    // beterna FD 05.09.18  - Übernahme ML/JF-Erweiterungen
    // beterna FD 24.09.18  - Feldeditierbarkeiten

    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Retail Action Assigned";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Page"; Rec.Page)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Page.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                    Editable = false;
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Profit %.';
                    Enabled = false;
                    Visible = false;
                }
                field("Action Reduction %"; Rec."Action Reduction %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Reduction %.';
                }
                field("Campaign Unit Price"; Rec."Campaign Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign Unit Price.';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Action Profit %"; Rec."Action Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Action Profit %.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the price includes VAT.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Visible = false;
                }
                field("Default Price"; Rec."Default Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Default Price.';
                    Visible = false;
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Current Inventory.';
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity in Order"; Rec."Quantity in Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Order.';
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity Saled"; Rec."Quantity Saled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Saled Quantity.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
            }
        }
    }

    actions
    {
    }
}

