/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407871 "BET FN Production Journal Ext" extends "Production Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Editable = false;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Editable = false;
            }
        }
    }
}
