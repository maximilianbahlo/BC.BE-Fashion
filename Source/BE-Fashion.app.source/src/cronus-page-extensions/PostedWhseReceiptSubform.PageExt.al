pageextension 5407826 "Posted Whse. Receipt Subf. Ext" extends "Posted Whse. Receipt Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }

        addafter("Source Document")
        {
            field("Source Document FN"; "Source Document FN")
            {
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                Editable = false;
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Size Run"; "Size Run")
            {
                Editable = false;
            }
            field(Size; Size)
            {
                Editable = false;
            }
            field("Serial No."; "Serial No.")
            {
                Caption = 'Serial No.';
            }
            field("Lot No."; "Lot No.")
            {
                Caption = 'Lot No.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                Editable = false;
            }
        }

        modify("Qty. Cross-Docked")
        {
            Editable = false;
        }

        modify("Qty. Cross-Docked (Base)")
        {
            Editable = false;
        }

        addlast(Control1)
        {
            field("Direct Unit Cost"; "Direct Unit Cost")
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
            field("Qty. to Receive Part QM"; "Qty. to Receive Part QM")
            {
            }
            field("Qty. to Received Part QM"; "Qty. to Received Part QM")
            {
                Editable = false;
            }
        }
    }
}
