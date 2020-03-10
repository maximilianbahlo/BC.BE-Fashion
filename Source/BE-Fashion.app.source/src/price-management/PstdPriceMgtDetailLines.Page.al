page 5232626 "Pstd. Price Mgt. Detail Lines"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Posted Price Management Detail Lines';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Pstd. Price Mgt. Detail Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                    Visible = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Item No."; "Item No.")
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
                field("Variant Code"; "Variant Code")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Visible = false;
                }
                field("Curr. Gross Sales Price (LCY)"; "Curr. Gross Sales Price (LCY)")
                {
                }
                field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
                {
                }
                field("Expected Quantity"; "Expected Quantity")
                {
                }
                field("Exp. Inventory Sales Value"; "Exp. Inventory Sales Value")
                {
                }
                field("Exp. New Inventory Sales Value"; "Exp. New Inventory Sales Value")
                {
                }
                field("Exp. Reduction Amount"; "Exp. Reduction Amount")
                {
                }
                field("Inventory Sales Value Price"; "Inventory Sales Value Price")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                }
                field("New Label Price (LCY)"; "New Label Price (LCY)")
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    Visible = false;
                }
                field(Season; Season)
                {
                    Visible = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    Enabled = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(AssignedPriceManagementEntries)
            {
                Caption = 'Price Management Entries';
                Image = EntriesList;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Price Management Entries";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Variant Code" = FIELD("Variant Code");
            }
        }
    }
}

