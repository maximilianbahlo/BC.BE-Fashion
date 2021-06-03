#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232586 "BET FN IN REMADV"
{
    // BEDAV FLB 29.03.11 Objekt angelegt
    // BEDAV USC 27.05.13 in NAV 2013 eingebaut

    Caption = 'IN REMADV';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN REMADV Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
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
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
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
            }
            part(Control1000000042; "BET FN IN REMADV Subpage")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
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
        area(Processing)
        {
            action(DownloadFile)
            {
                ApplicationArea = All;
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
    }
}
#endif