pageextension 5407820 "Posted Sales Shpt. Subform Ext" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                Visible = false;
            }
        }

        addafter(Description)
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

        addafter(Correction)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
                Editable = false;
            }
            field(Amount; Amount)
            {
            }
        }
    }
}
