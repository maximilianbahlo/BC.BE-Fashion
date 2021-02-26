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
            field("No. 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the No. 2.';
            }
        }

        addafter(Description)
        {
            field("Variant Code"; Rec."Variant Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Variant Code.';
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
            field("Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
        }
    }
}
