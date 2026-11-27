namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595146 CommissionPurchCrMemoSubp extends "Purch. Cr. Memo Subform"
{
    actions
    {
        addafter("Item &Tracking Lines")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines for the current purchase credit memo line.';
                Image = LineDiscount;
                RunObject = page DocumentCommissionLines;
                RunPageLink = Type = const(Purchase),
                                  "Source Document Type" = field("Document Type"),
                                  "Source Document No." = field("Document No."),
                                  "Source Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}