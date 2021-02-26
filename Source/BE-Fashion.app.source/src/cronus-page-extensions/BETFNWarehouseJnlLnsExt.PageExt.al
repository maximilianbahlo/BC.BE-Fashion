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
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("Item Category Code"; Rec."BET FN Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field(EAN; Rec."BET FN EAN")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN.';
            }
        }
    }
}
