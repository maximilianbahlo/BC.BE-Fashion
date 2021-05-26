/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407701 "BET FN Firm Plnd Prod Ord Ext" extends "Firm Planned Prod. Order Lines"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
        }
    }
}
