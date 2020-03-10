pageextension 5079225 "Warehouse Activity Lines Ext" extends "Warehouse Activity Lines"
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

        addafter("Whse. Document Line No.")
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
