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
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("New Bin Code")
        {
            field("Gross Sales Price (LCY)"; "BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
            field("Valuation Price"; "BET FN Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuation Price.';
                Enabled = false;
            }
            field("New Gross Sales Price (LCY)"; "BET FN New Gross Sales Pr LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                Editable = false;
            }
            field("New Valuation Price"; "BET FN New Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Valuation Price.';
                Enabled = false;
            }
        }
    }
}
