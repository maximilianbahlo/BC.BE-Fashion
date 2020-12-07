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
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }
    }
}
