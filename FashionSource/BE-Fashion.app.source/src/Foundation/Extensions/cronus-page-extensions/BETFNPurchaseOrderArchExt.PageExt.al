/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407876 "BET FN Purchase Order Arch Ext" extends "Purchase Order Archive"
{
    layout
    {
        addafter("Buy-from")
        {
            field("BET FN Deleted Manually"; Rec."BET FN Deleted Manually")
            {
                ApplicationArea = All;
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }
    }
}
