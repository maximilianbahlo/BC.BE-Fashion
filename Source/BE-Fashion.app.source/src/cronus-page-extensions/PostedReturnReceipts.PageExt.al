pageextension 5407809 "Posted Return Receipts Ext" extends "Posted Return Receipts"
{
    layout
    {
        addafter("Shipment Date")
        {
            field("External Document No."; "External Document No.")
            {
            }
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Terms Code"; "Payment Terms Code")
            {
            }
        }
    }
}
