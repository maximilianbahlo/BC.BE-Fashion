/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232596 "BET FN IN REMADV Archive"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'IN REMADV Archive';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN REMADV Header Arch";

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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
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
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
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
            }
            part(Control1000000042; "BET FN IN REMADV Archive Subp")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Payment Advice No."; "Payment Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Advice Number.';
                }
                field("Payment Advice Date"; "Payment Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Advice Date.';
                }
                field("Payment Period"; "Payment Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Period.';
                }
                field("ILN Payee"; "ILN Payee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Payee.';
                }
                field("ILN Payer"; "ILN Payer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Payer.';
                }
                field("Vendor No. Association"; "Vendor No. Association")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No. Association.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Record Key 3"; "Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Amount Remitted"; "Amount Remitted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Remitted.';
                }
                field("Total Discount Amount"; "Total Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Discount Amount.';
                }
                field("Total Commission Amount"; "Total Commission Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Commission Amount.';
                }
            }
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field("Date Archived"; "Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Time Archived"; "Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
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
            }
        }
    }

    actions
    {
    }
}

