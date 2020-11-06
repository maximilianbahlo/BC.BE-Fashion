/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407826 "Posted Whse. Receipt Subf. Ext" extends "Posted Whse. Receipt Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Source Document")
        {
            field("Source Document FN"; "Source Document FN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Be-Fashion Source Document FN.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
            field("Serial No."; "Serial No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Serial No.';
                Caption = 'Serial No.';
            }
            field("Lot No."; "Lot No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot No.';
                Caption = 'Lot No.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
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
                ApplicationArea = All;
                Tooltip = 'Specifies the Direct Unit Cost.';
            }
            field("Line Discount %"; "Line Discount %")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("Qty. to Receive Part QM"; "Qty. to Receive Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Receive Part QM".';
            }
            field("Qty. to Received Part QM"; "Qty. to Received Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Received Part QM".';
                Editable = false;
            }
        }
    }
}
