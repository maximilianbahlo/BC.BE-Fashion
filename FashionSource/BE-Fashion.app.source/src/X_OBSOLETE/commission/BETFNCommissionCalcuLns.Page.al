/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232635 "BET FN Commission Calcu Lns"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#36047. Pending removal - moved to separate app (will be removed in 31.0)';
    ObsoleteTag = '29.0';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Commission Calculation Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Commission Calcu Ln";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                }
                field("Commission %"; Rec."Commission %")
                {
                }
                field("Commission Code"; Rec."Commission Code")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                }
                field("Commission (Document)"; Rec."Commission (Document)")
                {
                }
                field("Commission (LCY)"; Rec."Commission (LCY)")
                {
                }
                field("Commission (Agent)"; Rec."Commission (Agent)")
                {
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                }
                field("Commission Allowed"; Rec."Commission Allowed")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Currency Factor (Agent)"; Rec."Currency Factor (Agent)")
                {
                }
                field("Currency Factor (Document)"; Rec."Currency Factor (Document)")
                {
                }
                field("Source Doc. Posting Date"; Rec."Source Doc. Posting Date")
                {
                }
                field("Sales Person"; Rec."Sales Person")
                {
                }
                field("Order No."; Rec."Order No.")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Order Season"; Rec."Order Season")
                {
                }
                field("Commission Entry No."; Rec."Commission Entry No.")
                {
                }
                field("Paid on"; Rec."Paid on")
                {
                }
                field(Paid; Rec.Paid)
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field("No Commission % found"; Rec."No Commission % found")
                {
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

