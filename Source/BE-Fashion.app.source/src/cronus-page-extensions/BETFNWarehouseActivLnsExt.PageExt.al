/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079225 "BET FN Warehouse Activ Lns Ext" extends "Warehouse Activity Lines"
{
    layout
    {
        addafter("Item No.")
        {
            field("BET FN Item No 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Whse. Document Line No.")
        {
            field("BET FN Create From User"; Rec."BET FN Create From User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Create Date"; Rec."BET FN Create Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
            field("BET FN Create Time"; Rec."BET FN Create Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation time.';
                Editable = false;
                Visible = false;
            }
        }
    }
}
