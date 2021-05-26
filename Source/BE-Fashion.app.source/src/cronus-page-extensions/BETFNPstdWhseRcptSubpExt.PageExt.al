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
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
            field("BET FN Serial No."; Rec."Serial No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Serial No.';
                Caption = 'Serial No.';
            }
            field("BET FN Lot No."; Rec."Lot No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Lot No.';
                Caption = 'Lot No.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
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
            field("BET FN Direct Unit Cost"; Rec."BET FN Direct Unit Cost")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Direct Unit Cost.';
            }
            field("BET FN Line Discount Pctg"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Line Discount %.';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Quantity To Rc Part QM"; Rec."BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Receive Part QM".';
            }
            field("BET FN Quantity To Rcd Part QM"; Rec."BET FN Quantity To Rcd Part QM")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Qty. to Received Part QM".';
                Editable = false;
            }
        }
    }
}
