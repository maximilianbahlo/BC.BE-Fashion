namespace BeTerna.Fashion.Commission.Posting;

using Microsoft.Sales.History;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Ledger;

pageextension 5595125 CommissionPstdSalesInvSubp extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter("Shortcut Dimension 2 Code")
        {
            field("BETFN No. of Commission Lines"; Rec."BETFN No. of Commission Lines")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
        addafter(DocumentLineTracking)
        {
            action(BETFNCommissionLines)
            {
                ApplicationArea = All;
                Caption = 'Commission Lines';
                ToolTip = 'Opens the commission lines posted for the current sales invoice line.';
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