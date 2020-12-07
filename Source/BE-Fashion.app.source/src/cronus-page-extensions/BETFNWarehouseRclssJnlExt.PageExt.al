/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079241 "BET FN Warehouse Rclss Jnl Ext" extends "Whse. Reclassification Journal"
{
    layout
    {
        addfirst(Control1)
        {
            field("Entry Type"; "Entry Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Entry Type.';
            }
        }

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
        }

        addafter(Description)
        {
            field("Location Code"; "Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
        }
    }
}
