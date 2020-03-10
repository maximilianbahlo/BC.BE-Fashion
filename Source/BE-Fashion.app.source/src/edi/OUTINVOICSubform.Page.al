page 5079422 "OUT INVOIC Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT INVOIC Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Record Key"; "Record Key")
                {
                }
                field("Position No."; "Position No.")
                {
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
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
                field("Tariff No."; "Tariff No.")
                {
                }
                field("Product Group Code"; "Product Group Code")
                {
                }
                field("Invoiced Quantity"; "Invoiced Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Not Invoiced Quantity"; "Not Invoiced Quantity")
                {
                }
                field("Net Weight"; "Net Weight")
                {
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                }
                field("Tariff Regulation Type"; "Tariff Regulation Type")
                {
                }
                field("Discount Code"; "Discount Code")
                {
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Gross Price"; "Gross Price")
                {
                }
                field("Line Amount excl. Charge"; "Line Amount excl. Charge")
                {
                }
                field("Line Amount incl. Charge"; "Line Amount incl. Charge")
                {
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                }
                field("Charge % 1"; "Charge % 1")
                {
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                }
                field("Charge % 2"; "Charge % 2")
                {
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                }
                field("Charge % 3"; "Charge % 3")
                {
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                }
                field("Order Response No."; "Order Response No.")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("VAT %"; "VAT %")
                {
                }
                field("Performance Date"; "Performance Date")
                {
                }
                field("Salesreport No."; "Salesreport No.")
                {
                }
                field("Posting Date"; "Posting Date")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("Answer Date"; "Answer Date")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("RECADV No."; "RECADV No.")
                {
                }
                field("RECADV Date"; "RECADV Date")
                {
                }
                field("INVRPT No."; "INVRPT No.")
                {
                }
                field("INVRPT Date"; "INVRPT Date")
                {
                }
                field("DESADV No."; "DESADV No.")
                {
                }
                field("DESADV Date"; "DESADV Date")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Assortment Classification"; "Assortment Classification")
                {
                }
                field("Charge No."; "Charge No.")
                {
                }
                field("Campaign Item"; "Campaign Item")
                {
                }
                field("Invoice Unit of Measure"; "Invoice Unit of Measure")
                {
                }
                field("Consumption Unit of Measure"; "Consumption Unit of Measure")
                {
                }
                field("Size Description"; "Size Description")
                {
                }
                field("Quantity Shipped"; "Quantity Shipped")
                {
                }
                field("Recommended Sales Price"; "Recommended Sales Price")
                {
                }
                field("Free Text"; "Free Text")
                {
                }
                field("Order Position No."; "Order Position No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

