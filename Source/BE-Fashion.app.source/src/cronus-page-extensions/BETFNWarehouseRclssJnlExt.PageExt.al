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
            field("BET FN Entry Type"; Rec."Entry Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Entry Type.';
            }
        }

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
        }

        addafter(Description)
        {
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code.';
            }
        }
    }
}
