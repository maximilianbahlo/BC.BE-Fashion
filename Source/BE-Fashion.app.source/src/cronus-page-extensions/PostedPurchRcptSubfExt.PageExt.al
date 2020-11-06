/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407745 "Posted Purch. Rcpt. Subf. Ext" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        addafter("Return Reason Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter(Correction)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }

    actions
    {
        modify(Dimensions)
        {
            ShortcutKey = 'Shift+Ctrl+D';
        }

        addafter(DocumentLineTracking)
        {
            action("Unposted Invoice Lines")
            {
                ApplicationArea = All;
                Image = PurchaseInvoice;
                Caption = 'Unposted Invoice Lines';
                Tooltip = 'Show Unposted Invoice Lines';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "Purchase Line Functions";
                begin
                    PurchaseLineFunctions_LC.ShowUnpostedInvoiceLines(Rec);
                end;
            }
        }
    }
}
