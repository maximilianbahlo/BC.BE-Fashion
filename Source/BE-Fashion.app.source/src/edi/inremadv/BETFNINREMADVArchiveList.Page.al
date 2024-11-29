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
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Payment Advice No."; Rec."Payment Advice No.")
                {
                }
                field("Payment Advice Date"; Rec."Payment Advice Date")
                {
                }
                field("Payment Period"; Rec."Payment Period")
                {
                }
                field("ILN Payee"; Rec."ILN Payee")
                {
                }
                field("ILN Payer"; Rec."ILN Payer")
                {
                }
                field("Vendor No. Association"; Rec."Vendor No. Association")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                }
                field("Amount Remitted"; Rec."Amount Remitted")
                {
                }
                field("Total Discount Amount"; Rec."Total Discount Amount")
                {
                }
                field("Total Commission Amount"; Rec."Total Commission Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}