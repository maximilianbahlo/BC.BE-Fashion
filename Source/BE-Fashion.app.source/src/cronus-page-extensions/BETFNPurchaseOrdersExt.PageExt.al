/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407879 "BET FN Purchase Orders Ext" extends "Purchase Orders"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Description)
        {
            field("BET FN Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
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
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
        }
    }
}
