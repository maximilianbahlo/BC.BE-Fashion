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
            field("BET FN External Document No."; Rec."External Document No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the External Document No.';
            }
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("BET FN Payment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Code.';
            }
        }
    }
}
