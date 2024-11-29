/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079232 "BET FN Warehouse Mvmt Subp Ext" extends "Warehouse Movement Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
            }
        }

        addafter("Variant Code")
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
            }
        }

        addafter(Cubage)
        {
            field("BET FN Create From User"; Rec."BET FN Create From User")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Create Date"; Rec."BET FN Create Date")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("BET FN Create Time"; Rec."BET FN Create Time")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
        }
    }
}
