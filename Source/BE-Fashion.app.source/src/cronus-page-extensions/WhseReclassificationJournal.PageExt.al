pageextension 5079241 "Whse. Reclassification Jnl Ext" extends "Whse. Reclassification Journal"
{
    layout
    {
        addfirst(Control1)
        {
            field("Entry Type"; "Entry Type")
            {
            }
        }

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
        }

        addafter(Description)
        {
            field("Location Code"; "Location Code")
            {
            }
        }
    }
}
