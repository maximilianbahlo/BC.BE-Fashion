/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407820 "BET FN Pstd SalesShpt Subp Ext" extends "Posted Sales Shpt. Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter(Description)
        {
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
        }

        addafter(Correction)
        {
            field("BET FN Amount LCY"; Rec."BET FN Amount LCY")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Amount"; Rec."BET FN Amount")
            {
                ApplicationArea = All;
            }
        }
    }
}
