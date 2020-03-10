pageextension 5407728 "Posted Assembly Order Ext" extends "Posted Assembly Order"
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
            field("Colour Description"; "Colour Description")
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
    }
}
