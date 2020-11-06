/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232635 "Commission Calculation Lines"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Document).';
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Amount Including VAT (LCY)"; "Amount Including VAT (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT (LCY).';
                }
                field("Discount Amount"; "Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount.';
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Manual Commission"; "Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Commission (Document)"; "Commission (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Document).';
                }
                field("Commission (LCY)"; "Commission (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (LCY).';
                }
                field("Commission (Agent)"; "Commission (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Agent).';
                }
                field("Original Commission %"; "Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                }
                field("Commission Allowed"; "Commission Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Allowed.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Source Document Type"; "Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Line No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Currency Factor (Agent)"; "Currency Factor (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Agent).';
                }
                field("Currency Factor (Document)"; "Currency Factor (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Document).';
                }
                field("Source Doc. Posting Date"; "Source Doc. Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Doc. Posting Date.';
                }
                field("Sales Person"; "Sales Person")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Person.';
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Order Season"; "Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Commission Entry No."; "Commission Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Entry No.';
                }
                field("Paid on"; "Paid on")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the payment date.';
                }
                field(Paid; Paid)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the commission was paid.';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("No Commission % found"; "No Commission % found")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Commission % found.';
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document Type.';
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document No.';
                }
            }
        }
    }

    actions
    {
    }
}

