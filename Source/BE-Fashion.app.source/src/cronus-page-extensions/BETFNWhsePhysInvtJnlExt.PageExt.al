/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079239 "BET FN Whse Phys Invt Jnl Ext" extends "Whse. Phys. Invt. Journal"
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
        }

        addafter("Variant Code")
        {
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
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
        }
    }
}
