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
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
        }
    }
}
