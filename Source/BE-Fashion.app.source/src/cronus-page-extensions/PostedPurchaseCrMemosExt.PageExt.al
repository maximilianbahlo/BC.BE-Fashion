/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407742 "Posted Purchase Cr. Memos Ext" extends "Posted Purchase Credit Memos"
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field("Vendor Cr. Memo No."; "Vendor Cr. Memo No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Credit Memo No.';
            }
        }

        addlast(Control1)
        {
            field("Payment Terms Code"; "Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
    }
}
