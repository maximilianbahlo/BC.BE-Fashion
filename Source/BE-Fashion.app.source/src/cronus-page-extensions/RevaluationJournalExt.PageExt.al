/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407892 "Revaluation Journal Ext" extends "Revaluation Journal"
{
    layout
    {
        addafter(Description)
        {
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
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
        }
    }
}
