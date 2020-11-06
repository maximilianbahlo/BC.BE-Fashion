/// <summary>
/// [planning]
/// Modules: 
/// </summary>
pageextension 5407727 "Planning Worksheet Ext" extends "Planning Worksheet"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
            }
            field(Size; Size)
            {
                ApplicationArea = All;
            }
        }
    }
}
