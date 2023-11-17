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
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the No. 2.';
                Visible = false;
            }
        }

        addafter("Return Reason Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
        }

        addafter(Correction)
        {
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount.';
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
                ToolTip = 'Show Unposted Invoice Lines';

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
