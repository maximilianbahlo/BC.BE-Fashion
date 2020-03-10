pageextension 5407811 "Posted Return Shpt. Subf. Ext" extends "Posted Return Shipment Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }

        addafter("Return Reason Code")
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
        }
    }
}
