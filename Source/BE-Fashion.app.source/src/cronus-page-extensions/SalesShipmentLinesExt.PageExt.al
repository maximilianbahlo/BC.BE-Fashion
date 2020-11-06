/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079211 "Sales Shipment Lines Ext" extends "Sales Shipment Lines"
{
    layout
    {
        addafter("Quantity Invoiced")
        {
            field("Posting Date"; "Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
        }
    }
}
