#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232598 "BET FN IN REMADV Archive List"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut und im Nummernereich verschoben

    ApplicationArea = All;
    Caption = 'IN REMADV Archives';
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Payment Advice No."; Rec."Payment Advice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Advice Number.';
                }
                field("Payment Advice Date"; Rec."Payment Advice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Advice Date.';
                }
                field("Payment Period"; Rec."Payment Period")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Period.';
                }
                field("ILN Payee"; Rec."ILN Payee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Payee.';
                }
                field("ILN Payer"; Rec."ILN Payer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ILN Payer.';
                }
                field("Vendor No. Association"; Rec."Vendor No. Association")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No. Association.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Amount Remitted"; Rec."Amount Remitted")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Remitted.';
                }
                field("Total Discount Amount"; Rec."Total Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Discount Amount.';
                }
                field("Total Commission Amount"; Rec."Total Commission Amount")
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
#endif