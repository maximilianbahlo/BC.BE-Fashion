page 5232718 "Picking Proposal Presel. Det."
{
    Caption = 'Picking Proposal Presel. Det.';
    Editable = false;
    PageType = List;
    SourceTable = "Picking Proposal Presel. Det.";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field(Description; Description)
                {
                }
                field("EAN-Code"; "EAN-Code")
                {
                }
                field("Outstanding Amount (LCY)"; "Outstanding Amount (LCY)")
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    DecimalPlaces = 0 : 2;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Shipment Amount (LCY)"; "Shipment Amount (LCY)")
                {
                }
                field("Shipment Quantity"; "Shipment Quantity")
                {
                    DecimalPlaces = 0 : 2;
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
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Source Document"; "Source Document")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

