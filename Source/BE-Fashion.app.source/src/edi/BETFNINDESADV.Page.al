/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079493 "BET FN IN DESADV"
{
    // BEDAV BL 27.05.2016 : Aktion "Öffne zugehörige Wareneingänge" angepasst
    // BEDAV BL 02.02.2017 : Layout

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'IN DESADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN DESADV Header";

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
                    field("No."; "No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Has Error"; "Has Error")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if document has an error.';
                        Editable = false;
                    }
                    field("Error Text"; "Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079209)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Document has been created.';
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Date.';
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Time.';
                    }
                    field("Document No."; "Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                    }
                    field("Posted Document No."; "Posted Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Posted Document No.';
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; "Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                        Editable = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("Receiver Name"; "Receiver Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver Name.';
                    }
                    field("ID Sender"; "ID Sender")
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
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No. (internal).';
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt Date (internal).';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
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
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("Event No."; "Event No.")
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
                Caption = 'F&unctions';
                action("Check &IN DESADV")
                {
                    ApplicationArea = All;
                    Caption = 'Check &IN DESADV';
                    Tooltip = 'Check &IN DESADV';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        CreateConversionQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionQst, false, TableCaption(), "No.") then
                            INDESADVMgt_LC.CheckINDESADV(Rec);
                    end;
                }
                action("&Verarbeite IN DESADV")
                {
                    ApplicationArea = All;
                    Caption = '&Verarbeite IN DESADV';
                    Tooltip = '&Verarbeite IN DESADV';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
                        ProcesQst: Label 'Process %1 %2?', Comment = '%1 %2';
                    begin
                        if Confirm(ProcesQst, false, TableCaption(), "No.") then
                            INDESADVMgt_LC.StartProcessInDESADV(Rec, false);
                    end;
                }
                action("Create manual Purchase Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Create manual Purchase Orders';
                    Tooltip = 'Create manual Purchase Orders';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+4';

                    trigger OnAction()
                    var
                        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
                        WarehouseReceipts_LP: Page "Warehouse Receipts";
                    begin
                        WarehouseReceiptHeader_LT.Reset();
                        WarehouseReceiptHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN DESADV Header"); //Statt: SETRANGE("Created from IN DESADV",TRUE); // BEDAV BL 27.05.2016
                        WarehouseReceiptHeader_LT.SetRange("BET FN Source No", "No."); // statt: SETRANGE("IN DESADV No.","No."); //BEDAV BL 27.05.2016

                        Clear(WarehouseReceipts_LP);
                        WarehouseReceipts_LP.SetTableView(WarehouseReceiptHeader_LT);
                        WarehouseReceipts_LP.Run();
                    end;
                }
                action("&Beleg manuell archivieren")
                {
                    ApplicationArea = All;
                    Caption = '&Beleg manuell archivieren';
                    Tooltip = '&Beleg manuell archivieren';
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
    }
}

