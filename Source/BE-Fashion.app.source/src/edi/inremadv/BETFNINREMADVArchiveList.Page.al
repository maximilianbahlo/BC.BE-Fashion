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
    CardPageId = "BET FN IN REMADV Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN REMADV Header Arch";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("Payment Advice No."; Rec."Payment Advice No.")
                {
                    ToolTip = 'Specifies the Payment Advice Number.';
                }
                field("Payment Advice Date"; Rec."Payment Advice Date")
                {
                    ToolTip = 'Specifies the Payment Advice Date.';
                }
                field("Payment Period"; Rec."Payment Period")
                {
                    ToolTip = 'Specifies the Payment Period.';
                }
                field("ILN Payee"; Rec."ILN Payee")
                {
                    ToolTip = 'Specifies the ILN Payee.';
                }
                field("ILN Payer"; Rec."ILN Payer")
                {
                    ToolTip = 'Specifies the ILN Payer.';
                }
                field("Vendor No. Association"; Rec."Vendor No. Association")
                {
                    ToolTip = 'Specifies the Vendor No. Association.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ToolTip = 'Specifies the Record Key 3.';
                }
                field("Amount Remitted"; Rec."Amount Remitted")
                {
                    ToolTip = 'Specifies the Amount Remitted.';
                }
                field("Total Discount Amount"; Rec."Total Discount Amount")
                {
                    ToolTip = 'Specifies the Total Discount Amount.';
                }
                field("Total Commission Amount"; Rec."Total Commission Amount")
                {
                    ToolTip = 'Specifies the Total Commission Amount.';
                }
            }
        }
    }

    actions
    {
    }
}