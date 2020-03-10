page 5079365 "NOS Sales Entry to Replenish"
{
    // Fashion NOS

    Caption = 'NOS Default Quantities to Replenish';
    Editable = false;
    PageType = List;
    SourceTable = "NOS Sales Entry to Replenish";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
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
                field("Location Code"; "Location Code")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("In Replenishment No."; "In Replenishment No.")
                {
                }
                field("In Replenishment Line No."; "In Replenishment Line No.")
                {
                }
                field("From Replenishment No."; "From Replenishment No.")
                {
                }
                field("From Replenishment Line No."; "From Replenishment Line No.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079217; Links)
            {
                Visible = false;
            }
            systempart(Control5079216; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

