page 5232574 "Purchase Prices ListPart"
{
    Caption = 'Purchase Prices';
    PageType = ListPart;
    SourceTable = "Purchase Price";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Ending Date"; "Ending Date")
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
                field("Direct Unit Cost"; "Direct Unit Cost")
                {
                }
            }
        }
    }

    actions
    {
    }
}

