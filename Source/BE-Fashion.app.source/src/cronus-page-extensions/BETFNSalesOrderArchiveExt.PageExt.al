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
            field("Deleted manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
