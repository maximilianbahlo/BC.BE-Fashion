/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407885 "BET FN Purchase Rcpt Lns Ext" extends "Purch. Receipt Lines"
{
    layout
    {
        addafter("Unit of Measure Code")
        {
            field("BET FN Vendor Shipment No"; Rec."BET FN Vendor Shipment No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
            }
            field("BET FN Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posting Date.';
            }
        }
    }
}
