/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407747 "BET FN Posted Purch Rcpts Ext" extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("Shipment Method Code")
        {
            field("Payment Terms Code"; "Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
            field("Payment Terms Description"; "BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
            field("Payment Discount %"; "Payment Discount %")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Discount %.';
            }
            field("Received Not Invoiced"; "BET FN Received Not Invoiced")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line is received but not invoiced.';
            }
            field("Currency Code"; "Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Currency Factor"; "Currency Factor")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Factor.';
            }
            field("Amount (LCY)"; "BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field(Amount; "BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }
    }
}
