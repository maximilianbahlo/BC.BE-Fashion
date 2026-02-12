/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407874 "BET FN Purchase Lines Ext" extends "Purchase Lines"
{
    layout
    {
        addafter("Line Amount")
        {
            field("BET FN Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Amount Including VAT.';
            }
        }

        addafter("No.")
        {
            field("BET FN No 2"; Rec."BET FN No 2")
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
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Item Category Code"; Rec."Item Category Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item Category Code.';
            }
            field("BET FN Brand"; Rec."BET FN Brand")
            {
                ApplicationArea = All;
            }
            field("BET FN Vendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Vendor Item No.';
            }

        }
    }
}
