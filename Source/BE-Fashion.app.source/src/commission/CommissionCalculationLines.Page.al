page 5232635 "Commission Calculation Lines"
{
    Caption = 'Commission Calculation Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Commission Calculation Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                }
                field(Amount; Amount)
                {
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                }
                field("Amount Including VAT (LCY)"; "Amount Including VAT (LCY)")
                {
                }
                field("Discount Amount"; "Discount Amount")
                {
                }
                field("Commission %"; "Commission %")
                {
                }
                field("Commission Code"; "Commission Code")
                {
                }
                field("Manual Commission"; "Manual Commission")
                {
                }
                field("Commission (Document)"; "Commission (Document)")
                {
                }
                field("Commission (LCY)"; "Commission (LCY)")
                {
                }
                field("Commission (Agent)"; "Commission (Agent)")
                {
                }
                field("Original Commission %"; "Original Commission %")
                {
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                }
                field("Commission Allowed"; "Commission Allowed")
                {
                }
                field(Description; Description)
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Source Document Type"; "Source Document Type")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                }
                field("Currency Factor (Agent)"; "Currency Factor (Agent)")
                {
                }
                field("Currency Factor (Document)"; "Currency Factor (Document)")
                {
                }
                field("Source Doc. Posting Date"; "Source Doc. Posting Date")
                {
                }
                field("Sales Person"; "Sales Person")
                {
                }
                field("Order No."; "Order No.")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field(Quantity; Quantity)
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
                field("Order Season"; "Order Season")
                {
                }
                field("Commission Entry No."; "Commission Entry No.")
                {
                }
                field("Paid on"; "Paid on")
                {
                }
                field(Paid; Paid)
                {
                }
                field("Agent No."; "Agent No.")
                {
                }
                field("No Commission % found"; "No Commission % found")
                {
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

