page 5232598 "IN REMADV Archive List"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    Caption = 'IN REMADV Archive List';
    CardPageID = "IN REMADV Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN REMADV Header Archive";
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
        }
    }

    actions
    {
    }
}

