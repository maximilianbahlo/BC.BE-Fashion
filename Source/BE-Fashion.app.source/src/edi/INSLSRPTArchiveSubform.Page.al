page 5407778 "IN SLSRPT Archive Subform"
{
    // BEDAV BL 01.02.2017 : Layout
    // BEDAV BL 02.02.2017 : Seite nicht editierbar
    // beterna BL 30.07.2018 : Layout

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "IN SLSRPT Line Archive";

    layout
    {
        area(content)
        {
            repeater(Control71526)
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
                field("No Unit Price"; "No Unit Price")
                {
                }
                field("Item No. (internal)"; "Item No. (internal)")
                {
                }
                field("Variant Code (internal)"; "Variant Code (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Sales Quantity (internal)"; "Sales Quantity (internal)")
                {
                }
                field("Line Amount"; "Line Amount")
                {
                }
                field("Real. Gross Sales Price (int.)"; "Real. Gross Sales Price (int.)")
                {
                }
                field("Real. Gross Sales Price VAT %"; "Real. Gross Sales Price VAT %")
                {
                }
                field("Realized Sales Price (int.)"; "Realized Sales Price (int.)")
                {
                }
                field("Original Sales Price (int.)"; "Original Sales Price (int.)")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("GLN Point of Sale"; "GLN Point of Sale")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                    Visible = false;
                }
                field("Sales Period End"; "Sales Period End")
                {
                }
                field("Position No."; "Position No.")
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
                field("Sales Quantity"; "Sales Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                    Visible = false;
                }
                field("Realized Sales Price"; "Realized Sales Price")
                {
                }
                field("Original Sales Price"; "Original Sales Price")
                {
                    Visible = false;
                }
                field("Sales Slip No."; "Sales Slip No.")
                {
                    Visible = false;
                }
                field("Time (Sales Slip)"; "Time (Sales Slip)")
                {
                    Visible = false;
                }
                field("Customer No."; "Customer No.")
                {
                    Visible = false;
                }
                field("Reduction Type"; "Reduction Type")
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

