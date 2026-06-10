/// <summary>
/// [cronus-page-extensions]
/// Modules: [price-calculation]
/// </summary>
pageextension 5079258 "BET FN Purch Pr List Lns Ext" extends "Purchase Price List Lines"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour Code"; Rec."BET FN Colour Code")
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

        addafter("Asset No.")
        {
            field("BET FN Item No. 2"; Rec."BET FN Item No. 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
