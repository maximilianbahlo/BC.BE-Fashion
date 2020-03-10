page 5232596 "IN REMADV Archive"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    Caption = 'IN REMADV Archive';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN REMADV Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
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
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
            }
            part(Control1000000042; "IN REMADV Archive Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Payment Advice No."; "Payment Advice No.")
                {
                }
                field("Payment Advice Date"; "Payment Advice Date")
                {
                }
                field("Payment Period"; "Payment Period")
                {
                }
                field("ILN Payee"; "ILN Payee")
                {
                }
                field("ILN Payer"; "ILN Payer")
                {
                }
                field("Vendor No. Association"; "Vendor No. Association")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Record Key 3"; "Record Key 3")
                {
                }
                field("Amount Remitted"; "Amount Remitted")
                {
                }
                field("Total Discount Amount"; "Total Discount Amount")
                {
                }
                field("Total Commission Amount"; "Total Commission Amount")
                {
                }
            }
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field("Date Archived"; "Date Archived")
                {
                }
                field("Time Archived"; "Time Archived")
                {
                }
                field("Archived By"; "Archived By")
                {
                }
                field("Version No."; "Version No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

