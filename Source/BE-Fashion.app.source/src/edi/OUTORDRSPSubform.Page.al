page 5079487 "OUT ORDRSP Subform"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "OUT ORDRSP Line";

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
                field("Order Response No."; "Order Response No.")
                {
                }
                field("Message Function Code"; "Message Function Code")
                {
                }
                field("Order Response Date"; "Order Response Date")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Mobi Order No."; "Mobi Order No.")
                {
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Shipment Date from"; "Shipment Date from")
                {
                }
                field("Shipment Date to"; "Shipment Date to")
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
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                }
                field("Position No."; "Position No.")
                {
                }
                field("Flag Main-/Sub Item"; "Flag Main-/Sub Item")
                {
                }
                field("Activity Type"; "Activity Type")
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
                field("Order Quantity"; "Order Quantity")
                {
                }
                field("Unit of Measure"; "Unit of Measure")
                {
                }
                field("Quantity Difference"; "Quantity Difference")
                {
                }
                field("Qty. Difference Reason Code"; "Qty. Difference Reason Code")
                {
                }
                field("Changing Reason Code"; "Changing Reason Code")
                {
                }
                field("Net Price"; "Net Price")
                {
                }
                field("Suggested Retail Price"; "Suggested Retail Price")
                {
                }
                field("Cancelling Reason Code"; "Cancelling Reason Code")
                {
                }
                field("GLN Branch"; "GLN Branch")
                {
                }
                field("Miscellaneous Text"; "Miscellaneous Text")
                {
                }
            }
        }
    }

    actions
    {
    }
}

