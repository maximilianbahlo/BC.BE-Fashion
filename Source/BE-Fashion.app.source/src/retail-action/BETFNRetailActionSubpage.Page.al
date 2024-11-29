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
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Item Description"; Rec."Item Description")
                {
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                }
                field("Page"; Rec.Page)
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Editable = false;
                }
                field("Gross Sales Profit %"; Rec."Gross Sales Profit %")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Action Reduction %"; Rec."Action Reduction %")
                {
                }
                field("Campaign Unit Price"; Rec."Campaign Unit Price")
                {
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Action Profit %"; Rec."Action Profit %")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Price Includes VAT"; Rec."Price Includes VAT")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Visible = false;
                }
                field("Default Price"; Rec."Default Price")
                {
                    Visible = false;
                }
                field("Current Inventory"; Rec."Current Inventory")
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity in Order"; Rec."Quantity in Order")
                {
                    DecimalPlaces = 0 : 3;
                }
                field("Quantity Saled"; Rec."Quantity Saled")
                {
                    ToolTip = 'Specifies the Saled Quantity.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
            }
        }
    }

    actions
    {
    }
}

