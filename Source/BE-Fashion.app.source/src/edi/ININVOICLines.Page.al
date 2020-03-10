page 5079492 "IN INVOIC Lines"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062

    Caption = 'IN INVOIC Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN INVOIC Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Quantity Difference"; "Quantity Difference")
                {
                    BlankZero = true;
                }
                field("Amount Difference"; "Amount Difference")
                {
                    BlankZero = true;
                }
                field("Invoiced Quantity (internal)"; "Invoiced Quantity (internal)")
                {
                }
                field("Net Price (internal)"; "Net Price (internal)")
                {
                }
                field("Gross Price (internal)"; "Gross Price (internal)")
                {
                }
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
                field("Order Date"; "Order Date")
                {
                }
                field("Purchase Order Date"; "Purchase Order Date")
                {
                }
                field("Order Response Date"; "Order Response Date")
                {
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                }
                field("Warehouse Receipt Report No."; "Warehouse Receipt Report No.")
                {
                }
                field("Warehouse Receipt Report Date"; "Warehouse Receipt Report Date")
                {
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                }
                field("Delivery Report No."; "Delivery Report No.")
                {
                }
                field("Delivery Report Date"; "Delivery Report Date")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Assortment Classification"; "Assortment Classification")
                {
                }
                field("Lot No."; "Lot No.")
                {
                }
                field("Promotion Item"; "Promotion Item")
                {
                }
                field("Sign Invoicing Unit"; "Sign Invoicing Unit")
                {
                }
                field("Sign Invoiced Consumer Unit"; "Sign Invoiced Consumer Unit")
                {
                }
                field("Size Description"; "Size Description")
                {
                }
                field("Delivered Amount"; "Delivered Amount")
                {
                }
                field("Recommended Retail Price"; "Recommended Retail Price")
                {
                }
                field("Free Text"; "Free Text")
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

