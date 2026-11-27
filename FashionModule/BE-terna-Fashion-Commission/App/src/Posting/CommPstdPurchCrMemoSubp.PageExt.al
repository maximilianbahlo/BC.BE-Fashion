namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595141 CommPstdPurchCrMemoSubp extends "Posted Purch. Cr. Memo Subform"
{
    actions
    {
        addafter(DocumentLineTracking)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines posted for the current purchase credit memo line.';
                Image = LineDiscount;
                RunObject = page PostedDocCommissionLines;
                RunPageLink = Type = const(Purchase),
                                  "Posted Document No." = field("Document No."),
                                  "Posted Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}