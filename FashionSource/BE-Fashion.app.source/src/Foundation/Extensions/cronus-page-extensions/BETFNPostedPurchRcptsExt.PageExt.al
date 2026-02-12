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
            field("BET FN Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Code.';
            }
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN Payment Discount"; Rec."Payment Discount %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Discount %.';
            }
            field("BET FN Received Not Invoiced"; Rec."BET FN Received Not Invoiced")
            {
                ApplicationArea = All;
            }
            field("BET FN Currency Code"; Rec."Currency Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Currency Code.';
            }
            field("BET FN Currency Factor"; Rec."Currency Factor")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Currency Factor.';
            }
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
            }
        }
    }
}
