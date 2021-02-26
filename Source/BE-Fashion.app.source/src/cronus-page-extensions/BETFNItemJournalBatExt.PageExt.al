/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407711 "BET FN Item Journal Bat Ext" extends "Item Journal Batches"
{
    layout
    {
        addafter("Reason Code")
        {
            field("Stockout Warning"; Rec."BET FN Stockout Warning")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Stockout Warning is active.';
            }
            field("Location Code"; Rec."BET FN Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
            field("Posting Date"; Rec."BET FN Posting Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Posting Date.';
            }
            field("Inventory To Date"; Rec."BET FN Inventory To Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the "Inventory To Date".';
            }
            field("Document No."; Rec."BET FN Document No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Document No.';
            }
        }
    }
}
