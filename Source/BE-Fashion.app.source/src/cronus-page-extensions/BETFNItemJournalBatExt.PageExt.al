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
                ObsoleteState = Pending;
                ObsoleteReason = '#34747 Feature is not used in projects and therefore not longer maintained.';
                ObsoleteTag = '25.1';
                ApplicationArea = All;
            }
            field("BET FN Location Code"; Rec."BET FN Location Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Posting Date"; Rec."BET FN Posting Date")
            {
                ApplicationArea = All;
            }
            field("BET FN Inventory To Date"; Rec."BET FN Inventory To Date")
            {
                ApplicationArea = All;
            }
            field("BET FN Document No"; Rec."BET FN Document No")
            {
                ApplicationArea = All;
            }
        }
    }
}
