namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Purchases.History;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595142 CommissionPstdPurchInvSubp extends "Posted Purch. Invoice Subform"
{
    actions
    {
        addafter(DocumentLineTracking)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines posted for the current purchase invoice line.';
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