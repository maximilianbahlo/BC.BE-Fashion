/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407892 "BET FN Revaluation Journal Ext" extends "Revaluation Journal"
{
    layout
    {
        addafter(Description)
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
            }
        }

        addafter("Gen. Bus. Posting Group")
        {
            field("BET FN Inventory Posting Group"; Rec."Inventory Posting Group")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Inventory Posting Group.';
                Visible = false;
            }
        }
    }
}
