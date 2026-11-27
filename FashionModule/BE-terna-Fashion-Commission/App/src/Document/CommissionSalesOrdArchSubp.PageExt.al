namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Archive;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595150 CommissionSalesOrdArchSubp extends "Sales Order Archive Subform"
{
    actions
    {
        addafter("Document &Line Tracking")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the archived commission lines for the current sales order archive line.';
                Image = LineDiscount;
                RunObject = page DocCommissionLinesArchive;
                RunPageLink = Type = const(Sale),
                                  "Source Document Type" = field("Document Type"),
                                  "Source Document No." = field("Document No."),
                                  "Source Document Line No." = field("Line No."),
                                  "Doc. No. Occurrence" = field("Doc. No. Occurrence"),
                                  "Version No." = field("Version No.");
                RunPageMode = View;
            }
        }
    }
}