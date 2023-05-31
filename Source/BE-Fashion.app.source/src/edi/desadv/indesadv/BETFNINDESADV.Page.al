/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079493 "BET FN IN DESADV"
{
    // BEDAV BL 27.05.2016 : Aktion "Öffne zugehörige Wareneingänge" angepasst
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN DESADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN DESADV Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079207)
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
                        Tooltip = 'Specifies if document has an error.';
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079209)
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
                        Tooltip = 'Specifies the number of the last created warehouse receipt.';
                    }
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the number of the last posted warehouse receipt.';
                    }
                }
                group(Control5079208)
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
            part(Control1000000042; "BET FN IN DESADV Subpage")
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
                    Editable = false;
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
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
                SubPageLink = "Source Type" = CONST(5079481),
                              "Source No." = FIELD("No.");
            }
            part("EDI Error Code Line FactBox"; "BET FN EDI Error Codes Assgd")
            {
                ApplicationArea = All;
                Caption = 'EDI Error Code Line FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = CONST(5079482),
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
            part(Control71507; "BET FN Fashion Item Dtl Part")
            {
                ApplicationArea = All;
                Provider = Control1000000042;
                SubPageLink = "No." = FIELD("Item No. (internal)"),
                              "Variant Filter" = FIELD(FILTER("Variant Code (internal)")),
                              "Location Filter" = FIELD(FILTER("Location Code (internal)"));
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
                action("Check &IN DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'Check IN DESADV';
                    ToolTip = 'Check IN DESADV';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        RecordVariant: Variant;
                        CreateConversionQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionQst, false, Rec.TableCaption(), Rec."No.") then begin
                            //INDESADVMgt_LC.CheckINDESADV(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("DESADV Message name");

                            BETFNINDESADVHeader := Rec;
                            BETFNINDESADVHeader.SetRecFilter();

                            RecordVariant := BETFNINDESADVHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Verarbeite IN DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'Verarbeite IN DESADV';
                    ToolTip = 'Verarbeite IN DESADV';
                    Image = New;
                    ShortCutKey = 'Ctrl+2';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Process IN DESADV';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        RecordVariant: Variant;
                        ProcesQst: Label 'Process %1 %2?', Comment = '%1 %2';
                    begin
                        if Confirm(ProcesQst, false, Rec.TableCaption(), Rec."No.") then begin
                            // INDESADVMgt_LC.StartProcessInDESADV(Rec, false);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("DESADV Message name");

                            BETFNINDESADVHeader := Rec;
                            BETFNINDESADVHeader.SetRecFilter();

                            RecordVariant := BETFNINDESADVHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("Process IN DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'Process IN DESADV';
                    Tooltip = 'Process IN DESADV.';
                    Image = New;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINDESADVHeader: Record "BET FN IN DESADV Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        RecordVariant: Variant;
                        ProcesQst: Label 'Process %1 %2?', Comment = '%1 %2';
                    begin
                        if Confirm(ProcesQst, false, Rec.TableCaption(), Rec."No.") then begin
                            //INDESADVMgt_LC.StartProcessInDESADV(Rec, false);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("DESADV Message name");

                            BETFNINDESADVHeader := Rec;
                            BETFNINDESADVHeader.SetRecFilter();

                            RecordVariant := BETFNINDESADVHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."DESADV Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("Create manual Purchase Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Create manual Purchase Orders';
                    Tooltip = 'Create manual Purchase Orders';
                    Image = CreateDocument;
                    ShortCutKey = 'Ctrl+3';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        CreateManPurchOrderLinesQst: Label 'Create manual Purchase Order Lines?';
                    begin
                        if Confirm(CreateManPurchOrderLinesQst, false) then
                            INDESADVMgt_LC.StartManualProcessInDESADVforPurchaseOrder(Rec);
                    end;
                }
                action("4 - Open Whse. Receipts Assigned")
                {
                    ApplicationArea = All;
                    Caption = '4 - Open Whse. Receipts Assigned';
                    Tooltip = '4 - Open Whse. Receipts Assigned';
                    Image = OpenJournal;
                    ShortCutKey = 'Ctrl+4';

                    trigger OnAction()
                    var
                        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
                        WarehouseReceipts_LP: Page "Warehouse Receipts";
                    begin
                        WarehouseReceiptHeader_LT.Reset();
                        WarehouseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header"); //Statt: SETRANGE("Created from IN DESADV",true); // BEDAV BL 27.05.2016
                        WarehouseReceiptHeader_LT.SetRange("BET FN Source No", Rec."No."); // statt: SETRANGE("IN DESADV No.","No."); //BEDAV BL 27.05.2016

                        Clear(WarehouseReceipts_LP);
                        WarehouseReceipts_LP.SetTableView(WarehouseReceiptHeader_LT);
                        WarehouseReceipts_LP.Run();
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
                        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                        RecRef_LTR.GetTable(INDESADVHeader_LT);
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
                        INDESADVHeader_LT: Record "BET FN IN DESADV Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INDESADVHeader_LT);
                        RecRef_LTR.GetTable(INDESADVHeader_LT);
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
        area(navigation)
        {
            action(VERPAC)
            {
                ApplicationArea = All;
                Caption = 'VERPAC';
                Tooltip = 'VERPAC';
                Image = List;
                RunObject = Page "BET FN VERPAC";
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN DESADV_Promoted"; "Check &IN DESADV")
                {
                }
                actionref("&Verarbeite IN DESADV_Promoted"; "&Verarbeite IN DESADV")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Process IN DESADV';
                    ObsoleteTag = '21.4';
                }
                actionref("Process IN DESADV_Promoted"; "Process IN DESADV")
                {
                }
                actionref("Create manual Purchase Orders_Promoted"; "Create manual Purchase Orders")
                {
                }
                actionref("4 - Open Whse. Receipts Assigned_Promoted"; "4 - Open Whse. Receipts Assigned")
                {
                }
            }
        }
    }
}