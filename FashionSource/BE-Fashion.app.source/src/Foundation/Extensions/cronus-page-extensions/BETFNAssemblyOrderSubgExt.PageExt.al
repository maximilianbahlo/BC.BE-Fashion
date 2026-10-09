/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407685 "BET FN Assembly Order Subg Ext" extends "Assembly Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Description 2")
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
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }
    }
}
