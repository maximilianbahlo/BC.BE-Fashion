/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407890 "BET FN Rlsd Prod Ord Lns Ext" extends "Released Prod. Order Lines"
{
    layout
    {
        addafter("Description 2")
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
