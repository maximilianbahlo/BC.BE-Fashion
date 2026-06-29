namespace BeTerna.Fashion.Foundation;

using Microsoft.Inventory.Transfer;

/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079336 "Pstd Direct Trans Card" extends "Posted Direct Transfer"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Source Type2"; Rec."BET FN Source Type2")
            {
                ApplicationArea = All;
            }
            field("BET FN Source No"; Rec."BET FN Source No")
            {
                ApplicationArea = All;

                trigger OnDrillDown()
                var
                    BETFNTransferHeaderFunctions: Codeunit "BET FN Transfer Header Funcs";
                begin
                    BETFNTransferHeaderFunctions.DrillDownSourceNo(Rec."BET FN Source No", Rec."BET FN Source Type2");
                end;
            }
        }
    }
}
