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
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Shipment Date")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
            field("BET FN Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("BET FN Shipped Not Invoiced"; Rec."BET FN Shipped Not Invoiced")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line is shipped but not invoiced.';
            }
            field("BET FN Quantity In Invoice"; Rec."BET FN Quantity In Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is alreade contained in an invoice.';
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
