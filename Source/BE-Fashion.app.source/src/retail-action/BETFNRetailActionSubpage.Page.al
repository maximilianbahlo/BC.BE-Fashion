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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Page"; Rec.Page)
                {
                    ToolTip = 'Specifies the Page.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                    Editable = false;
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                    ToolTip = 'Specifies the Gross Sales Profit %.';
                    Enabled = false;
                    Visible = false;
                }
                field("Action Reduction %"; Rec."Action Reduction %")
                {
                    ToolTip = 'Specifies the Action Reduction %.';
                }
                field("Campaign Unit Price"; Rec."Campaign Unit Price")
                {
                    ToolTip = 'Specifies the Campaign Unit Price.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Action Profit %"; Rec."Action Profit %")
                {
                    ToolTip = 'Specifies the Action Profit %.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    ToolTip = 'Specifies if the price includes VAT.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                    Visible = false;
                }
                field("Default Price"; Rec."Default Price")
                {
                    ToolTip = 'Specifies the Default Price.';
                    Visible = false;
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    ToolTip = 'Specifies the Current Inventory.';
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity in Order"; Rec."Quantity in Order")
                {
                    ToolTip = 'Specifies the Quantity in Order.';
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity Saled"; Rec."Quantity Saled")
                {
                    ToolTip = 'Specifies the Saled Quantity.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
            }
        }
    }

    actions
    {
    }
}

