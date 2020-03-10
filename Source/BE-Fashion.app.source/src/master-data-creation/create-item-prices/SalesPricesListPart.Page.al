page 5232575 "Sales Prices ListPart"
{
    Caption = 'Sales Prices';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Sales Price";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Sales Type"; "Sales Type")
                {
                }
                field("Sales Code"; "Sales Code")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Colour Desription"; "Colour Desription")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Price Includes VAT"; "Price Includes VAT")
                {
                }
            }
        }
    }

    actions
    {
    }
}

