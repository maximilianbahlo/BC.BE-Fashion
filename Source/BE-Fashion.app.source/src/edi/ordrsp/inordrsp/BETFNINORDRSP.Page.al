/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079478 "BET FN IN ORDRSP"
{
    // BEDAV BL 02.02.2017 : Layout angepasst

    Caption = 'IN ORDRSP';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDRSP Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079203)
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
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079211)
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
                    field("Document Type"; Rec."Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                    }
                }
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                        Editable = false;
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
            part(Control1000000042; "BET FN IN ORDRSP Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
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
                field("GLN Participant Name"; Rec."GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
                field("<EDI Partner Description>"; Rec."GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Currency Factor (internal)"; Rec."Currency Factor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (internal).';
                }
                field("Order Response No. (internal)"; Rec."Order Response No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; Rec."Order Response Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date (internal).';
                }
                field("Vendor Order No. (internal)"; Rec."Vendor Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Customer Order No. (internal)"; Rec."Customer Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No. (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; Rec."Create Purch. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order should be created.';
                    Editable = CreatePurchOrderEditable_G;
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part("EDI Sender Information"; "BET FN EDI Participant FactBox")
            {
                ApplicationArea = All;
                Caption = 'EDI Sender Information';
                Provider = Control1000000042;
                SubPageLink = GLN = FIELD("GLN Vendor"),
                              "Source Type" = CONST(Vendor);
            }
            part("EDI Error Code Header FactBox"; "BET FN EDI Error Codes Assgd")
            {
                ApplicationArea = All;
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = CONST(5079469),
                              "Source No." = FIELD("No."),
                              "Source Line No." = CONST(0);
            }
            part("EDI Error Code Subfrom FactBox"; "BET FN EDI Error Codes Assgd")
            {
                ApplicationArea = All;
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = CONST(5079470),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            part("EDI Item Information"; "BET FN EDI Item Information")
            {
                ApplicationArea = All;
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = Code = FIELD("EAN (internal)");
            }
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
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'Check IN ORDRSP';
                    ToolTip = 'Check IN ORDRSP';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
                        RecordVariant: Variant;
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionsQst, false, Rec.TableCaption(), Rec."No.") then begin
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
                action("&Verarbeite IN ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'Verarbeite IN ORDRSP';
                    ToolTip = 'Verarbeite IN ORDRSP';
                    Image = New;
                    ShortCutKey = 'Ctrl+2';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22596 Pending removal - action will be replaced by new action Process IN ORDRSP';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        RecordVariant: Variant;
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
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
                action("&Process IN ORDRSP")
                {
                    ApplicationArea = All;
                    Caption = 'Process IN ORDRSP';
                    ToolTip = 'Process IN ORDRSP';
                    Image = New;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINORDRSPHeader: Record "BET FN IN ORDRSP Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        RecordVariant: Variant;
                        INORDRSPMgt_LC: Codeunit "BET FN IN ORDRSP Mgt";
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
                action("&Beleg manuell archivieren")
                {
                    ApplicationArea = All;
                    Caption = 'Beleg manuell archivieren';
                    ToolTip = 'Beleg manuell archivieren';
                    Image = DeleteAllBreakpoints;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Archive Document manually';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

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
                action("Archive Document manually")
                {
                    ApplicationArea = All;
                    Caption = 'Archive Document manually';
                    Tooltip = 'Archive Document manually.';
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN ORDRSP_Promoted"; "Check &IN ORDRSP")
                {
                }
                actionref("&Verarbeite IN ORDRSP_Promoted"; "&Verarbeite IN ORDRSP")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22596 Pending removal - action will be replaced by new action Process IN ORDRSP';
                    ObsoleteTag = '21.3';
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