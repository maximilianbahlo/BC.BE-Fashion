/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407826 "BET FN Pstd Whse Rcpt Subp Ext" extends "Posted Whse. Receipt Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Source Document")
        {
            field("Source Document FN"; "BET FN Source Document Fashion")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Be-Fashion Source Document FN.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field(Size; "BET FN Size")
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
            field("EAN-Code"; "BET FN EAN Code")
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
            field("Direct Unit Cost"; "BET FN Direct Unit Cost")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Direct Unit Cost.';
            }
            field("Line Discount %"; "BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field(Amount; "BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("Amount (LCY)"; "BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("Qty. to Receive Part QM"; "BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Receive Part QM".';
            }
            field("Qty. to Received Part QM"; "BET FN Quantity To Rcd Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Received Part QM".';
                Editable = false;
            }
        }
    }
}
