/// <summary>
/// Extends the Cronus page "Assembly BOM".
/// 
/// Modules: [cronus-page-extensions]
/// </summary>
pageextension 5407680 "BET FN Assembly BOM Ext" extends "Assembly BOM"
{
    layout
    {
        addafter("Quantity per")
        {
            field("BET FN Component Colour"; Rec."BET FN Component Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Colour.';
            }

            field("BET FN Component Size Run"; Rec."BET FN Component Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Size Run.';
            }

            field("BET FN Component Size"; Rec."BET FN Component Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Component Size.';
            }
        }

        addlast(Control1)
        {
            field("BET FN Parent Item No."; Rec."Parent Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Item No.';
                Editable = false;
            }
            field("BET FN Parent Item No 2"; Rec."BET FN Parent Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Item No. 2.';
                Editable = false;
            }
            field("BET FN Parent Colour"; Rec."BET FN Parent Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Colour.';
            }
            field("BET FN Parent Size Run"; Rec."BET FN Parent Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Size Run.';
            }
            field("BET FN Parent Size"; Rec."BET FN Parent Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Size.';
            }
            field("BET FN Parent Variant Code"; Rec."BET FN Parent Variant Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Parent Variant Code.';
            }
        }
    }
}
