namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Archive;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595147 CommissionPurchOrdArchSubp extends "Purchase Order Archive Subform"
{
    actions
    {
        addafter("Document &LineTracking")
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the archived commission lines for the current purchase order archive line.';
                Image = LineDiscount;
                RunObject = page DocCommissionLinesArchive;
                RunPageLink = Type = const(Purchase),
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