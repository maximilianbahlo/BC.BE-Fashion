/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407680 "BET FN Assembly BOM Ext" extends "Assembly BOM"
{
    layout
    {
        addlast(Control1)
        {
            field("Parent Item No."; Rec."Parent Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Item No.';
                Editable = false;
            }
            field("Parent Item No. 2"; Rec."BET FN Parent Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Item No. 2.';
                Editable = false;
            }
            field("Parent Colour"; Rec."BET FN Parent Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Colour.';
            }
            field("Parent Size Run"; Rec."BET FN Parent Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Size Run.';
            }
            field("Parent Size"; Rec."BET FN Parent Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Size.';
            }
            field("Parent Variant Code"; Rec."BET FN Parent Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Parent Variant Code.';
            }
        }
    }
}
