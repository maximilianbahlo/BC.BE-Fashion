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
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("Old Gross Sales Price (LCY)"; Rec."Old Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Old Gross Sales Price (LCY).';
                }
                field("First Reduction"; Rec."First Reduction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Reduction.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Reduction Level"; Rec."Reduction Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Level.';
                }
            }
        }
    }

    actions
    {
    }
}

