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
            field("Item No. 2"; "BET FN Item No 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; "BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; "BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter(Cubage)
        {
            field("Create from user"; "BET FN Create From User")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Editable = false;
                Visible = false;
            }
            field("Create Date"; "BET FN Create Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
            field("Create Time"; "BET FN Create Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
        }
    }
}
