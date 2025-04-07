/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407863 "BET FN Pstd Whse Shpt Lns Ext" extends "Posted Whse. Shipment Lines"
{
    layout
    {
        addafter("Variant Code")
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
    }
}
