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

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
