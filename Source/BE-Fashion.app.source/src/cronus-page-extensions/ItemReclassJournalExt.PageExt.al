/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407714 "Item Reclass. Journal Ext" extends "Item Reclass. Journal"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("New Bin Code")
        {
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
            field("Valuation Price"; "Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuation Price.';
                Enabled = false;
            }
            field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                Editable = false;
            }
            field("New Valuation Price"; "New Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the New Valuation Price.';
                Enabled = false;
            }
        }
    }
}
