/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407691 "BET FN Blank PurchOrd Subp Ext" extends "Blanket Purchase Order Subform"
{
    actions
    {
        addlast("F&unctions")
        {
            action("BET FN Matri&x Input")
            {
                ApplicationArea = All;
                Caption = 'Matri&x Input';
                Tooltip = 'Matri&x Input';
                Description = 'FN';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                begin
                    // beterna CLI 07.08.19
                    PurchaseLineFunctions_LC.MatrixOpenPrefacing_FN(Rec);
                end;
            }
        }
    }
}
