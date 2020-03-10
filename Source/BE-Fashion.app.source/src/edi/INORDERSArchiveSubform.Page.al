page 5407785 "IN ORDERS Archive Subform"
{
    // BEDAV BL 18.04.2016 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN ORDERS Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Ignore Line"; "Ignore Line")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Delivery Date (internal)"; "Delivery Date (internal)")
                {
                }
                field("Order Quantity (internal)"; "Order Quantity (internal)")
                {
                }
                field("Available Quantity"; "Available Quantity")
                {
                }
                field("Not Available Quantity"; "Not Available Quantity")
                {
                }
                field("Net Price (internal)"; "Net Price (internal)")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Position No."; "Position No.")
                {
                    Visible = false;
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                    Visible = false;
                }
                field(EAN; EAN)
                {
                }
                field("Origin EAN"; "Origin EAN")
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
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                    Visible = false;
                }
                field("Form-/Model Code"; "Form-/Model Code")
                {
                    Visible = false;
                }
                field("Form-/Model Description"; "Form-/Model Description")
                {
                    Visible = false;
                }
                field("Number of Packages"; "Number of Packages")
                {
                    Visible = false;
                }
                field("Packing Type"; "Packing Type")
                {
                    Visible = false;
                }
                field("Stock No."; "Stock No.")
                {
                    Visible = false;
                }
                field("GLN Branch"; "GLN Branch")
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

