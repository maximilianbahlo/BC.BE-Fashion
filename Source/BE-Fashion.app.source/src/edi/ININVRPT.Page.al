page 5079472 "IN INVRPT"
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
    SourceTable = "IN INVRPT Header";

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
                group(Control5079245)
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
                }
                group(Control5079246)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                    }
                    field("Message Name"; "Message Name")
                    {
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
            part(Control31; "IN INVRPT Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                }
                field("Start Date"; "Start Date")
                {
                    Visible = false;
                }
                field("End Date"; "End Date")
                {
                    Visible = false;
                }
                field("GLN Seller"; "GLN Seller")
                {
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                    Visible = false;
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    Visible = false;
                }
                field("GLN Location"; "GLN Location")
                {
                }
                field("Report Document Type"; "Report Document Type")
                {
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                }
                field("Transfer Date"; "Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                    Visible = false;
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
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
                field("Inventory Report Date (int.)"; "Inventory Report Date (int.)")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                }
                field("Transfer-From Loc. Code (int.)"; "Transfer-From Loc. Code (int.)")
                {
                }
                field("Transfer-To Loc. Code (int.)"; "Transfer-To Loc. Code (int.)")
                {
                }
                field("Transfer Date (internal)"; "Transfer Date (internal)")
                {
                }
                field("New Posting Date"; "New Posting Date")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Process Inventory"; "Process Inventory")
                {
                }
                field("Transit Location Code Branch"; "Transit Location Code Branch")
                {
                }
                field("Transit Location Code Central"; "Transit Location Code Central")
                {
                }
                field("Multiple INVRPTs allowed"; "Multiple INVRPTs allowed")
                {
                }
                field("Allow Lines without Phys. Inv"; "Allow Lines without Phys. Inv")
                {
                }
                field("Process Transfer"; "Process Transfer")
                {
                }
                field("Process Transit Transfer"; "Process Transit Transfer")
                {
                }
                field("Process Inventory Correction"; "Process Inventory Correction")
                {
                }
                field("Process Returned Quantity"; "Process Returned Quantity")
                {
                }
                field("Process Inventory Withdraw"; "Process Inventory Withdraw")
                {
                }
                field("Post INVRPT Correction as Sale"; "Post INVRPT Correction as Sale")
                {
                }
                field("Post INVRPT Returned Qty Imm."; "Post INVRPT Returned Qty Imm.")
                {
                }
                field("Post INVRPT Inventory Imm."; "Post INVRPT Inventory Imm.")
                {
                }
                field("Return Order Mandatory"; "Return Order Mandatory")
                {
                }
                field("Return Order for Invt. Withdr."; "Return Order for Invt. Withdr.")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079235; "IN INVRPT Statistic FactBox")
            {
                SubPageLink = "No." = FIELD("No.");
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
        area(navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                Image = "Order";
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales List";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                Image = SalesShipment;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                Image = ReturnReceipt;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                Image = CreditMemo;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Phys. Inventory Orders")
            {
                Caption = 'Phys. Inventory Orders';
                Image = PhysicalInventory;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Physical Inventory Orders";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("Posted Phys. Inventory Orders")
            {
                Caption = 'Posted Phys. Inventory Orders';
                Image = PhysicalInventoryLedger;
                RunObject = Page "Posted Phys. Invt. Order List";
                RunPageLink = "Source Type" = CONST(5079465),
                              "Source No." = FIELD("No.");
            }
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Check &IN INVRPT")
                {
                    Caption = 'Check &IN INVRPT';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        if Confirm(CreateConversionsQst, false, TableCaption(), "No.") then
                            ININVRPTMgt_LC.CheckININVRPT(Rec);
                    end;
                }
                action("Process IN INVRPT")
                {
                    Caption = 'Process IN INVRPT';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+2';

                    trigger OnAction()
                    var
                        ININVRPTMgt_LC: Codeunit "IN INVRPT Mgt.";
                    begin
                        ININVRPTMgt_LC.StartProcessInInvrpt(Rec, false);
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        ININVRPTHeader_LT: Record "IN INVRPT Header";
                        EDIMgt_LC: Codeunit "EDI Mgt.";
                        RecRef_LTR: RecordRef;
                    begin
                        CurrPage.SetSelectionFilter(ININVRPTHeader_LT);
                        RecRef_LTR.GetTable(ININVRPTHeader_LT);
                        EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                    end;
                }
            }
        }
    }
}

