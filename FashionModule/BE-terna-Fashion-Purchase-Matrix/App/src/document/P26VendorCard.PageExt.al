namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using Microsoft.Purchases.Vendor;

pageextension 5618866 "P26 Vendor Card" extends "Vendor Card"
{
    layout
    {
        addlast("BET FN Fashion")
        {
            field("BET FN Distribution Direction"; Rec."BET FN Distribution Direction")
            {
                ApplicationArea = All;
            }
        }
    }
}