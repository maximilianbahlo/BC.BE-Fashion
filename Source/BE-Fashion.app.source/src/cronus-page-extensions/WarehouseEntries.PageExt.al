pageextension 5079228 "Warehouse Entries Ext" extends "Warehouse Entries"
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
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field(Colour; Colour)
            {
            }
        }

        addafter("Qty. (Base)")
        {
            field("Remaining Quantity"; "Remaining Quantity")
            {
            }
            field("Remaining Quantity (Base)"; "Remaining Quantity (Base)")
            {
            }
            field(Open; Open)
            {
            }
            field(Positive; Positive)
            {
            }
        }

        addafter("User ID")
        {
            field("Source Type Name"; "Source Type Name")
            {
            }
            field("To Location Code"; "To Location Code")
            {
            }
            field("Registering Time"; "Registering Time")
            {
            }
        }
    }
}
