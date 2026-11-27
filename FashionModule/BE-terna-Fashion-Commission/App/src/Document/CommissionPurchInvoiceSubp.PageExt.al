namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595144 CommissionPurchInvoiceSubp extends "Purch. Invoice Subform"
{
    actions
    {
        addlast("Related Information")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines for the current purchase invoice line.';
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