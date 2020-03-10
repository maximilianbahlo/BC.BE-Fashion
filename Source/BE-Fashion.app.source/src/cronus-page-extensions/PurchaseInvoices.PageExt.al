pageextension 5407873 "Purchase Invoices Ext" extends "Purchase Invoices"
{
    layout
    {
        addafter("Vendor Authorization No.")
        {
            field("Vendor Shipment No."; "Vendor Shipment No.")
            {
            }
        }
    }
}
