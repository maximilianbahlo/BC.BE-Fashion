pageextension 5407865 "Posted Whse. Ship. Subf. Ext" extends "Posted Whse. Shipment Subform"
{
    layout
    {
        addafter("Shelf No.")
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

        addafter("Unit of Measure Code")
        {
            field("Unit Price"; "Unit Price")
            {
            }
            field("Line Discount %"; "Line Discount %")
            {
            }
            field(Amount; Amount)
            {
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
            }
        }
    }
}
