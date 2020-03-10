pageextension 5407876 "Purchase Order Archive Ext" extends "Purchase Order Archive"
{
    layout
    {
        addafter("Buy-from")
        {
            field("Deleted manually"; "Deleted manually")
            {
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }

        addafter("Payment Method Code")
        {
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
    }
}
