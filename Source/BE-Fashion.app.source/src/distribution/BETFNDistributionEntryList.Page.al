/// <summary>
/// [distribution]
/// Modules: 
/// </summary>
page 5079435 "BET FN Distribution Entry List"
{
    // BEDAV DAN #786 23.12.16 erstellt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Distribution Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Distribution Entry";

    layout
    {
        area(content)
        {
            repeater(Control5079234)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry No.';
                    Visible = false;
                }
                field("Allocation Type"; "Allocation Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Type.';
                    Visible = false;
                }
                field("Distribution No."; "Distribution No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution No.';
                }
                field("Distribution Line Type"; "Distribution Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Line Type.';
                }
                field("Distribution Line No."; "Distribution Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Distribution Line No.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Distribute from Location Code"; "Distribute from Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the location code from which will be distributed.';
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
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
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
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field(Ranking; Ranking)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking.';
                    Visible = false;
                }
                field("Ranking %"; "Ranking %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ranking %.';
                    Visible = false;
                }
                field("Packing Units"; "Packing Units")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packing Units.';
                    Visible = false;
                }
                field("Qty. (Distributed)"; "Qty. (Distributed)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Distributed).';
                    Visible = false;
                }
                field("Direct Shipment"; "Direct Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Direct Shipment is used.';
                }
                field("Purchase Order Created"; "Purchase Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order was created.';
                }
                field("Transfer Order Created"; "Transfer Order Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the a transfer order was created.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field(Stored; Stored)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Stored".';
                    Visible = false;
                }
                field("Shop Class Code"; "Shop Class Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shop Class Code.';
                    Visible = false;
                }
                field(Category; Category)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Category.';
                    Visible = false;
                }
                field("Initial Distribution"; "Initial Distribution")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the distribution was an initial distribution.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Origin Order No."; "Origin Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Origin Order No.';
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                    Visible = false;
                }
                field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price (LCY).';
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                    Visible = false;
                }
                field("Registering Date"; "Registering Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Date.';
                }
                field("Registering Time"; "Registering Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Registering Time.';
                }
            }
        }
    }

    actions
    {
    }
}

