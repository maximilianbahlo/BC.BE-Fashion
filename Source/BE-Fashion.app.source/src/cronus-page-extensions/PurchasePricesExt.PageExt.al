/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407880 "Purchase Prices Ext" extends "Purchase Prices"
{
    layout
    {
        addafter("Ending Date")
        {
            field("Colour Code"; "Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("Colour Desription"; "Colour Desription")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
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
