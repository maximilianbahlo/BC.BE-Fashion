page 5232624 "Price Management Entries"
{
    Caption = 'Price Management Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Price Management Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Preparing Date"; "Preparing Date")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Equation Location Code"; "Equation Location Code")
                {
                }
                field("Item Ledger Entry Type"; "Item Ledger Entry Type")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Curr. Gross Sales Price (LCY)"; "Curr. Gross Sales Price (LCY)")
                {
                }
                field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
                {
                }
                field("Remaining Quantity"; "Remaining Quantity")
                {
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

