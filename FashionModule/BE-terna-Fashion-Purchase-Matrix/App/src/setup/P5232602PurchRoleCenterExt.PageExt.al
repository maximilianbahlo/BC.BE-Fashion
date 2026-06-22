namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

pageextension 5618869 "P5232602 PurchRoleCenter Ext" extends "BET FN Purchaser Role Center"
{
    actions
    {
        addlast(Administration)
        {
            action(PurchaseOrderMatrixSetup)
            {
                Caption = 'Purchase Order Matrix Setup';
                ApplicationArea = All;
                Image = Setup;
                ToolTip = 'Open the Purchase Order Matrix Setup page.';
                RunObject = page "Purchase Order Matrix Setup";
            }
        }
    }
}