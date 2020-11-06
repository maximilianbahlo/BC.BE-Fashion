/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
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
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Shipment Date")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
            field("Payment Terms Code"; "Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Shipped Not Invoiced"; "Shipped Not Invoiced")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line is shipped but not invoiced.';
            }
            field("Quantity in Invoice"; "Quantity in Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
            }
            field("Amount (LCY)"; "Amount (LCY)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
