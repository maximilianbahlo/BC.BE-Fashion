/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407683 "BET FN Assembly Order Ext" extends "Assembly Order"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }
        addbefore("Posting Date")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Enabled = IsAsmToOrderEditable_FN;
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
    }

    trigger OnOpenPage()
    begin
        IsAsmToOrderEditable_FN := true;
    end;

    trigger OnAfterGetRecord()
    begin
        IsAsmToOrderEditable_FN := not Rec.IsAsmToOrder();
    end;

    var
        IsAsmToOrderEditable_FN: Boolean;
}
