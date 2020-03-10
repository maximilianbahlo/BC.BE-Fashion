page 5407772 "OUT INVRPT Entries"
{
    Caption = 'OUT INVRPT Entries';
    Editable = false;
    PageType = List;
    SourceTable = "EDI Export Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("OUT Document No."; "OUT Document No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Transfer-from Code"; "Transfer-from Code")
                {
                }
                field("Transfer-to Code"; "Transfer-to Code")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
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
                field(EAN; EAN)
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
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field(Division; Division)
                {
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("EDI Export Document Created"; "EDI Export Document Created")
                {
                }
                field("EDI Export Document No."; "EDI Export Document No.")
                {
                }
                field("OUT Document Created"; "OUT Document Created")
                {
                }
                field("OUT Document Creation Date"; "OUT Document Creation Date")
                {
                }
                field("OUT Document Exported"; "OUT Document Exported")
                {
                }
                field("OUT INVRPT Type"; "OUT INVRPT Type")
                {
                }
                field("OUT INVRPT Document Type"; "OUT INVRPT Document Type")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Value Entry No."; "Value Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        SetRange("EDI Export Entry Type", "EDI Export Entry Type"::"OUT INVRPT");
        FilterGroup(0);
    end;
}

