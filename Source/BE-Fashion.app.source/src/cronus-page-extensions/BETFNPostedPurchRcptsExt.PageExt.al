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
            field("Payment Discount %"; Rec."Payment Discount %")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Discount %.';
            }
            field("Received Not Invoiced"; Rec."BET FN Received Not Invoiced")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the line is received but not invoiced.';
            }
            field("Currency Code"; Rec."Currency Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Code.';
            }
            field("Currency Factor"; Rec."Currency Factor")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Currency Factor.';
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
