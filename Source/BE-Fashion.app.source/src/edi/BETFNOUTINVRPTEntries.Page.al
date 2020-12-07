/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407772 "BET FN OUT INVRPT Entries"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT INVRPT Entries';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Export Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("OUT Document No."; "OUT Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT Document No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Transfer-from Code"; "Transfer-from Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-from Code.';
                }
                field("Transfer-to Code"; "Transfer-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-to Code.';
                }
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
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
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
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
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Type.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field(Division; Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Main Waregroup"; "Main Waregroup")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Main Waregroup.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("EDI Export Document Created"; "EDI Export Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Document Created.';
                }
                field("EDI Export Document No."; "EDI Export Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Export Document No.';
                }
                field("OUT Document Created"; "OUT Document Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is created.';
                }
                field("OUT Document Creation Date"; "OUT Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT-Document Creation Date.';
                }
                field("OUT Document Exported"; "OUT Document Exported")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if OUT-Document is exported.';
                }
                field("OUT INVRPT Type"; "OUT INVRPT Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Type.';
                }
                field("OUT INVRPT Document Type"; "OUT INVRPT Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the OUT INVRPT Document Type.';
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                }
                field("Value Entry No."; "Value Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value Entry No.';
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

