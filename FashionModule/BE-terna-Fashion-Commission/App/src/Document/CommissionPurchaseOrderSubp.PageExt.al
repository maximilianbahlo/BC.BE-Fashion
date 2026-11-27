namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595145 CommissionPurchaseOrderSubp extends "Purchase Order Subform"
{
    actions
    {
        addafter("Item Tracking Lines")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines for the current purchase order line.';
                Image = WageLines;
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