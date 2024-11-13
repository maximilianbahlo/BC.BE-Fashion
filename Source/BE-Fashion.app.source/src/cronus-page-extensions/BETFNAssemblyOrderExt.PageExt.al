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
                ToolTip = 'Specifies the Item No. 2.';
            }
        }
        addbefore("Posting Date")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
                Enabled = IsAsmToOrderEditable_FN;

                trigger OnValidate()
                begin
                    CurrPage.Update(false);
                end;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
                Editable = false;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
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
