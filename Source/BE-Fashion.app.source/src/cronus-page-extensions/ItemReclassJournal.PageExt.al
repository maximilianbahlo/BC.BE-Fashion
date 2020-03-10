pageextension 5407714 "Item Reclass. Journal Ext" extends "Item Reclass. Journal"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("New Bin Code")
        {
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
                Editable = false;
            }
            field("Valuation Price"; "Valuation Price")
            {
                Enabled = false;
            }
            field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
            {
                Editable = false;
            }
            field("New Valuation Price"; "New Valuation Price")
            {
                Enabled = false;
            }
        }
    }
}
