/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407688 "BET FN Bin Content List Ext" extends "Bin Contents List"
{
    layout
    {
        addafter("Zone Code")
        {
            field("BET FN Zone Description"; Rec."BET FN Zone Description")
            {
                ApplicationArea = All;
            }
        }
        addafter("Bin Code")
        {
            field("BET FN Bin Description"; Rec."BET FN Bin Description")
            {
                ApplicationArea = All;
            }
        }
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Description"; Rec."BET FN Item Description")
            {
                ApplicationArea = All;
            }
        }
        addafter("Variant Code")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN First EAN"; Rec."BET FN First EAN")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Category Code"; Rec."BET FN Item Category Code")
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
            field("BET FN Registering Date"; Rec."BET FN Registering Date")
            {
                ApplicationArea = All;
            }
        }
    }

}
