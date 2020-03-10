page 5079254 "Price Management Detail Lines"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Price Management Detail Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Price Management Detail Line";

    layout
    {
        area(content)
        {
            repeater(Control5079240)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Reduction Date"; "Reduction Date")
                {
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
                field("Size Code"; "Size Code")
                {
                }
                field("Colour Code"; "Colour Code")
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
                field("Reduction Method"; "Reduction Method")
                {
                    Visible = false;
                }
                field(Value; Value)
                {
                    Visible = false;
                }
                field("Change Gross Sales Prices"; "Change Gross Sales Prices")
                {
                    Visible = false;
                }
                field("Change Sales Price Table"; "Change Sales Price Table")
                {
                    Visible = false;
                }
                field("Change Item Cards"; "Change Item Cards")
                {
                    Visible = false;
                }
                field("Change Label Prices"; "Change Label Prices")
                {
                    Visible = false;
                }
                field("Inventory Sales Value Price"; "Inventory Sales Value Price")
                {
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                }
                field("Curr. Gross Sales Price (LCY)"; "Curr. Gross Sales Price (LCY)")
                {
                }
                field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
                {
                }
                field("New Label Price (LCY)"; "New Label Price (LCY)")
                {
                }
                field(Quantity; Quantity)
                {
                    Visible = false;
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                    Visible = false;
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                    Visible = false;
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                    Visible = false;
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
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

