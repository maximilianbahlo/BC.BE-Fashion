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
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }
        addbefore("Posting Date")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Enabled = IsAsmToOrderEditable_FN;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
                Editable = false;
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Enabled = IsAsmToOrderEditable_FN;
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }
    }

    trigger OnOpenPage()
    begin
        IsAsmToOrderEditable_FN := true;
    end;

    trigger OnAfterGetRecord()
    begin
        IsAsmToOrderEditable_FN := not IsAsmToOrder();
    end;

    var
        IsAsmToOrderEditable_FN: Boolean;
}
