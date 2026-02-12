/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079211 "BET FN Sales Shipment Lns Ext" extends "Sales Shipment Lines"
{
    layout
    {
        addafter("Quantity Invoiced")
        {
            field("BET FN Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posting Date.';
            }
        }
    }
}
