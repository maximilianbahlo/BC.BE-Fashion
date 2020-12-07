/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407726 "BET FN Plnd Prod Ord Lns Ext" extends "Planned Prod. Order Lines"
{
    layout
    {
        addafter("Description 2")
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
