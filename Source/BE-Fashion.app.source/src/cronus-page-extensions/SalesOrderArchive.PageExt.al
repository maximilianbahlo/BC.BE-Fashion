pageextension 5407903 "Sales Order Archive Ext" extends "Sales Order Archive"
{
    layout
    {
        addafter("Sell-to")
        {
            field("Deleted manually"; "Deleted manually")
            {
                Editable = false;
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
