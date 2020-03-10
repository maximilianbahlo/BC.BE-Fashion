pageextension 5407887 "Registered Movement Subf. Ext" extends "Registered Movement Subform"
{
    layout
    {
        addafter("Item No.")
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

        addafter(Quantity)
        {
            field("Qty. (Base)"; "Qty. (Base)")
            {
                Visible = false;
            }
            field("Due Date"; "Due Date")
            {
            }
        }

        addafter(Cubage)
        {
            field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
            {
            }
        }
    }
}
