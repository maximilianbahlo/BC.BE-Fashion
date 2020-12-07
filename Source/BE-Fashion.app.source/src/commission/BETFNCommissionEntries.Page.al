/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232634 "BET FN Commission Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Commission Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    MultipleNewLines = false;
    PageType = List;
    SourceTable = "BET FN Commission Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Line No."; "Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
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
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; "Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Document).';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Sell-To Customer No."; "Sell-To Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-To Customer No.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Source Document No."; "Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source Order Date"; "Source Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Order Date.';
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
                field("Created by"; "Created by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation user.';
                }
                field("Creating Date"; "Creating Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Commission captured"; "Commission captured")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the captured Commission.';
                }
                field("Commission Calculation No."; "Commission Calculation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Calculation No.';
                }
                field("Com. Calculation Line No."; "Com. Calculation Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Calculation Line No.';
                }
            }
        }
    }

    actions
    {
    }
}

