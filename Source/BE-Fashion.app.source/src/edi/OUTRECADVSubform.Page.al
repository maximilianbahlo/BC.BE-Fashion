page 5232662 "OUT RECADV Subform"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    PageType = ListPart;
    SourceTable = "OUT RECADV Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Record Key"; "Record Key")
                {
                }
                field("Position No."; "Position No.")
                {
                }
                field(EAN; EAN)
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Customer Item No."; "Customer Item No.")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Item Description"; "Item Description")
                {
                }
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Shipment Quantity"; "Shipment Quantity")
                {
                }
                field("Accepted Quantity"; "Accepted Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Difference in Quantity"; "Difference in Quantity")
                {
                }
                field("Difference in Quantity Type"; "Difference in Quantity Type")
                {
                }
                field("Difference in Quantity Reason"; "Difference in Quantity Reason")
                {
                }
            }
        }
    }

    actions
    {
    }
}

