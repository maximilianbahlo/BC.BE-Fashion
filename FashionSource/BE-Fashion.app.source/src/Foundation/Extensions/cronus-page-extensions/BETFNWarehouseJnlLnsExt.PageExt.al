/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079229 "BET FN Warehouse Jnl Lns Ext" extends "Warehouse Journal Lines"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN GTIN"; Rec."BET FN GTIN")
            {
                ApplicationArea = All;
            }
        }
    }
}
