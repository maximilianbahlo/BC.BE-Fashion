page 5079435 "Distribution Entry List"
{
    // BEDAV DAN #786 23.12.16 erstellt

    Caption = 'Distribution Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Distribution Entry";

    layout
    {
        area(content)
        {
            repeater(Control5079234)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Allocation Type"; "Allocation Type")
                {
                    Visible = false;
                }
                field("Distribution No."; "Distribution No.")
                {
                }
                field("Distribution Line Type"; "Distribution Line Type")
                {
                }
                field("Distribution Line No."; "Distribution Line No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Distribute from Location Code"; "Distribute from Location Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field(Colour; Colour)
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field(Ranking; Ranking)
                {
                    Visible = false;
                }
                field("Ranking %"; "Ranking %")
                {
                    Visible = false;
                }
                field("Packing Units"; "Packing Units")
                {
                    Visible = false;
                }
                field("Qty. (Distributed)"; "Qty. (Distributed)")
                {
                    Visible = false;
                }
                field("Direct Shipment"; "Direct Shipment")
                {
                }
                field("Purchase Order Created"; "Purchase Order Created")
                {
                }
                field("Transfer Order Created"; "Transfer Order Created")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field(Stored; Stored)
                {
                    Visible = false;
                }
                field("Shop Class Code"; "Shop Class Code")
                {
                    Visible = false;
                }
                field(Category; Category)
                {
                    Visible = false;
                }
                field("Initial Distribution"; "Initial Distribution")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Origin Order No."; "Origin Order No.")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    Visible = false;
                }
                field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
                {
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("Registering Date"; "Registering Date")
                {
                }
                field("Registering Time"; "Registering Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

