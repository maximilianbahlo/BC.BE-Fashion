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
            field("BET FN Stockout Warning"; Rec."BET FN Stockout Warning")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Stockout Warning is active.';
            }
            field("BET FN Location Code"; Rec."BET FN Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code.';
            }
            field("BET FN Posting Date"; Rec."BET FN Posting Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Posting Date.';
            }
            field("BET FN Inventory To Date"; Rec."BET FN Inventory To Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the "Inventory To Date".';
            }
            field("BET FN Document No"; Rec."BET FN Document No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Document No.';
            }
        }
    }
}
