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
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
        }
    }
}
