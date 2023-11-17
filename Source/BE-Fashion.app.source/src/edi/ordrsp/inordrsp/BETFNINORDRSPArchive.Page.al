/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079481 "BET FN IN ORDRSP Archive"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDRSP Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDRSP Hdr Archive";
    UsageCategory = None;
    ApplicationArea = All;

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
                group(Control5079204)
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
                        ToolTip = 'Specifies the user that has archived the document.';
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
                    field("Document Type"; Rec."Document Type")
                    {
                        ToolTip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ToolTip = 'Specifies the Document No.';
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
                    ToolTip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ToolTip = 'Specifies the GLN Participant Name.';
                }
                field("GLN Vendor (internal)"; Rec."GLN Vendor (internal)")
                {
                    ToolTip = 'Specifies the GLN Vendor (internal).';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ToolTip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("Currency Factor (internal)"; Rec."Currency Factor (internal)")
                {
                    ToolTip = 'Specifies the Currency Factor (internal).';
                }
                field("Order Response No. (internal)"; Rec."Order Response No. (internal)")
                {
                    ToolTip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; Rec."Order Response Date (internal)")
                {
                    ToolTip = 'Specifies the Order Response Date (internal).';
                }
                field("Vendor Order No. (internal)"; Rec."Vendor Order No. (internal)")
                {
                    ToolTip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Customer Order No. (internal)"; Rec."Customer Order No. (internal)")
                {
                    ToolTip = 'Specifies the Customer Order No. (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; Rec."Create Purch. Order")
                {
                    ToolTip = 'Specifies if a purchase order should be created.';
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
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
                    // BEDAV OL CZ 14.11.14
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