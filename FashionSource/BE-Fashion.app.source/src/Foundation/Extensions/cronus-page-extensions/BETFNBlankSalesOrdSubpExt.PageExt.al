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
                Caption = 'Matrix Input';
                ToolTip = 'Open the sales line matrix.';
                Image = CalculateLines;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
                begin
                    SalesLineFunctions_LC.BETFNCallSalesLineMatrix(Rec, false, true);
                end;
            }
        }
    }
}
