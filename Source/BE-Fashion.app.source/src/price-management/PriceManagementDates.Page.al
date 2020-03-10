page 5232627 "Price Management Dates"
{
    // BEDAV CZ komplett überarbeitet
    // BEDAV USC 13.06.13 Anpassungen für Entw-DB vorgenommen

    Caption = 'Price Management Dates';
    Editable = false;
    PageType = List;
    SourceTable = "Price Management Date";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Reduction Date"; "Reduction Date")
                {
                }
                field("New Gross Sales Price (LCY)"; "New Gross Sales Price (LCY)")
                {
                }
                field("Old Gross Sales Price (LCY)"; "Old Gross Sales Price (LCY)")
                {
                }
                field("First Reduction"; "First Reduction")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Reduction Level"; "Reduction Level")
                {
                }
            }
        }
    }

    actions
    {
    }
}

