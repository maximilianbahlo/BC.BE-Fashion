namespace BeTerna.Fashion.Foundation;

using Microsoft.Inventory.Transfer;

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079337 "Pstd Direct Trans List" extends "Posted Direct Transfers"
{
    layout
    {
        addlast(Control1)
        {
            field("BET FN Source Type2"; Rec."BET FN Source Type2")
            {
                ApplicationArea = All;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;
            }
        }
    }
}
