/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079467 "BET FN IN SLSRPT"
{
    // BEDAV BL 01.02.2017 : Page Layout angeglichen
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN SLSRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN SLSRPT Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                group(Control5079230)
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
                group(Control5079229)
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
                group(Control5079231)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ToolTip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ToolTip = 'Specifies the Message Name.';
                        Editable = false;
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        ToolTip = 'Specifies the Message Version.';
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ToolTip = 'Specifies the Message Release.';
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ToolTip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ToolTip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control31; "BET FN IN SLSRPT Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ToolTip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                    ToolTip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    ToolTip = 'Specifies the GLN Receiver/Supplier.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ToolTip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ToolTip = 'Specifies the Document Date (internal).';
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                    ToolTip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                    ToolTip = 'Specifies the Sales Period End (internal).';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                    ToolTip = 'Specifies the New Posting Date.';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("SLSRPT Proccesing Type"; Rec."SLSRPT Proccesing Type")
                {
                    ToolTip = 'Specifies the SLSRPT Proccesing Type.';
                }
                field("Create Inv. per Sell-to Cust."; Rec."Create Inv. per Sell-to Cust.")
                {
                    ToolTip = 'Specifies if invoices are created per Sell-to Customer.';
                }
                field("SLSRPT Invoice Posting Date"; Rec."SLSRPT Invoice Posting Date")
                {
                    ToolTip = 'Specifies the SLSRPT Invoice Posting Date.';
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                    ToolTip = 'Specifies if a return order is mandatory.';
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                    Editable = false;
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
        area(Navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                ToolTip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = page "Sales List";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                ToolTip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                ToolTip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                ToolTip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN SLSRPT")
                {
                    Caption = 'Check IN SLSRPT';
                    ToolTip = 'Check IN SLSRPT';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //INSLSRPTMgt_LC.CheckINSLSRPT(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("SLSRPT Message name");

                            BETFNINSLSRPTHeader := Rec;
                            BETFNINSLSRPTHeader.SetRecFilter();

                            RecordVariant := BETFNINSLSRPTHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."SLSRPT Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Verarbeite IN SLSRPT")
                {
                    Caption = 'Verarbeite IN SLSRPT';
                    ToolTip = 'Verarbeite IN SLSRPT';
                    Image = New;
                    ShortcutKey = 'Ctrl+2';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22600 Pending removal - action will be replaced by new action Process IN SLSRPT';
                    ObsoleteTag = '21.3';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                        RecordVariant: Variant;
                    begin
                        //INSLSRPTMgt_LC.StartProcessInSLSRPT(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");

                        BETFNINSLSRPTHeader := Rec;
                        BETFNINSLSRPTHeader.SetRecFilter();

                        RecordVariant := BETFNINSLSRPTHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."SLSRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("&Process IN SLSRPT")
                {
                    Caption = 'Process IN SLSRPT';
                    ToolTip = 'Process IN SLSRPT';
                    Image = New;
                    ShortcutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNINSLSRPTHeader: Record "BET FN IN SLSRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        INSLSRPTMgt_LC: Codeunit "BET FN IN SLSRPT Mgt";
                        RecordVariant: Variant;
                    begin
                        //INSLSRPTMgt_LC.StartProcessInSLSRPT(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("SLSRPT Message name");

                        BETFNINSLSRPTHeader := Rec;
                        BETFNINSLSRPTHeader.SetRecFilter();

                        RecordVariant := BETFNINSLSRPTHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."SLSRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("Archie Document manually")
                {
                    Caption = 'Archie Document manually';
                    ToolTip = 'Archie Document manually';
                    Image = DeleteAllBreakpoints;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Archive Document manually';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                        RecRef_LTR.GetTable(INSLSRPTHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually.';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INSLSRPTHeader_LT: Record "BET FN IN SLSRPT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                        RecRef_LTR.GetTable(INSLSRPTHeader_LT);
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
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Check &IN SLSRPT_Promoted"; "Check &IN SLSRPT")
                {
                }
#pragma warning disable AL0432
                actionref("&Verarbeite IN SLSRPT_Promoted"; "&Verarbeite IN SLSRPT")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22600 Pending removal - action will be replaced by new action Process IN SLSRPT';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("&Process IN SLSRPT_Promoted"; "&Process IN SLSRPT")
                {
                }
                actionref("Sales Orders / Return Orders_Promoted"; "Sales Orders / Return Orders")
                {
                }
                actionref("Posted Shipments_Promoted"; "Posted Shipments")
                {
                }
                actionref("Posted Sales Invoice_Promoted"; "Posted Sales Invoice")
                {
                }
                actionref("Posted Return Receipts_Promoted"; "Posted Return Receipts")
                {
                }
                actionref("Posted Credit Memos_Promoted"; "Posted Credit Memos")
                {
                }
            }
        }
    }
}