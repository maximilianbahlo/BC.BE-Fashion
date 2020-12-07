/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407786 "BET FN IN ORDERS Archive List"
{
    // BEDAV BL 07.04.2016 : Aktionen bearbeitet
    // BEDAV BL 01.02.2017 : Archivefelder eingeblendet
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN ORDERS List';
    CardPageID = "BET FN IN ORDERS Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDERS Header Arch";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Manual Archived"; "Manual Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was manually archived.';
                }
                field("Time Archived"; "Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
                }
                field("Date Archived"; "Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Archived By"; "Archived By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has archived the document.';
                }
                field("Version No."; "Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Order Date (internal)"; "Order Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date (internal).';
                }
                field("First Delivery Date (internal)"; "First Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date (internal).';
                }
                field("Last Delivery Date (internal)"; "Last Delivery Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date (internal).';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; "Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                    Visible = false;
                }
                field("Message Release"; "Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                    Visible = false;
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("Vendor Account No."; "Vendor Account No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Account No.';
                    Visible = false;
                }
                field("Blanket Order No."; "Blanket Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blanket Order No.';
                    Visible = false;
                }
                field("Message Function Code"; "Message Function Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Function Code.';
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; "Last Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date.';
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                }
                field("Sales Campaign Code"; "Sales Campaign Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Campaign Code.';
                    Visible = false;
                }
                field("Price Catalog Code"; "Price Catalog Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price Catalog Code.';
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("GLN Distributive Channel"; "GLN Distributive Channel")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Distributive Channel.';
                    Visible = false;
                }
                field("Purchasing Dept. Code"; "Purchasing Dept. Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Dept. Code.';
                    Visible = false;
                }
                field("Contact Customer"; "Contact Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Contact Customer.';
                    Visible = false;
                }
                field("Valuta Date"; "Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                    Visible = false;
                }
                field("Type Of Shipping"; "Type Of Shipping")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type Of Shipping.';
                    Visible = false;
                }
                field("Carrier Name"; "Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                    Visible = false;
                }
                field("Consignee Name"; "Consignee Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Name.';
                }
                field("Consignee Address"; "Consignee Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Address.';
                }
                field("Consignee City"; "Consignee City")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee City.';
                }
                field("Consignee Post Code"; "Consignee Post Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consignee Post Code.';
                }
                field("Remain Correction Indicator"; "Remain Correction Indicator")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Remain Correction Indicator.';
                    Visible = false;
                }
                field("Record Key 3"; "Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                    Visible = false;
                }
                field("Number of Lines"; "Number of Lines")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Lines.';
                    Visible = false;
                }
                field("Total Order Quantity"; "Total Order Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Order Quantity.';
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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

