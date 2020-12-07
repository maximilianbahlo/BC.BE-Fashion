/// <summary>
/// [planning]
/// Modules: 
/// </summary>
pageextension 5407727 "BET FN Planning Worksheet Ext" extends "Planning Worksheet"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
            }
        }
    }
}
