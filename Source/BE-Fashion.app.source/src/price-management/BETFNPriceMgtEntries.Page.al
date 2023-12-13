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
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Preparing Date"; Rec."Preparing Date")
                {
                    ToolTip = 'Specifies the Preparing Date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Equation Location Code"; Rec."Equation Location Code")
                {
                    ToolTip = 'Specifies the Equation Location Code.';
                }
                field("Item Ledger Entry Type"; Rec."Item Ledger Entry Type")
                {
                    ToolTip = 'Specifies the Item Ledger Entry Type.';
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ToolTip = 'Specifies the Item Ledger Entry No.';
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the current Gross Sales Price (LCY).';
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field(PriceCorrection; Rec."Price Correction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if entry have price correction.';
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    ToolTip = 'Specifies the Remaining Quantity.';
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                    ToolTip = 'Specifies the sales value of the new inventory.';
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                    ToolTip = 'Specifies the Reduction Amount.';
                }
            }
        }
    }

    actions
    {
    }
}

