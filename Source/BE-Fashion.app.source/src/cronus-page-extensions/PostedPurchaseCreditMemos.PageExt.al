pageextension 5407742 "Posted Purchase Cr. Memos Ext" extends "Posted Purchase Credit Memos"
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field("Vendor Cr. Memo No."; "Vendor Cr. Memo No.")
            {
            }
        }

        addlast(Control1)
        {
            field("Payment Terms Code"; "Payment Terms Code")
            {
            }
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }
    }
}
