/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407706 "BET FN Inventory Setup Ext" extends "Inventory Setup"
{
    layout
    {
        addlast(General)
        {
            field("BET FN Logo Position On Docs"; Rec."BET FN Logo Position On Docs")
            {
                ApplicationArea = All;
            }
            field("BET FN Use Of Master Data"; Rec."BET FN Use Of Master Data")
            {
                ApplicationArea = All;
            }
        }
        addafter("Package Nos.")
        {
            field("BET FN Default Lot Nos."; Rec."BET FN Default Lot Nos.")
            {
                ApplicationArea = All;
            }
        }
    }
}
