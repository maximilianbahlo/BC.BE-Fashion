pageextension 5407683 "Assembly Order Ext" extends "Assembly Order"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
            }
        }
        addbefore("Posting Date")
        {
            field(Colour; Colour)
            {
                Enabled = IsAsmToOrderEditable_FN;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("Colour Description"; "Colour Description")
            {
                Editable = false;
            }
            field("Size Run"; "Size Run")
            {
                Enabled = IsAsmToOrderEditable_FN;
            }
            field(Size; Size)
            {
                Enabled = IsAsmToOrderEditable_FN;
            }
            field("EAN-Code"; "EAN-Code")
            {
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
