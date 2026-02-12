/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5232596 "BET FN IN REMADV Archive"
{

    Caption = 'IN REMADV Archive';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN REMADV Header Arch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37394 Pending - IN REMADV message will be ommited from the system';
    ObsoleteTag = '25.5';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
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
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                }
                field("Document No."; Rec."Document No.")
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
            }
            part(Control1000000042; "BET FN IN REMADV Archive Subp")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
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
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field("Date Archived"; Rec."Date Archived")
                {
                }
                field("Time Archived"; Rec."Time Archived")
                {
                }
                field("Archived By"; Rec."Archived By")
                {
                }
                field("Version No."; Rec."Version No.")
                {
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
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    if Rec."File Name (Archive)" <> '' then
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name (Archive)")
                    else
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
    }
}