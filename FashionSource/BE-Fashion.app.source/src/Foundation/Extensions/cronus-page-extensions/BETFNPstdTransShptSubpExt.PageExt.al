/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407823 "BET FN Pstd TransShpt Subp Ext" extends "Posted Transfer Shpt. Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter("Transfer-from Bin Code")
        {
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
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
