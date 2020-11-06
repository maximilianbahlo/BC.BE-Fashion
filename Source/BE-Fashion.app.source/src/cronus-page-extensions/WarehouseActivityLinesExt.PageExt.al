/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079225 "Warehouse Activity Lines Ext" extends "Warehouse Activity Lines"
{
    layout
    {
        addafter("Item No.")
        {
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
        }

        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; "Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; "Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("EAN-Code"; "EAN-Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Whse. Document Line No.")
        {
            field("Create from user"; "Create from user")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creating user.';
                Editable = false;
                Visible = false;
            }
            field("Create Date"; "Create Date")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation date.';
                Editable = false;
                Visible = false;
            }
            field("Create Time"; "Create Time")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the creation time.';
                Editable = false;
                Visible = false;
            }
        }
    }
}
