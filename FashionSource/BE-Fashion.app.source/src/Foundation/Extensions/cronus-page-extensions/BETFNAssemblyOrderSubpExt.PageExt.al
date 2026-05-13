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
                Visible = false;
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Identification Nos Type"; Rec."BET FN Identification Nos Type")
            {
                ApplicationArea = All;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum field to support extensibility';
                ObsoleteTag = '27.0';
            }
            field("BET FN Ident Nos Type Enum"; Rec."BET FN Ident Nos Type Enum")
            {
                ApplicationArea = All;
                Caption = 'Identification Nos Type';
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }

        addafter("Qty. Exp. Calculated")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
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
