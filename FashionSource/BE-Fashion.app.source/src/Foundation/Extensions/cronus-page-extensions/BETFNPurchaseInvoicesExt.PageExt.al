/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407873 "BET FN Purchase Invoices Ext" extends "Purchase Invoices"
{
    layout
    {
        addafter("Vendor Authorization No.")
        {
            field("BET FN Vendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Shipment No.';
            }
        }
    }
}
