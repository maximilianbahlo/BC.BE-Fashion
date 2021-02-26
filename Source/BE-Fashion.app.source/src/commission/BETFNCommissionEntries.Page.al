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
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Line No.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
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
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Document).';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Sell-To Customer No."; Rec."Sell-To Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-To Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                }
                field("Source Order Date"; Rec."Source Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Order Date.';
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
                field("Created by"; Rec."Created by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creation user.';
                }
                field("Creating Date"; Rec."Creating Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Commission captured"; Rec."Commission captured")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the captured Commission.';
                }
                field("Commission Calculation No."; Rec."Commission Calculation No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Calculation No.';
                }
                field("Com. Calculation Line No."; Rec."Com. Calculation Line No.")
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

