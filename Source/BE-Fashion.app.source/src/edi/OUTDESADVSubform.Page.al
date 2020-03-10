page 5079497 "OUT DESADV Subform"
{
    // BEDAV BL 02.01.2017 : Feld "EPC" eingefügt

    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT DESADV Line";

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
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                }
                field("Delivery Receipt Date"; "Delivery Receipt Date")
                {
                }
                field("Shipping Date"; "Shipping Date")
                {
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Order Position No."; "Order Position No.")
                {
                }
                field("Order Date"; "Order Date")
                {
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field(EAN; EAN)
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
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
                field("Delivery Qty"; "Delivery Qty")
                {
                }
                field("Measuring Unit"; "Measuring Unit")
                {
                }
                field("Order Response No."; "Order Response No.")
                {
                }
                field("Customer Item No."; "Customer Item No.")
                {
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                }
                field("Additional Partner ID Vendor"; "Additional Partner ID Vendor")
                {
                }
                field("GLN Branch"; "GLN Branch")
                {
                }
                field("GLN Carrier"; "GLN Carrier")
                {
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                }
                field(EPC; EPC)
                {
                }
            }
        }
    }

    actions
    {
    }
}

