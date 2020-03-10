pageextension 5079232 "Warehouse Movement Subform Ext" extends "Warehouse Movement Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }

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
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter(Cubage)
        {
            field("Create from user"; "Create from user")
            {
                Editable = false;
                Visible = false;
            }
            field("Create Date"; "Create Date")
            {
                Editable = false;
                Visible = false;
            }
            field("Create Time"; "Create Time")
            {
                Editable = false;
                Visible = false;
            }
        }
    }
}
