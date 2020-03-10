pageextension 5407684 "Assembly Orders Ext" extends "Assembly Orders"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }
        addafter(Quantity)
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
