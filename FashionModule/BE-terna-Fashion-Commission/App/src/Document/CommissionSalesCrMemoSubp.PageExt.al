namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595148 CommissionSalesCrMemoSubp extends "Sales Cr. Memo Subform"
{
    actions
    {
        addafter(ItemTrackingLines)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines for the current sales credit memo line.';
                Image = LineDiscount;
                RunObject = page DocumentCommissionLines;
                RunPageLink = Type = const(Sale),
                                  "Source Document Type" = field("Document Type"),
                                  "Source Document No." = field("Document No."),
                                  "Source Document Line No." = field("Line No.");
                RunPageMode = View;
            }
        }
    }
}