/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407809 "BET FN Posted Return Rcpts Ext" extends "Posted Return Receipts"
{
    layout
    {
        addafter("Shipment Date")
        {
            field("External Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the External Document No.';
            }
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
        }
    }
}
