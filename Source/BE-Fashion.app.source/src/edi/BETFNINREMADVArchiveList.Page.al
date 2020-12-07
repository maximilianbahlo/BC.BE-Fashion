/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232598 "BET FN IN REMADV Archive List"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    ApplicationArea = All;
    Caption = 'IN REMADV Archive List';
    CardPageID = "BET FN IN REMADV Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN REMADV Header Arch";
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
        }
    }

    actions
    {
    }
}

