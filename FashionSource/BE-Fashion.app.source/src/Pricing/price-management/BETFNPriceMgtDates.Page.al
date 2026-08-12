/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232627 "BET FN Price Mgt Dates"
{
    AccessByPermission = tabledata "BET FN Price Mgt Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Management Dates';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Date";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Reduction Date"; Rec."Reduction Date")
                {
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                }
                field("Old Gross Sales Price (LCY)"; Rec."Old Gross Sales Price (LCY)")
                {
                }
                field("First Reduction"; Rec."First Reduction")
                {
                }
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Reduction Level"; Rec."Reduction Level")
                {
                }
            }
        }
    }

    actions
    {
    }
}

