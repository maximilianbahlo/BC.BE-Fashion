/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407692 "BET FN Blank SalesOrd Subp Ext" extends "Blanket Sales Order Subform"
{
    actions
    {
        addlast("F&unctions")
        {
            action("BET FN Matri&x Input")
            {
                ApplicationArea = All;
                Caption = 'Matri&x Input';
                Tooltip = 'Open the purchase line matrix.';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }
    }
}
