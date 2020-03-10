pageextension 5407692 "Blanket Sales Order Sub. Ext" extends "Blanket Sales Order Subform"
{
    actions
    {
        addlast("F&unctions")
        {
            action("Matri&x Input")
            {
                Caption = 'Matri&x Input';
                Description = 'FN';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "Sales Line Functions";
                begin
                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }
    }
}
