/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407745 "BET FN Pstd PurchRcpt Subp Ext" extends "Posted Purchase Rcpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("No. 2"; "BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        addafter("Return Reason Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }

        addafter(Correction)
        {
            field("Amount (LCY)"; "BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; "BET FN Amount")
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
            action("BET FN Unposted Invoice Lines")
            {
                ApplicationArea = All;
                Image = PurchaseInvoice;
                Caption = 'Unposted Invoice Lines';
                Tooltip = 'Show Unposted Invoice Lines';

                trigger OnAction()
                var
                    PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
                begin
                    PurchaseLineFunctions_LC.ShowUnpostedInvoiceLines(Rec);
                end;
            }
        }
    }
}
