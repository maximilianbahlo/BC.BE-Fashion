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
                Visible = false;
            }
        }

        addafter(Description)
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Serial No."; Rec."Serial No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Serial No.';
                Caption = 'Serial No.';
                Visible = false;
            }
            field("BET FN Lot No."; Rec."Lot No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Lot No.';
                Caption = 'Lot No.';
                Visible = false;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Editable = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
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
                Visible = false;
            }
            field("BET FN Line Discount Pctg"; Rec."BET FN Line Discount Pctg")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Quantity To Rc Part QM"; Rec."BET FN Quantity To Rc Part QM")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("BET FN Quantity To Rcd Part QM"; Rec."BET FN Quantity To Rcd Part QM")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
    }
}
