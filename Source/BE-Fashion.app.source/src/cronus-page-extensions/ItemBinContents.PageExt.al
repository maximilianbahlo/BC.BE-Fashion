pageextension 5407707 "Item Bin Contents Ext" extends "Item Bin Contents"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
            field("Item Description"; "Item Description")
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
            field("Colour Description"; "Colour Description")
            {
            }
            field("Item Category Code"; "Item Category Code")
            {
            }
        }
        addafter("Bin Code")
        {
            field("Bin Description"; "Bin Description")
            {
            }
        }
        addlast(Control1)
        {
            field("Last Phys. Inv. Date"; "Last Phys. Inv. Date")
            {
            }
            field("Last Phys. Inv. User"; "Last Phys. Inv. User")
            {
            }
            field("Last Phys. Inv. Time"; "Last Phys. Inv. Time")
            {
            }
            field("Registering Date"; "Registering Date")
            {
            }
        }
    }
}
