/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079433 "BET FN IN DESADV Archive List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = R;
    ApplicationArea = All;
    Caption = 'IN DESADV Archives';
    CardPageId = "BET FN IN DESADV Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN DESADV Header Arch";
    UsageCategory = History;
    Extensible = true;
    Permissions = tabledata "Posted Whse. Receipt Header" = r;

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
                field(Description; Rec.Description)
                {
                }
                field("Version No."; Rec."Version No.")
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
                field("Posted Document No."; Rec."Posted Document No.")
                {
                }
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
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Visible = false;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                }
                field("Delivery Receipt No. (int.)"; Rec."Delivery Receipt No. (int.)")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Delivery Receipt Date (int.)"; Rec."Delivery Receipt Date (int.)")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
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
                field("Receiver Name"; Rec."Receiver Name")
                {
                }
                field("ID Sender"; Rec."ID Sender")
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