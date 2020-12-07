/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407746 "BET FN Posted Purch Rcpt Ext" extends "Posted Purchase Receipt"
{
    layout
    {
        addlast(Invoicing)
        {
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

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
