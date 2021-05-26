/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407714 "BET FN Item Rclss Jnl Ext" extends "Item Reclass. Journal"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("New Bin Code")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
            field("BET FN Valuation Price"; Rec."BET FN Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuation Price.';
                Enabled = false;
            }
            field("BET FN New Gross Sales Pr LCY"; Rec."BET FN New Gross Sales Pr LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                Editable = false;
            }
            field("BET FN New Valuation Price"; Rec."BET FN New Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Valuation Price.';
                Enabled = false;
            }
        }
    }
}
