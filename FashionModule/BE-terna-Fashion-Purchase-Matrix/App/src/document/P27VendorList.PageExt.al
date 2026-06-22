namespace BeTerna.Fashion.Purchase.OrderMatrix.Setup;

using Microsoft.Purchases.Vendor;

pageextension 5618865 "P27 Vendor List" extends "Vendor List"
{
    layout
    {
        addlast(Control1)
        {
            field("BET FN Distribution Direction"; Rec."BET FN Distribution Direction")
            {
                ApplicationArea = All;
            }
        }
    }
}