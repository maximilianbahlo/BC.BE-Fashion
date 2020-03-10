page 5079425 "OUT SLSRPT Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT SLSRPT Line";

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
                field("GLN Point of Sale"; "GLN Point of Sale")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                }
                field("Sales Period End"; "Sales Period End")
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
                field("Sales Quantity"; "Sales Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Realized Sales Price"; "Realized Sales Price")
                {
                }
                field("Original Sales Price"; "Original Sales Price")
                {
                }
                field("Sales Slip No."; "Sales Slip No.")
                {
                }
                field("Time (Sales Slip)"; "Time (Sales Slip)")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Reduction Type"; "Reduction Type")
                {
                }
            }
        }
    }

    actions
    {
    }
}

