/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407811 "BET FN Pstd Ret Shpt Subp Ext" extends "Posted Return Shipment Subform"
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

        addafter("Return Reason Code")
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
