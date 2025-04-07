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
            }
        }

        addafter(Description)
        {
            field("BET FN Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Variant Code.';
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code.';
            }
        }
    }
}
