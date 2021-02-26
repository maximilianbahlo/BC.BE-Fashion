/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407880 "BET FN Purchase Prices Ext" extends "Purchase Prices"
{
    layout
    {
        addafter("Ending Date")
        {
            field("Colour Code"; Rec."BET FN Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("Colour Desription"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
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
