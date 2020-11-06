/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407890 "Released Prod. Order Lines Ext" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter("Description 2")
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
