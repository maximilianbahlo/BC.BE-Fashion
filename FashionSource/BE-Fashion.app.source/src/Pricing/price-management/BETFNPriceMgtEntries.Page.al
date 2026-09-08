/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232624 "BET FN Price Mgt Entries"
{
    AccessByPermission = tabledata "BET FN Price Mgt Header" = r;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Management Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Price Mgt Entry";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Preparing Date"; Rec."Preparing Date")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Equation Location Code"; Rec."Equation Location Code")
                {
                }
                field("Item Ledger Entry Type"; Rec."Item Ledger Entry Type")
                {
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                }
                field("Curr. Gross Sales Price (LCY)"; Rec."Curr. Gross Sales Price (LCY)")
                {
                }
                field("New Gross Sales Price (LCY)"; Rec."New Gross Sales Price (LCY)")
                {
                }
                field(PriceCorrection; Rec."Price Correction")
                {
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                }
                field("New Inventory Sales Value"; Rec."New Inventory Sales Value")
                {
                }
                field("Reduction Amount"; Rec."Reduction Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

