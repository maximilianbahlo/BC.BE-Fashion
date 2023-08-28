/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079472 "BET FN IN INVRPT"
{
    // BEDAV BL 17.01.2017 : "Bill-to Address Code" gelöscht, nicht mehr verwendet (#815)
    // BEDAV BL 01.02.2017 : Layout angleichen
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVRPT';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVRPT Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079223)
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
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079245)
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
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Version.';
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control31; "BET FN IN INVRPT Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Visible = false;
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                    Visible = false;
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
                field("GLN Location"; Rec."GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                    Visible = false;
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Receiving Branch.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("Transfer-From Loc. Code (int.)"; Rec."Transfer-From Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-From Loc. Code (internal).';
                }
                field("Transfer-To Loc. Code (int.)"; Rec."Transfer-To Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-To Loc. Code (internal).';
                }
                field("Transfer Date (internal)"; Rec."Transfer Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date (internal).';
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Posting Date.';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Process Inventory"; Rec."Process Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Inventory.';
                }
                field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Location Code Branch.';
                }
                field("Transit Location Code Central"; Rec."Transit Location Code Central")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Location Code Central.';
                }
                field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Multiple INVRPTs allowed.';
                }
                field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Lines without Phys. Inv.';
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the transfer was processed.';
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Transit Transfer is processed.';
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inventory Correction is processed.';
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Returned Quantity is processed.';
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inventory Withdraw is processed.';
                }
                field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if INVRPT Correction is posted as Sale.';
                }
                field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if INVRPT Returns to vendor are posted immediately.';
                }
                field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if INVRPT Inventory is posted immediately.';
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a return order is mandatory.';
                }
                field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a return order is used for negative withdrawings.';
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
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079235; "BET FN IN INVRPT Stats FactB")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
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
        area(navigation)
        {
            action("Sales Orders / Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders / Return Orders';
                Tooltip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = Page "Sales List";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Shipments';
                Tooltip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Sales Invoice")
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoice';
                Tooltip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Return Receipts")
            {
                ApplicationArea = All;
                Caption = 'Posted Return Receipts';
                Tooltip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                Tooltip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Phys. Inventory Orders")
            {
                ApplicationArea = All;
                Caption = 'Phys. Inventory Orders';
                Tooltip = 'Phys. Inventory Orders';
                Image = PhysicalInventory;
                RunObject = Page "Physical Inventory Orders";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Phys. Inventory Orders")
            {
                ApplicationArea = All;
                Caption = 'Posted Phys. Inventory Orders';
                Tooltip = 'Posted Phys. Inventory Orders';
                Image = PhysicalInventoryLedger;
                RunObject = Page "Posted Phys. Invt. Order List";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN INVRPT")
                {
                    ApplicationArea = All;
                    Caption = 'Check IN INVRPT';
                    ToolTip = 'Check IN INVRPT';
                    Image = Approve;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                        RecordVariant: Variant;
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionsQst, false, Rec.TableCaption(), Rec."No.") then begin
                            //ININVRPTMgt_LC.CheckININVRPT(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("INVRPT Message name");

                            BETFNININVRPTHeader := Rec;
                            BETFNININVRPTHeader.SetRecFilter();

                            RecordVariant := BETFNININVRPTHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVRPT Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("Process IN INVRPT")
                {
                    ApplicationArea = All;
                    Caption = 'Process IN INVRPT';
                    Tooltip = 'Process IN INVRPT';
                    Image = New;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                        RecordVariant: Variant;
                    begin
                        //ININVRPTMgt_LC.StartProcessInInvrpt(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVRPT Message name");

                        BETFNININVRPTHeader := Rec;
                        BETFNININVRPTHeader.SetRecFilter();

                        RecordVariant := BETFNININVRPTHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVRPT Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("Archive Document manually")
                {
                    ApplicationArea = All;
                    Caption = 'Archive Document manually';
                    Tooltip = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        ININVRPTHeader_LT: Record "BET FN IN INVRPT Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTHeader_LT);
                        RecRef_LTR.GetTable(ININVRPTHeader_LT);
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

                actionref("Check &IN INVRPT_Promoted"; "Check &IN INVRPT")
                {
                }
                actionref("Process IN INVRPT_Promoted"; "Process IN INVRPT")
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
                actionref("Phys. Inventory Orders_Promoted"; "Phys. Inventory Orders")
                {
                }
                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
            }
        }
    }
}