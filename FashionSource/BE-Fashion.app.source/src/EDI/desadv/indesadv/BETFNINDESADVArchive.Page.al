/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079431 "BET FN IN DESADV Archive"
{

    Caption = 'IN DESADV Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN DESADV Header Arch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Posted Whse. Receipt Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079200)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                    }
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
                group(Control5079205)
                {
                    ShowCaption = false;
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
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                    }
                }
                group(Control5079206)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                    }
                    field("Receiver Name"; Rec."Receiver Name")
                    {
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                    }
                }
            }
            part(Control1000000042; "BET FN IN DESADV Archive Subp")
            {
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
            }
            group("Datei Informationen")
            {
                Caption = 'File Information';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    Importance = Additional;
                }

                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open posted Whse. Receipts")
            {
                Caption = 'Open posted Whse. Receipts';
                ToolTip = 'Open posted Whse. Receipts.';
                Image = OpenJournal;

                trigger OnAction()
                var
                    PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
                    PageManagement: Codeunit "Page Management";
                begin
                    PostedWhseReceiptHeader_LT.Reset();
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header");
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source No", Rec."No.");
                    if not PostedWhseReceiptHeader_LT.IsEmpty() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PostedWhseReceiptHeader_LT), PostedWhseReceiptHeader_LT);
                end;
            }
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
        area(Navigation)
        {
            group("&IN DESADV Archive")
            {
                Caption = 'IN DESADV Archive';
                Visible = false;
                action("Correction Protocol")
                {
                    Caption = 'Correction Protocol';
                    ToolTip = 'Correction Protocol';
                    Image = InteractionLog;
                    RunObject = page "BET FN IN DESADV Cor Prot";
                    RunPageLink = "IN DESADV No." = field("No.");
                    RunPageView = sorting("Source No.");
                }
            }
            action(VERPAC)
            {
                Caption = 'VERPAC';
                ToolTip = 'VERPAC';
                Image = List;
                RunObject = page "BET FN VERPAC";
                RunPageLink = "Document No." = field("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref("Open posted Whse. Receipts_Promoted"; "Open posted Whse. Receipts")
                {
                }
            }
        }
    }
}