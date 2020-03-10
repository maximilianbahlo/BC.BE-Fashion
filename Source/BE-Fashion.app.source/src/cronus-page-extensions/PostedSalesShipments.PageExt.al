pageextension 5407819 "Posted Sales Shipments Ext" extends "Posted Sales Shipments"
{
    layout
    {
        modify("Shipment Method Code")
        {
            Visible = true;
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }

        addafter("Shipment Date")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Method Description"; "Payment Method Description")
            {
            }
            field("Payment Terms Code"; "Payment Terms Code")
            {
            }
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
            field("Shipped Not Invoiced"; "Shipped Not Invoiced")
            {
            }
            field("Quantity in Invoice"; "Quantity in Invoice")
            {
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
            }
            field(Amount; Amount)
            {
            }
        }
    }
}
