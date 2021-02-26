/// <summary>
/// [planning]
/// Modules: 
/// </summary>
pageextension 5407727 "BET FN Planning Worksheet Ext" extends "Planning Worksheet"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Caption = 'Colour';
                ToolTip = 'Specifies the Colour.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Caption = 'Size Run';
                ToolTip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Caption = 'Size';
                ToolTip = 'Specifies the Size.';
            }
        }
    }
}
