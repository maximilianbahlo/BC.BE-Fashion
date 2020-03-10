pageextension 5407745 "Posted Purch. Rcpt. Subf. Ext" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "No. 2")
            {
                Visible = false;
            }
        }

        addafter("Return Reason Code")
        {
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
        }

        addafter(Correction)
        {
            field("Amount (LCY)"; "Amount (LCY)")
            {
            }
            field(Amount; Amount)
            {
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
                Caption = 'Unposted Invoice Lines';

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
