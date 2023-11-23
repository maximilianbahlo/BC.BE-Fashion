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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079223)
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
                group(Control5079245)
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
                }
                group(Control5079246)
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
            part(Control31; "BET FN IN INVRPT Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ToolTip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ToolTip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                    Visible = false;
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                    ToolTip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                    ToolTip = 'Specifies the GLN Supplier.';
                    Visible = false;
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    ToolTip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ToolTip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
                field("GLN Location"; Rec."GLN Location")
                {
                    ToolTip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                    ToolTip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                    ToolTip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                    ToolTip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ToolTip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    ToolTip = 'Specifies the Department of Branch Inv. Rep.';
                    Visible = false;
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
                    ToolTip = 'Specifies the Department of Receiving Branch.';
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
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                    ToolTip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ToolTip = 'Specifies the Location Code (internal).';
                }
                field("Transfer-From Loc. Code (int.)"; Rec."Transfer-From Loc. Code (int.)")
                {
                    ToolTip = 'Specifies the Transfer-From Loc. Code (internal).';
                }
                field("Transfer-To Loc. Code (int.)"; Rec."Transfer-To Loc. Code (int.)")
                {
                    ToolTip = 'Specifies the Transfer-To Loc. Code (internal).';
                }
                field("Transfer Date (internal)"; Rec."Transfer Date (internal)")
                {
                    ToolTip = 'Specifies the Transfer Date (internal).';
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                    ToolTip = 'Specifies the New Posting Date.';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Process Inventory"; Rec."Process Inventory")
                {
                    ToolTip = 'Specifies the Process Inventory.';
                }
                field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                {
                    ToolTip = 'Specifies the Transit Location Code Branch.';
                }
                field("Transit Location Code Central"; Rec."Transit Location Code Central")
                {
                    ToolTip = 'Specifies the Transit Location Code Central.';
                }
                field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                {
                    ToolTip = 'Specifies the Multiple INVRPTs allowed.';
                }
                field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                {
                    ToolTip = 'Specifies the Allow Lines without Phys. Inv.';
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                    ToolTip = 'Specifies if the transfer was processed.';
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                    ToolTip = 'Specifies if Transit Transfer is processed.';
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                    ToolTip = 'Specifies if Inventory Correction is processed.';
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                    ToolTip = 'Specifies if Returned Quantity is processed.';
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                    ToolTip = 'Specifies if Inventory Withdraw is processed.';
                }
                field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                {
                    ToolTip = 'Specifies if INVRPT Correction is posted as Sale.';
                }
                field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                {
                    ToolTip = 'Specifies if INVRPT Returns to vendor are posted immediately.';
                }
                field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                {
                    ToolTip = 'Specifies if INVRPT Inventory is posted immediately.';
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                    ToolTip = 'Specifies if a return order is mandatory.';
                }
                field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
                {
                    ToolTip = 'Specifies if a return order is used for negative withdrawings.';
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
        }
        area(FactBoxes)
        {
            part(Control5079235; "BET FN IN INVRPT Stats FactB")
            {
                SubPageLink = "No." = field("No.");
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
        area(Navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                ToolTip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = page "Sales List";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                ToolTip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                ToolTip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                ToolTip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Phys. Inventory Orders")
            {
                Caption = 'Phys. Inventory Orders';
                ToolTip = 'Phys. Inventory Orders';
                Image = PhysicalInventory;
                RunObject = page "Physical Inventory Orders";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Phys. Inventory Orders")
            {
                Caption = 'Posted Phys. Inventory Orders';
                ToolTip = 'Posted Phys. Inventory Orders';
                Image = PhysicalInventoryLedger;
                RunObject = page "Posted Phys. Invt. Order List";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("&Navigate")
            {
                Caption = 'Navigate';
                ToolTip = 'Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN INVRPT")
                {
                    Caption = 'Check IN INVRPT';
                    ToolTip = 'Check IN INVRPT';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVRPTHeader: Record "BET FN IN INVRPT Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ININVRPTMgt_LC: Codeunit "BET FN IN INVRPT Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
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
                    Caption = 'Process IN INVRPT';
                    ToolTip = 'Process IN INVRPT';
                    Image = New;
                    ShortcutKey = 'Ctrl+2';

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
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually';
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