page 5079476 "OUT INVRPT Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT INVRPT Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Record Key"; "Record Key")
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
                field("Current Inventory"; "Current Inventory")
                {
                }
                field("Inventory Withdraw Quantity"; "Inventory Withdraw Quantity")
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                }
                field("Shortfall Quantity"; "Shortfall Quantity")
                {
                }
                field(Receipts; Receipts)
                {
                }
                field("Inventory Movement Quantity"; "Inventory Movement Quantity")
                {
                }
                field("Returned Quantity"; "Returned Quantity")
                {
                }
                field("Inventory Correction Quantity"; "Inventory Correction Quantity")
                {
                }
                field("Reserved Quantity"; "Reserved Quantity")
                {
                }
                field("Available Quantity"; "Available Quantity")
                {
                }
                field("Return Customer"; "Return Customer")
                {
                }
                field("Return Central Whse. to Vendor"; "Return Central Whse. to Vendor")
                {
                }
                field("Exchange Quantity Branch"; "Exchange Quantity Branch")
                {
                }
                field("Realized Gross Sales Price"; "Realized Gross Sales Price")
                {
                }
            }
        }
    }

    actions
    {
    }
}

