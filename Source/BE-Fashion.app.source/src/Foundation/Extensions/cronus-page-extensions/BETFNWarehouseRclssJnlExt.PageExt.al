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
                ToolTip = 'Specifies the Entry Type.';
            }
        }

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
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
        }

        addafter(Description)
        {
            field("BET FN Location Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Location Code.';
            }
        }
    }
}
