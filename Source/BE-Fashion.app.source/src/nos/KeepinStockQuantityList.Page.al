page 5079366 "Keep in Stock Quantity List"
{
    // Fashion NOS

    Caption = 'Keep in Stock Quantity List';
    DataCaptionFields = "Item No.";
    DeleteAllowed = true;
    PageType = List;
    SourceTable = "Keep in Stock Quantities";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Starting Date"; "Starting Date")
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
                field("Colour Desription"; "Colour Desription")
                {
                }
                field("Keep in Stock Quantity"; "Keep in Stock Quantity")
                {
                }
            }
        }
    }

    actions
    {
    }
}

