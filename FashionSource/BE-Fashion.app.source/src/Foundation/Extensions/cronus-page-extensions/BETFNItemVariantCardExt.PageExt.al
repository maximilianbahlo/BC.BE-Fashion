pageextension 5079274 "BET FN Item Variant Card Ext" extends "Item Variant Card"
{
    layout
    {
        addafter("Description 2")
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Sequence Size"; Rec."BET FN Sequence Size")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Inventory"; Rec."BET FN Inventory")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Gross Weight"; Rec."BET FN Gross Weight")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Net Weight"; Rec."BET FN Net Weight")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Tara Weight"; Rec."BET FN Tara Weight")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}