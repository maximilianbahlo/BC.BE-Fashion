/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232624 "BET FN Price Mgt Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Management Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Preparing Date"; Rec."Preparing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Preparing Date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Equation Location Code"; Rec."Equation Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Equation Location Code.';
                }
                field("Item Ledger Entry Type"; Rec."Item Ledger Entry Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry Type.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the current Gross Sales Price (LCY).';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remaining Quantity.';
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the new inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                }
            }
        }
    }

    actions
    {
    }
}

