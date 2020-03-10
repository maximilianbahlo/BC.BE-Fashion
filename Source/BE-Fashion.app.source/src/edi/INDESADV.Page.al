page 5079493 "IN DESADV"
{
    // BEDAV BL 27.05.2016 : Aktion "Öffne zugehörige Wareneingänge" angepasst
    // BEDAV BL 02.02.2017 : Layout

    Caption = 'IN DESADV';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "IN DESADV Header";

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
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                        Editable = false;
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079209)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                    field("Posted Document No."; "Posted Document No.")
                    {
                    }
                }
                group(Control5079208)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; "Message Name")
                    {
                        Editable = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("Receiver Name"; "Receiver Name")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control1000000042; "IN DESADV Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("Delivery Receipt No. (int.)"; "Delivery Receipt No. (int.)")
                {
                }
                field("Delivery Receipt Date (int.)"; "Delivery Receipt Date (int.)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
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
                    Editable = false;
                }
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("Event No."; "Event No.")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part("EDI Sender Information"; "EDI Participant FactBox")
            {
                Caption = 'EDI Sender Information';
                Provider = Control1000000042;
                SubPageLink = GLN = FIELD("GLN Vendor"),
                              "Source Type" = CONST(Vendor);
            }
            part("EDI Error Code Header FactBox"; "EDI Error Codes Assgined")
            {
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = CONST(5079481),
                              "Source No." = FIELD("No.");
            }
            part("EDI Error Code Line FactBox"; "EDI Error Codes Assgined")
            {
                Caption = 'EDI Error Code Line FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = CONST(5079482),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            part("EDI Item Information"; "EDI Item Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = Code = FIELD("EAN (internal)");
            }
            part(Control71507; "Fashion Item Detail Part")
            {
                Provider = Control1000000042;
                SubPageLink = "No." = FIELD("Item No. (internal)"),
                              "Variant Filter" = FIELD(FILTER("Variant Code (internal)")),
                              "Location Filter" = FIELD(FILTER("Location Code (internal)"));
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
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Check &IN DESADV")
                {
                    Caption = 'Check &IN DESADV';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                        CreateConversionQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionQst, false, TableCaption(), "No.") then
                            INDESADVMgt_LC.CheckINDESADV(Rec);
                    end;
                }
                action("&Verarbeite IN DESADV")
                {
                    Caption = '&Verarbeite IN DESADV';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                        ProcesQst: Label 'Process %1 %2?', Comment = '%1 %2';
                    begin
                        if Confirm(ProcesQst, false, TableCaption(), "No.") then
                            INDESADVMgt_LC.StartProcessInDESADV(Rec, false);
                    end;
                }
                action("Create manual Purchase Orders")
                {
                    Caption = 'Create manual Purchase Orders';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+3';

                    trigger OnAction()
                    var
                        INDESADVMgt_LC: Codeunit "IN DESADV Mgt.";
                        CreateManPurchOrderLinesQst: Label 'Create manual Purchase Order Lines?';
                    begin
                        if Confirm(CreateManPurchOrderLinesQst, false) then
                            INDESADVMgt_LC.StartManualProcessInDESADVforPurchaseOrder(Rec);
                    end;
                }
                action("4 - Open Whse. Receipts Assigned")
                {
                    Caption = '4 - Open Whse. Receipts Assigned';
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
                        WarehouseReceiptHeader_LT.SetRange("Source Type", Database::"IN DESADV Header"); //Statt: SETRANGE("Created from IN DESADV",TRUE); // BEDAV BL 27.05.2016
                        WarehouseReceiptHeader_LT.SetRange("Source No.", "No."); // statt: SETRANGE("IN DESADV No.","No."); //BEDAV BL 27.05.2016

                        Clear(WarehouseReceipts_LP);
                        WarehouseReceipts_LP.SetTableView(WarehouseReceiptHeader_LT);
                        WarehouseReceipts_LP.Run();
                    end;
                }
                action("&Beleg manuell archivieren")
                {
                    Caption = '&Beleg manuell archivieren';
                    Image = DeleteAllBreakpoints;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    var
                        INDESADVHeader_LT: Record "IN DESADV Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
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
                Caption = 'VERPAC';
                Image = List;
                RunObject = Page VERPAC;
                RunPageLink = "Document No." = FIELD("No.");
            }
        }
    }
}

