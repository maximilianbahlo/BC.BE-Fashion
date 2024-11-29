/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407689 "BET FN Bin List Ext" extends "Bin List"
{
    layout
    {
        addafter(Description)
        {
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 1"; Rec."BET FN Bin Level 1")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 2"; Rec."BET FN Bin Level 2")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 3"; Rec."BET FN Bin Level 3")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 4"; Rec."BET FN Bin Level 4")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 5"; Rec."BET FN Bin Level 5")
            {
                ApplicationArea = All;
            }
            field("BET FN Bin Level 6"; Rec."BET FN Bin Level 6")
            {
                ApplicationArea = All;
            }
        }
        addlast(Control1)
        {
            field("BET FN Last Physical Invt Date"; Rec."BET FN Last Physical Invt Date")
            {
                ApplicationArea = All;
            }
            field("BET FN Last Physical Invt User"; Rec."BET FN Last Physical Invt User")
            {
                ApplicationArea = All;
            }
            field("BET FN Last Physical Invt Time"; Rec."BET FN Last Physical Invt Time")
            {
                ApplicationArea = All;
            }
        }
    }
}
