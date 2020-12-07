/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
page 5232626 "BET FN Posted Pr Mgt Dtl Lns"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Price Management Detail Lines';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Posted Price Mgt Dtl Ln";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("Posting Date"; "Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Visible = false;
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
                field("Inventory Sales Value Price"; "Inventory Sales Value Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Sales Value Price.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Inventory Sales Value"; "Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the inventory.';
                }
                field("New Inventory Sales Value"; "New Inventory Sales Value")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the sales value of the new inventory.';
                }
                field("Reduction Amount"; "Reduction Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reduction Amount.';
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Label Price (LCY).';
                }
                field("New Label Price (LCY)"; "New Label Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Label Price (LCY).';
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
    }

    actions
    {
        area(processing)
        {
            action(AssignedPriceManagementEntries)
            {
                ApplicationArea = All;
                Caption = 'Price Management Entries';
                Tooltip = 'Price Management Entries';
                Image = EntriesList;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Price Mgt Entries";
                RunPageLink = "Document No." = FIELD("Document No."),
                              "Variant Code" = FIELD("Variant Code");
            }
        }
    }
}

