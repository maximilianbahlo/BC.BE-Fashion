page 5407580 "Webshop Daily Sales Prices"
{
    // BE.Commerce

    Caption = 'Webshop Daily Sales Prices';
    PageType = List;
    SourceTable = "Webshop Daily Sales Price";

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
                field("Sales Type"; "Sales Type")
                {
                }
                field("Sales Code"; "Sales Code")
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
                field("Current Unit Price"; "Current Unit Price")
                {
                }
                field("Old Unit Price"; "Old Unit Price")
                {
                }
                field("Current Label Price"; "Current Label Price")
                {
                }
                field("Old Label Price"; "Old Label Price")
                {
                }
                field(Currency; Currency)
                {
                }
                field("Price Includes VAT"; "Price Includes VAT")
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

