/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407819 "BET FN Posted Sales Shpts Ext" extends "Posted Sales Shipments"
{
    layout
    {
        modify("Shipment Method Code")
        {
            Visible = true;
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
            field("Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Terms Description"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Shipped Not Invoiced"; Rec."BET FN Shipped Not Invoiced")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line is shipped but not invoiced.';
            }
            field("Quantity in Invoice"; Rec."BET FN Quantity In Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
            }
            field("Amount (LCY)"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
