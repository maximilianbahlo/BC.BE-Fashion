pageextension 5407702 "Get Receipt Lines Ext" extends "Get Receipt Lines"
{
    layout
    {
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
        }
    }
}
