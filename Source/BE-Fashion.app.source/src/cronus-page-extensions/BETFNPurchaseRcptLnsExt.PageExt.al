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
            field("Vendor Shipment No."; "BET FN Vendor Shipment No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Shipment No.';
            }
            field("Posting Date"; "Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
        }
    }
}
