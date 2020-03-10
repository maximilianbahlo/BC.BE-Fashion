pageextension 5407885 "Purch. Receipt Lines Ext" extends "Purch. Receipt Lines"
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
            }
            field("Posting Date"; "Posting Date")
            {
            }
        }
    }
}
