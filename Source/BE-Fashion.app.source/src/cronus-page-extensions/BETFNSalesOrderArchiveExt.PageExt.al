/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407903 "BET FN Sales Order Archive Ext" extends "Sales Order Archive"
{
    layout
    {
        addafter("Sell-to")
        {
            field("Deleted manually"; "BET FN Deleted Manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
