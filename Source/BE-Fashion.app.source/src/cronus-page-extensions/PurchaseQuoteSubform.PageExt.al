pageextension 5407881 "Purchase Quote Subform Ext" extends "Purchase Quote Subform"
{
    layout
    {
        addafter(Description)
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
        }
    }

    actions
    {
        addafter("Insert &Ext. Texts")
        {
            action("Matrix Input")
            {
                Caption = 'Matrix Input';
                Image = CalculateLines;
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
