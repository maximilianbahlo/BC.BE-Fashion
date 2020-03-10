page 5079478 "IN ORDRSP"
{
    // BEDAV BL 02.02.2017 : Layout angepasst

    Caption = 'IN ORDRSP';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "IN ORDRSP Header";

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
                group(Control5079211)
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
                    field("Document Type"; "Document Type")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                }
                group(Control5079204)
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
            part(Control1000000042; "IN ORDRSP Subform")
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
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("<EDI Partner Description>"; "GLN Vendor (internal)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Currency Factor (internal)"; "Currency Factor (internal)")
                {
                }
                field("Order Response No. (internal)"; "Order Response No. (internal)")
                {
                }
                field("Order Response Date (internal)"; "Order Response Date (internal)")
                {
                }
                field("Vendor Order No. (internal)"; "Vendor Order No. (internal)")
                {
                }
                field("Customer Order No. (internal)"; "Customer Order No. (internal)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; "Create Purch. Order")
                {
                    Editable = CreatePurchOrderEditable_G;
                }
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
                SubPageLink = "Source Type" = CONST(5079469),
                              "Source No." = FIELD("No."),
                              "Source Line No." = CONST(0);
            }
            part("EDI Error Code Subfrom FactBox"; "EDI Error Codes Assgined")
            {
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = CONST(5079470),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            part("EDI Item Information"; "EDI Item Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = Code = FIELD("EAN (internal)");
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
                action("Check &IN ORDRSP")
                {
                    Caption = 'Check &IN ORDRSP';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionsQst, false, TableCaption(), "No.") then
                            INORDRSPMgt_LC.CheckINORDRSP(Rec);
                    end;
                }
                action("&Verarbeite IN ORDRSP")
                {
                    Caption = '&Verarbeite IN ORDRSP';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INORDRSPMgt_LC: Codeunit "IN ORDRSP Mgt.";
                    begin
                        INORDRSPMgt_LC.StartProcessInORDRSP(Rec, false);
                    end;
                }
                action("&Beleg manuell archivieren")
                {
                    Caption = '&Beleg manuell archivieren';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INORDRSPHeader_LT: Record "IN ORDRSP Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INORDRSPHeader_LT);
                        RecRef_LTR.GetTable(INORDRSPHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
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
        EDIPartner_GT: Record "EDI Partner";
        CreatePurchOrderEditable_G: Boolean;

    [Scope('OnPrem')]
    procedure GetEdiPartner()
    begin
        if EDIPartner_GT.Code <> "EDI Partner Code" then
            if EDIPartner_GT.Get("EDI Partner Code") then;
    end;
}

