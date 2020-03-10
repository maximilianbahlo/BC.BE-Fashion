pageextension 5407721 "Physical Invt. Order Subf. Ext" extends "Physical Inventory Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("No. 2"; "No. 2")
            {
            }
        }

        addafter("Variant Code")
        {
            field("Ident Numbers Type"; "Ident Numbers Type")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field(Colour; Colour)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Qty. Exp. Calculated")
        {
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
                Editable = false;
            }
        }
    }
}
