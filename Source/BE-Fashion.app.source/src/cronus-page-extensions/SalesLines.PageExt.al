pageextension 5407900 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter(Description)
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
    }
}
