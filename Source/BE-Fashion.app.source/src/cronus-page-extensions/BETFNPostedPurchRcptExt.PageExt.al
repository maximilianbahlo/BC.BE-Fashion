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
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Amount.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
