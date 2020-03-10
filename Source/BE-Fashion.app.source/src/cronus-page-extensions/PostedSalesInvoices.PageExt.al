pageextension 5407816 "Posted Sales Invoices Ext" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Payment Discount %")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }

        addafter("Shipment Date")
        {
            field("Prices Including VAT"; "Prices Including VAT")
            {
            }
        }
    }
}
