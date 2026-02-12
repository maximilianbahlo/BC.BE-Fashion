/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079481 "BET FN IN ORDRSP Archive"
{

    Caption = 'IN ORDRSP Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDRSP Hdr Archive";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Purchase Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079203)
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
                group(Control5079204)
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
                    field("Document Type"; Rec."Document Type")
                    {
                    }
                    field("Document No."; Rec."Document No.")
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
            part(Control1000000042; "BET FN IN ORDRSP Arch Subpage")
            {
                Editable = false;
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
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("Currency Factor (internal)"; Rec."Currency Factor (internal)")
                {
                }
                field("Order Response No. (internal)"; Rec."Order Response No. (internal)")
                {
                }
                field("Order Response Date (internal)"; Rec."Order Response Date (internal)")
                {
                }
                field("Vendor Order No. (internal)"; Rec."Vendor Order No. (internal)")
                {
                }
                field("Customer Order No. (internal)"; Rec."Customer Order No. (internal)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; Rec."Create Purch. Order")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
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
            group(Information)
            {
                Caption = 'Information';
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
            action("Open Document")
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
                Image = OpenJournal;

                trigger OnAction()
                var
                    PurchaseHeader_LT: Record "Purchase Header";
                    FashionPurchaseOrder_LP: Page "Purchase Order";
                begin
                    PurchaseHeader_LT.Reset();
                    PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN ORDRSP Header");
                    PurchaseHeader_LT.SetRange("BET FN Source Subtype", 0);
                    PurchaseHeader_LT.SetRange("BET FN Source No", Rec."No.");
                    if PurchaseHeader_LT.FindSet() then begin
                        Clear(FashionPurchaseOrder_LP);
                        FashionPurchaseOrder_LP.SetTableView(PurchaseHeader_LT);
                        FashionPurchaseOrder_LP.Run();
                    end;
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
        }
    }
}