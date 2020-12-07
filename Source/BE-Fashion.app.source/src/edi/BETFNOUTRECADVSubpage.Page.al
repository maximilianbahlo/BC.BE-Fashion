/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232662 "BET FN OUT RECADV Subpage"
{
    // BEDAV USC 20.03.15 aus Pohland übernommen

    PageType = ListPart;
    SourceTable = "BET FN OUT RECADV Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Position No."; "Position No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Position No.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Item No.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field("Order Quantity"; "Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity.';
                }
                field("Shipment Quantity"; "Shipment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Quantity.';
                }
                field("Accepted Quantity"; "Accepted Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Accepted Quantity.';
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure.';
                }
                field("Difference in Quantity"; "Difference in Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity.';
                }
                field("Difference in Quantity Type"; "Difference in Quantity Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity Type.';
                }
                field("Difference in Quantity Reason"; "Difference in Quantity Reason")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Difference in Quantity Reason.';
                }
            }
        }
    }

    actions
    {
    }
}

