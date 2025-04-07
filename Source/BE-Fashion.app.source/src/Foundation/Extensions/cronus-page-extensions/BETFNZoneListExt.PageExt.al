/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079244 "BET FN Zone List Ext" extends "Zone List"
{
    layout
    {
        addafter("Special Equipment Code")
        {
            field("BET FN Fixed"; Rec."BET FN Fixed")
            {
                ApplicationArea = All;
            }
            field("BET FN Picking Zone"; Rec."BET FN Picking Zone")
            {
                ApplicationArea = All;
            }
            field("BET FN Reserve Zone"; Rec."BET FN Reserve Zone")
            {
                ApplicationArea = All;
            }
            field("BET FN Short Name"; Rec."BET FN Short Name")
            {
                ApplicationArea = All;
            }
        }

        addafter("Zone Ranking")
        {
            field("BET FN Replenish"; Rec."BET FN Replenish")
            {
                ApplicationArea = All;
            }
            field("BET FN Replenish From Location"; Rec."BET FN Replenish From Location")
            {
                ApplicationArea = All;
            }
            field("BET FN Replenish From Zone"; Rec."BET FN Replenish From Zone")
            {
                ApplicationArea = All;
            }
            field("BET FN 2MP Target Zone"; Rec."BET FN 2MP Target Zone")
            {
                ApplicationArea = All;
            }
        }
    }
}
