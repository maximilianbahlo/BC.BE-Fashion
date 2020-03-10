pageextension 5079202 "Sales Prices Ext" extends "Sales Prices"
{
    layout
    {
        addafter("Variant Code")
        {
            field("Colour Code"; "Colour Code")
            {
            }
            field("Colour Desription"; "Colour Desription")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
        }

        modify("Unit of Measure Code")
        {
            Visible = false;
        }

        modify("Minimum Quantity")
        {
            Visible = false;
        }

        addafter("Unit Price")
        {
            field("Suggested Retail Price"; "Suggested Retail Price")
            {
            }
        }

        addafter("Ending Date")
        {
            field("Price List Code"; "Price List Code")
            {
                Editable = false;
            }
        }
    }
}
