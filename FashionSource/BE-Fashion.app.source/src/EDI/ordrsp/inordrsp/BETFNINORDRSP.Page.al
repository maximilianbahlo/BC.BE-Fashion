/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079478 "BET FN IN ORDRSP"
{

    Caption = 'IN ORDRSP';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDRSP Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Partner" = r,
                      tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN ORDRSP Header" = r;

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
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                    }
                }
                group(Control5079211)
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
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        Editable = false;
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
            part(Control1000000042; "BET FN IN ORDRSP Subpage")
            {
                SubPageLink = "Document No." = field("No.");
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
                field("<EDI Partner Description>"; Rec."GLN Vendor (internal)")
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
                    Editable = CreatePurchOrderEditable_G;
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                Provider = Control1000000042;
                SubPageLink = GLN = field("GLN Vendor"),
                              "SourceType" = const(Vendor);
            }
            part("EDI Error Code Header FactBox"; "BET FN EDI Error Codes Assgd")
            {
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = const(5079469),
                              "Source No." = field("No."),
                              "Source Line No." = const(0);
            }
            part("EDI Error Code Subfrom FactBox"; "BET FN EDI Error Codes Assgd")
            {
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = const(5079470),
                              "Source No." = field("Document No."),
                              "Source Line No." = field("Line No.");
            }
            part("EDI Item Information"; "BET FN EDI GTIN Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = "Reference No." = field("EAN (internal)");
                SubPageView = where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            }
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
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN ORDRSP")
                {
                    Caption = 'Check IN ORDRSP';
                    ToolTip = 'Check IN ORDRSP';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //INORDRSPMgt_LC.CheckINORDRSP(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("ORDRSP Message name");

                            BETFNINORDRSPHeader := Rec;
                            BETFNINORDRSPHeader.SetRecFilter();

                            RecordVariant := BETFNINORDRSPHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."ORDRSP Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Process IN ORDRSP")
                {
                    Caption = 'Process IN ORDRSP';
                    ToolTip = 'Process IN ORDRSP';
                    Image = New;
                    ShortcutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        RecordVariant: Variant;
                    begin
                        //INORDRSPMgt_LC.StartProcessInORDRSP(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("ORDRSP Message name");

                        BETFNINORDRSPHeader := Rec;
                        BETFNINORDRSPHeader.SetRecFilter();
                        RecordVariant := BETFNINORDRSPHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."ORDRSP Message name", RecordVariant, false, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually.';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INORDRSPHeader_LT: Record "BET FN IN ORDRSP Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                        RecRef_LTR.GetTable(INORDRSPHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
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

                actionref("Check &IN ORDRSP_Promoted"; "Check &IN ORDRSP")
                {
                }
                actionref("&Process IN ORDRSP_Promoted"; "&Process IN ORDRSP")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        GetEdiPartner();
        CreatePurchOrderEditable_G := not EDIPartner_GT."IN ORDRSP Create Purch. Order";
    end;

    var
        EDIPartner_GT: Record "BET FN EDI Partner";
        CreatePurchOrderEditable_G: Boolean;

    procedure GetEdiPartner()
    begin
        if EDIPartner_GT.Code <> Rec."EDI Partner Code" then
            if EDIPartner_GT.Get(Rec."EDI Partner Code") then;
    end;
}