/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232635 "BET FN Commission Calcu Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Commission Calculation Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Commission Calcu Ln";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Document).';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT (LCY).';
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Commission (Document)"; Rec."Commission (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Document).';
                }
                field("Commission (LCY)"; Rec."Commission (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (LCY).';
                }
                field("Commission (Agent)"; Rec."Commission (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Agent).';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                }
                field("Commission Allowed"; Rec."Commission Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Allowed.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Line No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Currency Factor (Agent)"; Rec."Currency Factor (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Agent).';
                }
                field("Currency Factor (Document)"; Rec."Currency Factor (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Document).';
                }
                field("Source Doc. Posting Date"; Rec."Source Doc. Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Doc. Posting Date.';
                }
                field("Sales Person"; Rec."Sales Person")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Person.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Order Season"; Rec."Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Commission Entry No."; Rec."Commission Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Entry No.';
                }
                field("Paid on"; Rec."Paid on")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the payment date.';
                }
                field(Paid; Rec.Paid)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the commission was paid.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("No Commission % found"; Rec."No Commission % found")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Commission % found.';
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Applies to Document Type.';
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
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

