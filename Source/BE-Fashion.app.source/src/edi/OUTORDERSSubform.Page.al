page 5079462 "OUT ORDERS Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT ORDERS Line";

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
                    Visible = false;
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
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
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
                }
            }
        }
    }

    actions
    {
    }
}

