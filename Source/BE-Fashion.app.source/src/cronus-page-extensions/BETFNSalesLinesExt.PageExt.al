/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407900 "BET FN Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter(Description)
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
