/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407900 "Sales Lines Ext" extends "Sales Lines"
{
    layout
    {
        addafter(Description)
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
        }
    }
}
