/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407816 "BET FN Posted Sales Invs Ext" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Payment Discount %")
        {
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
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

        addafter("Shipment Date")
        {
            field("Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the prices include VAT.';
            }
        }
    }
}
