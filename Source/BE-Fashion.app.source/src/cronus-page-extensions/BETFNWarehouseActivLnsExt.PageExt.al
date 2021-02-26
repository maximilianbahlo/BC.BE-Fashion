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
            field("Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Whse. Document Line No.")
        {
            field("Create from user"; Rec."BET FN Create From User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Editable = false;
                Visible = false;
            }
            field("Create Date"; Rec."BET FN Create Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
            field("Create Time"; Rec."BET FN Create Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation time.';
                Editable = false;
                Visible = false;
            }
        }
    }
}
