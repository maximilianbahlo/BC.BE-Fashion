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
                ToolTip = 'Specifies the Item No. 2.';
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN EAN"; Rec."BET FN EAN")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN.';
            }
        }
    }
}
