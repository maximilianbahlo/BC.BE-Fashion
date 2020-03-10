page 5407605 "Webshop Availabilities"
{
    // BE.Commerce

    Caption = 'Webshop Availabilities';
    Editable = false;
    PageType = List;
    SourceTable = "Webshop Availability";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field("Item Variant"; "Item Variant")
                {
                }
                field("Location Group"; "Location Group")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Quantity; Quantity)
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
                field("Calculate Date"; "Calculate Date")
                {
                }
                field("Calculate Time"; "Calculate Time")
                {
                }
                field("Old Quantity"; "Old Quantity")
                {
                }
            }
        }
    }

    actions
    {
    }
}

