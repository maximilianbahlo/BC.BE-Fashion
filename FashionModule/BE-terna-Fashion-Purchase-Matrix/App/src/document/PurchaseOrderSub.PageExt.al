namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Implementation;
using Microsoft.Purchases.Document;

pageextension 5618863 "Purchase Order Sub" extends "Purchase Order Subform"
{
    actions
    {
        addafter(SelectMultiItems)
        {
            /*
            action(BETFNPurchaseOrderMatrix)
            {
                ApplicationArea = All;
                Caption = 'Matrix';
                ToolTip = 'Opens the Purchase Order Matrix.';
                Image = ProdBOMMatrixPerVersion;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    PurchaseOrderMatrix: Page "Purchase Order Matrix";
                begin

                    Clear(PurchaseOrderMatrix);
                    PurchaseOrderMatrix.SetPurchaseLine(Rec);
                    PurchaseOrderMatrix.Run();
                end;
            }
            */
            action(BETFNPurchMatrix)
            {
                ApplicationArea = All;
                Caption = 'Matrix';
                ToolTip = 'Opens the Purchase Order Matrix.';
                Image = ProdBOMMatrixPerVersion;
                ShortcutKey = 'Alt+M';

                trigger OnAction()
                var
                    PurchMatrix: Page "Purch Matrix";
                begin

                    Clear(PurchMatrix);
                    PurchMatrix.SetPurchaseLine(Rec);
                    PurchMatrix.Run();
                end;
            }

        }

        modify("BET FN Matrix")
        {
            Visible = false;
        }

        modify("BET FN Matrix Prefacing")
        {
            Visible = false;
        }
    }
}
