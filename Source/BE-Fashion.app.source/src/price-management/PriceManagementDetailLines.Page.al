/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5079254 "Price Management Detail Lines"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    UsageCategory = Administration;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                }
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                }
                field("Reduction Date"; "Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Date.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Size Code"; "Size Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Code.';
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Serial No.';
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot No.';
                    Visible = false;
                }
                field("Expected Quantity"; "Expected Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Quantity.';
                }
                field("Exp. Inventory Sales Value"; "Exp. Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value for the expected inventory.';
                }
                field("Exp. New Inventory Sales Value"; "Exp. New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value for the expected new inventory .';
                }
                field("Exp. Reduction Amount"; "Exp. Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the expected reduction amount.';
                }
                field("Reduction Method"; "Reduction Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Method.';
                    Visible = false;
                }
                field(Value; Value)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value.';
                    Visible = false;
                }
                field("Change Gross Sales Prices"; "Change Gross Sales Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Gross Sales Prices will be changed.';
                    Visible = false;
                }
                field("Change Sales Price Table"; "Change Sales Price Table")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the sales price in the sales price table will be changed.';
                    Visible = false;
                }
                field("Change Item Cards"; "Change Item Cards")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the sales price on the item will be changed.';
                    Visible = false;
                }
                field("Change Label Prices"; "Change Label Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the label prices will be changed.';
                    Visible = false;
                }
                field("Inventory Sales Value Price"; "Inventory Sales Value Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Sales Value Price.';
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                }
                field("Curr. Gross Sales Price (LCY)"; "Curr. Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the current Gross Sales Price (LCY).';
                }
                field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Gross Sales Price (LCY).';
                }
                field("New Label Price (LCY)"; "New Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Label Price (LCY).';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    Visible = false;
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the inventory.';
                    Visible = false;
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the new inventory.';
                    Visible = false;
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                    Visible = false;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                    Visible = false;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                    Visible = false;
                }
                field("Customer Price Group"; "Customer Price Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Price Group.';
                    Enabled = false;
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

