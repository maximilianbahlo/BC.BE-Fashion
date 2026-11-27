namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595143 CommPstdSalesCrMemoSubp extends "Posted Sales Cr. Memo Subform"
{
    actions
    {
        addafter(DocumentLineTracking)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines posted for the current sales credit memo line.';
                Image = LineDiscount;
                RunObject = page PostedDocCommissionLines;
                RunPageLink = Type = const(Sale),
                                  "Posted Document No." = field("Document No."),
                                  "Posted Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}