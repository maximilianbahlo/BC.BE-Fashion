/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407903 "Sales Order Archive Ext" extends "Sales Order Archive"
{
    layout
    {
        addafter("Sell-to")
        {
            field("Deleted manually"; "Deleted manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
