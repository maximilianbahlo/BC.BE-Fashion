pageextension 5407726 "Planned Prod. Order Lines Ext" extends "Planned Prod. Order Lines"
{
    layout
    {
        addafter("Description 2")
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
