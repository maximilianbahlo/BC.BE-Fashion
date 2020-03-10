page 5079467 "IN SLSRPT"
{
    // BEDAV BL 01.02.2017 : Page Layout angeglichen
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN SLSRPT';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN SLSRPT Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                group(Control5079230)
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
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079229)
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
                group(Control5079231)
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
                    field("Message Version"; "Message Version")
                    {
                    }
                    field("Message Release"; "Message Release")
                    {
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control31; "IN SLSRPT Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                Editable = false;
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Salesreport No."; "Salesreport No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                }
                field("Sales Period End"; "Sales Period End")
                {
                }
                field("GLN Sender/Seller"; "GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; "GLN Receiver/Supplier")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Document Date (internal)"; "Document Date (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("New Posting Date"; "New Posting Date")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("SLSRPT Proccesing Type"; "SLSRPT Proccesing Type")
                {
                }
                field("Create Inv. per Sell-to Cust."; "Create Inv. per Sell-to Cust.")
                {
                }
                field("SLSRPT Invoice Posting Date"; "SLSRPT Invoice Posting Date")
                {
                }
                field("Return Order Mandatory"; "Return Order Mandatory")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("File Name"; "File Name")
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
        area(navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                Image = "Order";
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales List";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                Image = SalesShipment;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                Image = ReturnReceipt;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                Image = CreditMemo;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Check &IN SLSRPT")
                {
                    Caption = 'Check &IN SLSRPT';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionsQst, false, TableCaption(), "No.") then
                            INSLSRPTMgt_LC.CheckINSLSRPT(Rec);
                    end;
                }
                action("&Verarbeite IN SLSRPT")
                {
                    Caption = '&Verarbeite IN SLSRPT';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        INSLSRPTMgt_LC: Codeunit "IN SLSRPT Mgt.";
                    begin
                        INSLSRPTMgt_LC.StartProcessInSLSRPT(Rec, false);
                    end;
                }
                action("Archie Document manually")
                {
                    Caption = 'Archie Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        INSLSRPTHeader_LT: Record "IN SLSRPT Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(INSLSRPTHeader_LT);
                        RecRef_LTR.GetTable(INSLSRPTHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
            }
        }
    }
}

