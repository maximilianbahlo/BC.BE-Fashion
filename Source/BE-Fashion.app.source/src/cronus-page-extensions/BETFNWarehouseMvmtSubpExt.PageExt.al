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
                ToolTip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
        }

        addafter(Cubage)
        {
            field("BET FN Create From User"; Rec."BET FN Create From User")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creating user.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Create Date"; Rec."BET FN Create Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the creation date.';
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
