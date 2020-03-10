pageextension 5407685 "Assembly Order Subform Ext" extends "Assembly Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }
        addafter("Description 2")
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
