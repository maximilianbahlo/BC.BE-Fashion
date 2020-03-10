page 5079409 "Keep in Stock Quantities"
{
    // Fashion NOS

    Caption = 'Keep in Stock Quantities';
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
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                }
                field(Lagerortcode; "Location Code")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                    Editable = false;
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Sollmenge; "Keep in Stock Quantity")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

