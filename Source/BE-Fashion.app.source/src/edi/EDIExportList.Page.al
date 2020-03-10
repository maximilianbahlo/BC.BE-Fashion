page 5407769 "EDI Export List"
{
    Caption = 'EDI Export List';
    CardPageID = "EDI Export";
    Editable = false;
    PageType = List;
    SourceTable = "EDI Export Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("OUT INVRPT Document Type"; "OUT INVRPT Document Type")
                {
                }
                field("Inventory Location Code"; "Inventory Location Code")
                {
                }
                field("OUT INVRPT Document No."; "OUT INVRPT Document No.")
                {
                }
                field("Transfer from Location Code"; "Transfer from Location Code")
                {
                }
                field("Transfer To Location Code"; "Transfer To Location Code")
                {
                }
                field("OUT INVRPT Type"; "OUT INVRPT Type")
                {
                }
                field("Posting Date From"; "Posting Date From")
                {
                }
                field("Posting Date To"; "Posting Date To")
                {
                }
                field("EDI Export Entry Created"; "EDI Export Entry Created")
                {
                }
            }
        }
    }

    actions
    {
    }
}

