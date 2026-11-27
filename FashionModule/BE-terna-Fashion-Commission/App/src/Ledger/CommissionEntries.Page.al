namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595072 CommissionEntries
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
    SourceTable = CommissionEntry;
    SourceTableView = order(descending);
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                }
                field(Amount; Rec.Amount)
                {
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Commission %"; Rec."Commission Rate")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                }
                field("Commission Code"; Rec."Commission Code")
                {
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                }
                field("Agent No."; Rec."Agent No.")
                {
                }
                field("Sell-To Customer No."; Rec."Sell-To Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Source Document No."; Rec."Source Document No.")
                {
                }
                field("Source Order Date"; Rec."Source Order Date")
                {
                }
                field("Original Commission %"; Rec."Original Commission Rate")
                {
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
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
                field("Created by"; Rec."Created by")
                {
                }
                field("Creating Date"; Rec."Creating Date")
                {
                }
                field("Commission captured"; Rec."Commission captured")
                {
                }
                field("Commission Calculation No."; Rec."Commission Calculation No.")
                {
                }
                field("Com. Calculation Line No."; Rec."Com. Calculation Line No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

