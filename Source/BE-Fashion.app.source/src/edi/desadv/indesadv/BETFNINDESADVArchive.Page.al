/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079431 "BET FN IN DESADV Archive"
{
    // BEDAV BL 27.05.2016 : Aktion "öffne geb. Belege" angepasst
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN DESADV Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN DESADV Header Arch";
    UsageCategory = None;
    ApplicationArea = All;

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
                        ToolTip = 'Specifies the No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        ToolTip = 'Specifies if the document has an error.';
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ToolTip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                        ToolTip = 'Specifies if the document was manually archived.';
                    }
                    field("Date Archived"; Rec."Date Archived")
                    {
                        ToolTip = 'Specifies the Archive Date.';
                    }
                    field("Time Archived"; Rec."Time Archived")
                    {
                        ToolTip = 'Specifies the Archive Time.';
                    }
                    field("Archived By"; Rec."Archived By")
                    {
                        ToolTip = 'Specifies the archiving user.';
                    }
                    field("Version No."; Rec."Version No.")
                    {
                        ToolTip = 'Specifies the Version No.';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ToolTip = 'Specifies if the Document has been created.';
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ToolTip = 'Specifies the Document Creation Date.';
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ToolTip = 'Specifies the Document Creation Time.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ToolTip = 'Specifies the Document No.';
                    }
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                        ToolTip = 'Specifies the Posted Document No.';
                    }
                }
                group(Control5079206)
                {
                    ShowCaption = false;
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
                    field("Receiver Name"; Rec."Receiver Name")
                    {
                        ToolTip = 'Specifies the Receiver Name.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ToolTip = 'Specifies the Sender ID.';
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
                    ToolTip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ToolTip = 'Specifies the GLN Vendor (internal).';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ToolTip = 'Specifies the GLN Participant Name.';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ToolTip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                    ToolTip = 'Specifies the Delivery Receipt Date (internal).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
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
                    ToolTip = 'Specifies the File Name.';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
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
                begin
                    // BEDAV OL CZ 14.11.14
                    PostedWhseReceiptHeader_LT.Reset();
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header"); //Statt: SetRange("Created from IN DESADV",true); BEDAV BL 27.05.2016
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source No", Rec."No."); //Statt: SetRange("IN DESADV No.","No."); //BEDAV BL 27.05.2016
                    if not PostedWhseReceiptHeader_LT.IsEmpty() then
                        Page.Run(0, PostedWhseReceiptHeader_LT);
                end;
            }
            action("Öffne Geb. Wareneingänge")
            {
                Caption = 'Open posted Whse. Receipts';
                ToolTip = 'Open posted Whse. Receipts';
                Image = OpenJournal;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Open posted Whse. Receipts';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
                begin
                    // BEDAV OL CZ 14.11.14
                    PostedWhseReceiptHeader_LT.Reset();
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header"); //Statt: SetRange("Created from IN DESADV",true); BEDAV BL 27.05.2016
                    PostedWhseReceiptHeader_LT.SetRange("BET FN Source No", Rec."No."); //Statt: SetRange("IN DESADV No.","No."); //BEDAV BL 27.05.2016
                    if not PostedWhseReceiptHeader_LT.IsEmpty() then
                        Page.Run(0, PostedWhseReceiptHeader_LT);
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
#pragma warning disable AL0432
                actionref("Öffne Geb. Wareneingänge_Promoted"; "Öffne Geb. Wareneingänge")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Open posted Whse. Receipts';
                    ObsoleteTag = '21.4';
                }
#pragma warning restore AL0432
                actionref("Open posted Whse. Receipts_Promoted"; "Open posted Whse. Receipts")
                {
                }
            }
        }
    }
}