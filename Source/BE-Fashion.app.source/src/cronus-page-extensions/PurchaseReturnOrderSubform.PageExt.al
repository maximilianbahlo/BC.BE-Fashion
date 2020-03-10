pageextension 5407883 "Purchase Return Ord. Subf. Ext" extends "Purchase Return Order Subform"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
                Visible = false;
            }
        }
    }

    actions
    {
        addafter("Order &Tracking")
        {
            action("Matrix Input")
            {
                Caption = 'Matrix Input';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
                begin
                    PurchaseLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }
    }
}
