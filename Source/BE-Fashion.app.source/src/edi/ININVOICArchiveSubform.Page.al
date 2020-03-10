page 5079436 "IN INVOIC Archive Subform"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 1043..1062
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN INVOIC Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Date Archived"; "Date Archived")
                {
                }
                field("Time Archived"; "Time Archived")
                {
                }
                field("Archived By"; "Archived By")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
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
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Visible = false;
                }
                field("Customer Item No."; "Customer Item No.")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                    Visible = false;
                }
                field(Colour; Colour)
                {
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    Visible = false;
                }
                field("Tariff No."; "Tariff No.")
                {
                    Visible = false;
                }
                field("Product Group Code"; "Product Group Code")
                {
                    Visible = false;
                }
                field("Invoiced Quantity"; "Invoiced Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Not Invoiced Quantity"; "Not Invoiced Quantity")
                {
                    Visible = false;
                }
                field("Net Weight"; "Net Weight")
                {
                    Visible = false;
                }
                field("Origin Country Code"; "Origin Country Code")
                {
                    Visible = false;
                }
                field("Tariff Regulation Type"; "Tariff Regulation Type")
                {
                    Visible = false;
                }
                field("Discount Code"; "Discount Code")
                {
                    Visible = false;
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Gross Price"; "Gross Price")
                {
                    Visible = false;
                }
                field("Line Amount excl. Charge"; "Line Amount excl. Charge")
                {
                    Visible = false;
                }
                field("Line Amount incl. Charge"; "Line Amount incl. Charge")
                {
                    Visible = false;
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    Visible = false;
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    Visible = false;
                }
                field("Charge % 1"; "Charge % 1")
                {
                    Visible = false;
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                    Visible = false;
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                    Visible = false;
                }
                field("Charge % 2"; "Charge % 2")
                {
                    Visible = false;
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    Visible = false;
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    Visible = false;
                }
                field("Charge % 3"; "Charge % 3")
                {
                    Visible = false;
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    Visible = false;
                }
                field("Order Response No."; "Order Response No.")
                {
                    Visible = false;
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                    Visible = false;
                }
                field("VAT %"; "VAT %")
                {
                    Visible = false;
                }
                field("Performance Date"; "Performance Date")
                {
                    Visible = false;
                }
                field("Salesreport No."; "Salesreport No.")
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Visible = false;
                }
                field("Purchase Order Date"; "Purchase Order Date")
                {
                    Visible = false;
                }
                field("Order Response Date"; "Order Response Date")
                {
                    Visible = false;
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                    Visible = false;
                }
                field("Warehouse Receipt Report No."; "Warehouse Receipt Report No.")
                {
                    Visible = false;
                }
                field("Warehouse Receipt Report Date"; "Warehouse Receipt Report Date")
                {
                    Visible = false;
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                    Visible = false;
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    Visible = false;
                }
                field("Delivery Report No."; "Delivery Report No.")
                {
                    Visible = false;
                }
                field("Delivery Report Date"; "Delivery Report Date")
                {
                    Visible = false;
                }
                field("Serial No."; "Serial No.")
                {
                    Visible = false;
                }
                field("Assortment Classification"; "Assortment Classification")
                {
                    Visible = false;
                }
                field("Lot No."; "Lot No.")
                {
                    Visible = false;
                }
                field("Promotion Item"; "Promotion Item")
                {
                    Visible = false;
                }
                field("Sign Invoicing Unit"; "Sign Invoicing Unit")
                {
                    Visible = false;
                }
                field("Sign Invoiced Consumer Unit"; "Sign Invoiced Consumer Unit")
                {
                    Visible = false;
                }
                field("Size Description"; "Size Description")
                {
                    Visible = false;
                }
                field("Delivered Amount"; "Delivered Amount")
                {
                    Visible = false;
                }
                field("Recommended Retail Price"; "Recommended Retail Price")
                {
                    Visible = false;
                }
                field("Free Text"; "Free Text")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

