/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5232634 "BET FN Commission Entries"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the Entry No.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the Document Line No.';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the Amount Including VAT.';
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ToolTip = 'Specifies the Amount (LCY).';
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                    ToolTip = 'Specifies the Amount Including VAT (LCY).';
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ToolTip = 'Specifies the Discount Amount.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the Posting Date.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ToolTip = 'Specifies the Manual Commission.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    ToolTip = 'Specifies the Currency Code (Document).';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field("Sell-To Customer No."; Rec."Sell-To Customer No.")
                {
                    ToolTip = 'Specifies the Sell-To Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                }
                field("Source Order Date"; Rec."Source Order Date")
                {
                    ToolTip = 'Specifies the Source Order Date.';
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ToolTip = 'Specifies the Original Commission %.';
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ToolTip = 'Specifies the Original Commission Code.';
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
                field("Created by"; Rec."Created by")
                {
                    ToolTip = 'Specifies the creation user.';
                }
                field("Creating Date"; Rec."Creating Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Commission captured"; Rec."Commission captured")
                {
                    ToolTip = 'Specifies the captured Commission.';
                }
                field("Commission Calculation No."; Rec."Commission Calculation No.")
                {
                    ToolTip = 'Specifies the Commission Calculation No.';
                }
                field("Com. Calculation Line No."; Rec."Com. Calculation Line No.")
                {
                    ToolTip = 'Specifies the Commission Calculation Line No.';
                }
            }
        }
    }

    actions
    {
    }
}

