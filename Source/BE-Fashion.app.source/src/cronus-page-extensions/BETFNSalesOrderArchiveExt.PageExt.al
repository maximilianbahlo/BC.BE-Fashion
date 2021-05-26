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
            field("BET FN Deleted Manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document was manually deleted.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
