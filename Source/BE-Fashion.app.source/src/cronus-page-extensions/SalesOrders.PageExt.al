pageextension 5079200 "Sales Orders Ext" extends "Sales Orders"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }

        addafter(Description)
        {
            field("Variant Code"; "Variant Code")
            {
            }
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
            field("Location Code"; "Location Code")
            {
            }
        }
    }
}
