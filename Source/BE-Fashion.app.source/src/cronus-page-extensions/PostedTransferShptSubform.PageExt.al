pageextension 5407823 "Posted Trans. Shpt. Subf. Ext" extends "Posted Transfer Shpt. Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                Visible = false;
            }
        }

        addafter("Transfer-from Bin Code")
        {
            field("EAN-Code"; "EAN-Code")
            {
            }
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
