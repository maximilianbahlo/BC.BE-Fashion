/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407730 "BET FN Posted Asm Ord Subp Ext" extends "Posted Assembly Order Subform"
{
    layout
    {
        addafter("No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Description 2")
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
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#38558: replaced by BET FN GTIN Code, swtich to the new field immediately';
                ObsoleteTag = '26.3';
                Visible = false;
            }
            field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
            {
                ApplicationArea = All;
            }
        }
    }
}
