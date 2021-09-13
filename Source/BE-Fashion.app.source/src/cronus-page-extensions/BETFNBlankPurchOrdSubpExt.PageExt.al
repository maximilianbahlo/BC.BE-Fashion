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
                Tooltip = 'Open the purchase line matrix.';
                Image = CalculateLines;
                ShortCutKey = 'Alt+F7';

                trigger OnAction()
                var
                    BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
                begin
                    // beterna CLI 07.08.19
                    BETFNPurchLnMatrixMgt.MatrixOpenPrefacing(Rec);
                end;
            }
        }
    }
}
