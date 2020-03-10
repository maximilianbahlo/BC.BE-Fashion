page 5407784 "IN ORDERS Archive"
{
    // BEDAV BL 05.04.2016 : interne Felder eingefügt (EDI Partner, Umlagerungsdeb., Keine Freigabe nach Auftragserstellung)
    // BEDAV BL 07.05.2016 : Auftragsart (variabel) eingefügt
    // BEDAV BL 01.02.2017 : Page Layout vereinheitlichen
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDERS Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN ORDERS Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079218)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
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
                }
                group(Control5079219)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                    }
                    field("Document Type"; "Document Type")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                }
                group(Control5079220)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; "Message Name")
                    {
                        Editable = false;
                    }
                    field("Message Version"; "Message Version")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Message Release"; "Message Release")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control59; "IN ORDERS Archive Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.", "Line No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Order Type Code"; "Order Type Code")
                {
                }
                field("Order No."; "Order No.")
                {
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
                field("GLN Invoicing Party"; "GLN Invoicing Party")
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
                field("Vendor Account No."; "Vendor Account No.")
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
            }
            group("Sum")
            {
                Caption = 'Sum';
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
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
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
                field("Order Type (variable)"; "Order Type (variable)")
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
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; "Transfer Customer")
                {
                }
                field("No Sales Order Relase"; "No Sales Order Relase")
                {
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("File Name"; "File Name")
                {
                    Editable = false;
                }
                field("Event No."; "Event No.")
                {
                    Editable = false;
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

