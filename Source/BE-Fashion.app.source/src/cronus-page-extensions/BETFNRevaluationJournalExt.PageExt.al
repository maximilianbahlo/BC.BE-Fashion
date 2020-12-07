/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407892 "BET FN Revaluation Journal Ext" extends "Revaluation Journal"
{
    layout
    {
        addafter(Description)
        {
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
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
        }
    }
}
