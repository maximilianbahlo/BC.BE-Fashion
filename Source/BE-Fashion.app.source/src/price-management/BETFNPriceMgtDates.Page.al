/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232627 "BET FN Price Mgt Dates"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Management Dates';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Date";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ToolTip = 'Specifies the Reduction Date.';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("Old Gross Sales Price (LCY)"; Rec."Old Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the Old Gross Sales Price (LCY).';
                }
                field("First Reduction"; Rec."First Reduction")
                {
                    ToolTip = 'Specifies the First Reduction.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Reduction Level"; Rec."Reduction Level")
                {
                    ToolTip = 'Specifies the Reduction Level.';
                }
            }
        }
    }

    actions
    {
    }
}

