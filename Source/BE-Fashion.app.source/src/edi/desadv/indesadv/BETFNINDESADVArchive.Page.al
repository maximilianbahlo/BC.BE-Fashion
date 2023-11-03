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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079200)
                {
                    ShowCaption = false;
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
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document was manually archived.';
                    }
                    field("Date Archived"; Rec."Date Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Time Archived"; Rec."Time Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                    field("Archived By"; Rec."Archived By")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the archiving user.';
                    }
                    field("Version No."; Rec."Version No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Version No.';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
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
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Posted Document No.';
                    }
                }
                group(Control5079206)
                {
                    ShowCaption = false;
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
                    field("Receiver Name"; Rec."Receiver Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver Name.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control1000000042; "BET FN IN DESADV Archive Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date (internal).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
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
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open posted Whse. Receipts")
            {
                ApplicationArea = All;
                Caption = 'Open posted Whse. Receipts';
                Tooltip = 'Open posted Whse. Receipts.';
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
                ApplicationArea = All;
                Caption = 'Open posted Whse. Receipts';
                Tooltip = 'Open posted Whse. Receipts';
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
        area(navigation)
        {
            group("&IN DESADV Archive")
            {
                Caption = 'IN DESADV Archive';
                Visible = false;
                action("Correction Protocol")
                {
                    ApplicationArea = All;
                    Caption = 'Correction Protocol';
                    Tooltip = 'Correction Protocol';
                    Image = InteractionLog;
                    RunObject = Page "BET FN IN DESADV Cor Prot";
                    RunPageLink = "IN DESADV No." = field("No.");
                    RunPageView = sorting("Source No.");
                }
            }
            action(VERPAC)
            {
                ApplicationArea = All;
                Caption = 'VERPAC';
                Tooltip = 'VERPAC';
                Image = List;
                RunObject = Page "BET FN VERPAC";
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