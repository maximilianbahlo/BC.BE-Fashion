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
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    ToolTip = 'Specifies the Currency Code (Document).';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ToolTip = 'Specifies the Amount (LCY).';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the Amount Including VAT.';
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                    ToolTip = 'Specifies the Amount Including VAT (LCY).';
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ToolTip = 'Specifies the Discount Amount.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission %.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ToolTip = 'Specifies the Manual Commission.';
                }
                field("Commission (Document)"; Rec."Commission (Document)")
                {
                    ToolTip = 'Specifies the Commission (Document).';
                }
                field("Commission (LCY)"; Rec."Commission (LCY)")
                {
                    ToolTip = 'Specifies the Commission (LCY).';
                }
                field("Commission (Agent)"; Rec."Commission (Agent)")
                {
                    ToolTip = 'Specifies the Commission (Agent).';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ToolTip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ToolTip = 'Specifies the Original Commission Code.';
                }
                field("Commission Allowed"; Rec."Commission Allowed")
                {
                    ToolTip = 'Specifies the Commission Allowed.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ToolTip = 'Specifies the Source Document Type.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    ToolTip = 'Specifies the Source Document Line No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                }
                field("Currency Factor (Agent)"; Rec."Currency Factor (Agent)")
                {
                    ToolTip = 'Specifies the Currency Factor (Agent).';
                }
                field("Currency Factor (Document)"; Rec."Currency Factor (Document)")
                {
                    ToolTip = 'Specifies the Currency Factor (Document).';
                }
                field("Source Doc. Posting Date"; Rec."Source Doc. Posting Date")
                {
                    ToolTip = 'Specifies the Source Doc. Posting Date.';
                }
                field("Sales Person"; Rec."Sales Person")
                {
                    ToolTip = 'Specifies the Sales Person.';
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Order Season"; Rec."Order Season")
                {
                    ToolTip = 'Specifies the Order Season.';
                }
                field("Commission Entry No."; Rec."Commission Entry No.")
                {
                    ToolTip = 'Specifies the Commission Entry No.';
                }
                field("Paid on"; Rec."Paid on")
                {
                    ToolTip = 'Specifies the payment date.';
                }
                field(Paid; Rec.Paid)
                {
                    ToolTip = 'Specifies if the commission was paid.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field("No Commission % found"; Rec."No Commission % found")
                {
                    ToolTip = 'Specifies the No Commission % found.';
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ToolTip = 'Specifies the Applies to Document Type.';
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                    ToolTip = 'Specifies the Applies to Document No.';
                }
            }
        }
    }

    actions
    {
    }
}

