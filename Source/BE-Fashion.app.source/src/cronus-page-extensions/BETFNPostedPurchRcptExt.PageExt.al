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
                ToolTip = 'Specifies the Amount (LCY).';
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }
    }
}
