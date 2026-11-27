namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595151 CommissionSalesRetOrdSubp extends "Sales Return Order Subform"
{
    actions
    {
        addlast("&Line")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Shows the commission lines for the selected document line.';
                Image = WageLines;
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