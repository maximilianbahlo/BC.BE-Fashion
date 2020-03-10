page 5407805 "Inventory Restacking Lines"
{
    Caption = 'Inventory Restacking Lines';
    Editable = false;
    PageType = List;
    SourceTable = "Inventory Restacking Lines";
    SourceTableView = SORTING("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("From Location"; "From Location")
                {
                }
                field("To Location"; "To Location")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Vendor Item Form"; "Vendor Item Form")
                {
                }
                field("Variant Code"; "Variant Code")
                {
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
                field("Line No."; "Line No.")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

