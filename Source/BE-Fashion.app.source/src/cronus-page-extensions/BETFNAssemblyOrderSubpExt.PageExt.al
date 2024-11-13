/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407721 "BET FN Assembly Order Subp Ext" extends "Physical Inventory Order Subf."
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Ident Numbers Type.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter("Qty. Exp. Calculated")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Sales Price (LCY).';
                Editable = false;
            }
        }
    }
    actions
    {
        addlast("F&unctions")
        {
            action("BET FN Reset On Recording Lines")
            {
                ApplicationArea = All;
                Caption = 'Reset On Recording Lines';
                ToolTip = 'Reset On Recording Lines';
                Image = ResetStatus;
                Visible = Rec."No. Finished Rec.-Lines" = 0;
                Enabled = Rec."No. Finished Rec.-Lines" = 0;

                trigger OnAction()
                var
                    PhysInvtOrderLine: Record "Phys. Invt. Order Line";
                    BETFNPhysInvtOrdLnFunc: Codeunit "BET FN Phys Invt Ord Ln Func";
                begin
                    CurrPage.SetSelectionFilter(PhysInvtOrderLine);
                    BETFNPhysInvtOrdLnFunc.ResetOnRecordingLinesSelection(PhysInvtOrderLine);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}
