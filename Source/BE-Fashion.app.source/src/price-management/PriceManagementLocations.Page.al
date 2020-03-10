page 5232628 "Price Management Locations"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen

    Caption = 'Price Management Locations';
    Editable = false;
    PageType = List;
    SourceTable = "Price Management Location";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Location Name"; "Location Name")
                {
                }
                field(Inventory; Inventory)
                {
                }
                field("Transfer Inventory"; "Transfer Inventory")
                {
                }
                field("Current Gross Sales Price"; "Current Gross Sales Price")
                {
                }
                field("New Gross Sales Price"; "New Gross Sales Price")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
    }
}

