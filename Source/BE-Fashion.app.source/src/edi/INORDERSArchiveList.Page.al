page 5407786 "IN ORDERS Archive List"
{
    // BEDAV BL 07.04.2016 : Aktionen bearbeitet
    // BEDAV BL 01.02.2017 : Archivefelder eingeblendet
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDERS List';
    CardPageID = "IN ORDERS Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN ORDERS Header Archive";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
                field("Manual Archived"; "Manual Archived")
                {
                }
                field("Time Archived"; "Time Archived")
                {
                }
                field("Date Archived"; "Date Archived")
                {
                }
                field("Archived By"; "Archived By")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("Order Date (internal)"; "Order Date (internal)")
                {
                }
                field("First Delivery Date (internal)"; "First Delivery Date (internal)")
                {
                }
                field("Last Delivery Date (internal)"; "Last Delivery Date (internal)")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("Message Version"; "Message Version")
                {
                    Visible = false;
                }
                field("Message Release"; "Message Release")
                {
                    Visible = false;
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("Vendor Account No."; "Vendor Account No.")
                {
                    Visible = false;
                }
                field("Blanket Order No."; "Blanket Order No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                }
                field("Last Delivery Date"; "Last Delivery Date")
                {
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field("Contact Customer"; "Contact Customer")
                {
                    Visible = false;
                }
                field("Valuta Date"; "Valuta Date")
                {
                    Visible = false;
                }
                field("Type Of Shipping"; "Type Of Shipping")
                {
                    Visible = false;
                }
                field("Carrier Name"; "Carrier Name")
                {
                    Visible = false;
                }
                field("Consignee Name"; "Consignee Name")
                {
                }
                field("Consignee Address"; "Consignee Address")
                {
                }
                field("Consignee City"; "Consignee City")
                {
                }
                field("Consignee Post Code"; "Consignee Post Code")
                {
                }
                field("Remain Correction Indicator"; "Remain Correction Indicator")
                {
                    Visible = false;
                }
                field("Record Key 3"; "Record Key 3")
                {
                    Visible = false;
                }
                field("Number of Lines"; "Number of Lines")
                {
                    Visible = false;
                }
                field("Total Order Quantity"; "Total Order Quantity")
                {
                    Visible = false;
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
            }
        }
    }
}

