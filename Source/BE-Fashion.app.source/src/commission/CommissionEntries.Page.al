page 5232634 "Commission Entries"
{
    Caption = 'Commission Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = false;
    PageType = List;
    SourceTable = "Commission Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Line No."; "Document Line No.")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                }
                field("Amount Including VAT (LCY)"; "Amount Including VAT (LCY)")
                {
                }
                field("Discount Amount"; "Discount Amount")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Commission %"; "Commission %")
                {
                }
                field("Manual Commission"; "Manual Commission")
                {
                }
                field("Commission Code"; "Commission Code")
                {
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                }
                field("Agent No."; "Agent No.")
                {
                }
                field("Sell-To Customer No."; "Sell-To Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Source Order Date"; "Source Order Date")
                {
                }
                field("Original Commission %"; "Original Commission %")
                {
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Created by"; "Created by")
                {
                }
                field("Creating Date"; "Creating Date")
                {
                }
                field("Commission captured"; "Commission captured")
                {
                }
                field("Commission Calculation No."; "Commission Calculation No.")
                {
                }
                field("Com. Calculation Line No."; "Com. Calculation Line No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

