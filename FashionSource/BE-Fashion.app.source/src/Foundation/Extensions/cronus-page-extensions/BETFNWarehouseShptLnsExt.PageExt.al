/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079242 "BET FN Warehouse Shpt Lns Ext" extends "Whse. Shipment Lines"
{
    layout
    {
        movefirst(Control1; "No.")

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
