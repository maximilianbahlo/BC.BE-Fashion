/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079403 "BET FN Purchase Order Ext" extends "Purchase Order"
{
    // beterna SKe 27.02.2020 AttachmentPreviewPart mit ItemPicturePart ersetzt. Client crashed sonst in BC15.
    // beterna JZW 06.09.2021 Field Lead Time Calculation add after expected receipt date wegen WI#1884

    layout
    {

        modify(Status)
        {
            Importance = Standard;
        }

        modify("Vendor Invoice No.")
        {
            Importance = Additional;
        }

        modify("Buy-from Vendor No.")
        {
            Importance = Standard;
        }

        addafter("Buy-from Vendor Name")
        {
            field("BET FN Order Type Variable"; Rec."BET FN Order Type Variable")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Order Type (variable).';
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }
        }


        addlast(General)
        {
            group("BET FN BeFashion")
            {
                ShowCaption = false;
                field("BET FN Shipment Date Ex Work"; Rec."BET FN Shipment Date Ex Work")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "Shipment Date Ex Work".';
                }

                field("BET FN Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Expected Receipt Date.';
                    ShowMandatory = ShowExpRecDateMandatory;
                }

                field("BET FN Lead Time Calculation"; Rec."Lead Time Calculation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Lead Time Calculation.';
                }

                field("BET FN Component Providing D"; Rec."BET FN Component Providing D")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Component Providing Date.';
                }
            }
        }

        addafter(PurchLines)
        {
            part("BET FN Purchase Component Subp"; "BET FN Purchase Component Subp")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No."),
                              "Document Line No." = field("Line No.");
                SubPageView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.");
                Visible = ProductionSubVisibile_G;
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }

        addfirst(Control95)
        {
            field("BET FN Pay-to Vendor No."; Rec."Pay-to Vendor No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Pay-to Vendor No.';
                Importance = Promoted;
            }
        }

        addafter("Shipping and Payment")
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN EDI Number Order Vfyn"; Rec."BET FN EDI Number Order Vfyn")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "EDI Number Order Verification".';
                    Editable = false;
                }
                field("BET FN EDI Order No Vendor"; Rec."BET FN EDI Order No Vendor")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the "EDI Order No. Vendor".';
                    Editable = false;
                }
                field("BET FN Send As EDI"; Rec."BET FN Send As EDI")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the document is exported as an EDI-document.';
                    Importance = Additional;
                    Visible = false;
                }
            }
            group("BET FN Assignment")
            {
                Caption = 'Assignment';
                group("BET FN Agency")
                {
                    Caption = 'Agency';
                    field("BET FN Agency No"; Rec."BET FN Agency No")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency No.';
                        Importance = Promoted;
                    }
                    field("BET FN Agency Name"; Rec."BET FN Agency Name")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Name.';
                        Importance = Promoted;
                    }
                    field("BET FN Agency Name 2"; Rec."BET FN Agency Name 2")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Name 2.';
                    }
                    field("BET FN Agency Address"; Rec."BET FN Agency Address")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Address.';
                    }
                    field("BET FN Agency Address 2"; Rec."BET FN Agency Address 2")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Address 2.';
                    }
                    field("BET FN Agency City"; Rec."BET FN Agency City")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency City.';
                    }
                    field("BET FN Agency Posting Code"; Rec."BET FN Agency Posting Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Post Code.';
                    }
                    field("BET FN Agency County"; Rec."BET FN Agency County")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency County.';
                    }
                    field("BET FN Agency Country Rgn Code"; Rec."BET FN Agency Country Rgn Code")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Agency Country/Region Code.';
                        Importance = Promoted;
                    }
                }
                group("BET FN Factory")
                {
                    Caption = 'Factory';
                    field("BET FN Factory No"; Rec."BET FN Factory No")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Factory No.';
                        Importance = Promoted;
                    }
                    field("BET FN Factory Name"; Rec."BET FN Factory Name")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Factory Name.';
                        Importance = Promoted;
                    }
                }
            }
            group("BET FN Misc.")
            {
                Caption = 'Misc.';
                field("BET FN Purchase Type"; Rec."BET FN Purchase Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Purchase Type.';
                    Importance = Promoted;
                }
                field("BET FN Order Type Fix"; Rec."BET FN Order Type Fix")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Order Type (fix).';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '22.4';
                }
                field("BET FN Order Season"; Rec."BET FN Order Season")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Order Season.';
                }
                field("BET FN Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Supplier Condition.';
                }
                field("BET FN Value Date Days"; Rec."BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("BET FN Value Date Date"; Rec."BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Valuta Date.';
                }
                field("BET FN IsCompleteDocument"; IsCompleteDocument_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document is complete.';
                    Caption = 'Complete document';
                }
                field("BET FN ShowAllColours"; ShowAllColours_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document contains all colours.';
                    Caption = 'All Colours';
                }
                field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Code.';
                }
                field("BET FN Shipping Agt Serv Code"; Rec."BET FN Shipping Agt Serv Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shipping Agent Service Code.';
                }
                field("BET FN Discount Type"; Rec."BET FN Discount Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Discount Type.';
                }
                field("BET FN Discount 1 Pctg"; Rec."BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 1. Discount %.';
                }
                field("BET FN Discount 2 Pctg"; Rec."BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 2. Discount %.';
                }
                field("BET FN Discount 3 Pctg"; Rec."BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 3. Discount %.';
                }
                field("BET FN Discount 4 Pctg"; Rec."BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 4. Discount %.';
                }
                field("BET FN Discount 5 Pctg"; Rec."BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the 5. Discount %.';
                }
                field("BET FN Total Discount Pctg"; Rec."BET FN Total Discount Pctg")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Total Discount %.';
                }
                field("BET FN Order Type Variable2"; Rec."BET FN Order Type Variable")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Order Type (variable).';
                    Importance = Promoted;
                }
                field("BET FN Replenishment No"; Rec."BET FN Replenishment No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Replenishment No.';
                }
                field("BET FN NOS Order"; Rec."BET FN NOS Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the order is a NOS-Order.';
                }
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Agent No.';
                }
            }
        }

        addlast("Foreign Trade")
        {
            field("BET FN Language Code"; Rec."Language Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Language Code.';
                Importance = Promoted;
            }
        }

        addfirst(factboxes)
        {
            // part(AttachmentPreviewPart; "Attachment Preview Part")
            // {
            //    ApplicationArea = All;
            //     Provider = PurchLines;
            //     SubPageLink = "Item Filter" = FIELD("No."),
            //                   "Colour Filter" = FIELD(Colour);
            // }
            part("BET FN Item Picture Part"; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = field("No.");
                SubPageView = sorting("No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("No."),
                              "Colour Code" = field("BET FN Colour");
            }
            part("BET FN ICDS Factbox"; "BET FN ICDS Factbox")
            {
                ApplicationArea = All;
                Visible = Rec."BET FN IC Drop Shipping";
            }
        }
    }

    actions
    {
        addafter(Statistics)
        {
            action("BET FN Statistic")
            {
                ApplicationArea = All;
                Caption = 'OTB Statistic';
                ToolTip = 'OTB Statistic';
                Image = CalculatePlan;

                trigger OnAction()
                var
                    PurchHead_LT: Record "Purchase Header";
                begin
                    // [licensing]
                    CheckLicence();

                    PurchHead_LT.Reset();
                    PurchHead_LT.SetRange("Document Type", Rec."Document Type");
                    PurchHead_LT.SetRange("No.", Rec."No.");
                    if PurchHead_LT.FindFirst() then
                        Page.Run(Page::"BET FN OTB Statistic", PurchHead_LT);
                end;
            }
            action("BET FN Extended Statistics")
            {
                Caption = 'Extended Statistics';
                Image = Statistics;
                ApplicationArea = All;
                ToolTip = 'Extended Statistics.';

                trigger OnAction()
                var
                    ExtendedDocumentStatistic_LP: Page "BET FN Ext. Doc. Statistic";
                begin
                    // [licensing]
                    CheckLicence();

                    ExtendedDocumentStatistic_LP.SetSourceDoc(Rec);
                    ExtendedDocumentStatistic_LP.Run();
                end;
            }
            action("BET FN Create &Whse. Receipt")
            {
                AccessByPermission = tabledata "Warehouse Receipt Header" = R;
                ApplicationArea = All;
                Caption = 'Create Whse. Receipt';
                Image = NewReceipt;
                ToolTip = 'Create a warehouse receipt to start a receive and put-away process according to an advanced warehouse configuration.';
                ObsoleteState = Pending;
                ObsoleteReason = '#24274 - Pending removal - action will be replaced in the future';
                ObsoleteTag = '24.0';
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
                begin
                    // [licensing]
                    CheckLicence();

                    GetSourceDocInbound.CreateFromPurchOrder(Rec);

                    if not Rec.Find('=><') then
                        Rec.Init();
                end;
            }
        }

        addlast("O&rder")
        {
            // action("Single Pmt. Bank Account")
            // {
            //    ApplicationArea = All;
            //     Caption = 'Single Pmt. Bank Account';
            // Tooltip = 'Single Pmt. Bank Account';
            //     Image = BankAccount;
            // }
            action("BET FN &External Procedures")
            {
                ApplicationArea = All;
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [licensing]
                    CheckLicence();

                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }

        addafter(Receipts)
        {
            action("BET FN Receipt Lines")
            {
                ApplicationArea = All;
                Caption = 'Receipt Lines';
                ToolTip = 'Receipt Lines';
                Image = ReceiptLines;
                RunObject = page "Whse. Receipt Lines";
                RunPageLink = "Source Type" = const(39),
#pragma warning disable AL0603
                                  "Source Subtype" = field("Document Type"),
#pragma warning restore AL0603
                                  "Source No." = field("No.");
                RunPageView = sorting("Source Type", "Source Subtype", "Source No.", "Source Line No.");
            }
        }

        modify(Invoices)
        {
            trigger OnBeforeAction()
            var
                AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
            begin
                AvailabilityCalcMgt_LC.ShowPurchInvoicesFromOrder(Rec."No.");
            end;
        }

        addlast(Documents)
        {
            action("BET FN Approvals")
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                ToolTip = 'Approvals';
                Image = Approvals;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin
                    // [licensing]
                    CheckLicence();

                    ApprovalEntries.SetRecordFilters(Database::"Purchase Header", Rec."Document Type", Rec."No.");
                    ApprovalEntries.Run();
                end;
            }
            // action(Action5157804)
            // {
            //    ApplicationArea = All;
            //     Caption = 'Single Pmt. Bank Account';
            // Tooltip = 'Single Pmt. Bank Account';
            //     Image = BankAccount;
            // }
            action("BET FN Identification Nos")
            {
                ApplicationArea = All;
                Caption = 'Ident Nos.';
                ToolTip = 'Ident Nos.';
                Image = NumberGroup;
                RunObject = page "BET FN Identification Nos Lt";
                RunPageLink = "Document No." = field("No.");
                RunPageView = sorting("Document No.");
                Visible = false;
            }
            action("BET FN Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(38),
                                  "Source Subtype" = const(1),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this purchase order.';
            }
            action("BET FN OUT ORDERS")
            {
                ApplicationArea = All;
                Caption = 'OUT ORDERS';
                ToolTip = 'OUT ORDERS';
                Image = Document;
                RunObject = page "BET FN EDI Export Handler List";
                RunPageLink = "Source Type" = const(38),
#pragma warning disable AL0603
                                  "Source Subtype" = field("Document Type"),
#pragma warning restore AL0603
                                  "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Source Subtype");
            }
            action("BET FN Advices2")
            {
                ApplicationArea = All;
                Caption = 'Advices';
                ToolTip = 'Advices';
                Image = ViewOrder;
                RunObject = page "BET FN Advice List";
                RunPageLink = "First Order No." = field("No.");
                RunPageView = sorting("No.");
            }
            action("BET FN Advices")
            {
                ApplicationArea = All;
                Caption = 'Posted Advices';
                ToolTip = 'Posted Advices';
                Image = ViewPostedOrder;
                RunObject = page "BET FN Posted Advice List";
                RunPageLink = "First Order No." = field("No.");
                RunPageView = sorting("No.");
            }
            action("BET FN Quality Check Documents")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                ToolTip = 'Quality Checks';
                Image = Documents;
                RunObject = page "BET FN Quality Checksum";
                RunPageLink = "Order No." = field("No.");
            }
            action("BET FN Component Providings")
            {
                ApplicationArea = All;
                Caption = 'Component Providings';
                ToolTip = 'Component Providings';
                Image = ItemVariant;

                trigger OnAction()
                var
                    PurchaseComponentMgt_LC: Codeunit "BET FN Purchase Component Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // beterna MTH 16.08.18...
                    Clear(PurchaseComponentMgt_LC);
                    PurchaseComponentMgt_LC.GetComponentProvidings(Rec);
                    // ...beterna MTH 16.08.18
                end;
            }
        }

        addlast(navigation)
        {
            action("BET FN Verteilerposten")
            {
                ApplicationArea = All;
                Caption = 'Distribution Entries';
                ToolTip = 'Distribution Entries';
                Image = Entries;
                RunObject = page "BET FN Distribution Entry List";
                RunPageLink = "Source Type" = const(39),
                                "Source Subtype" = field("Document Type"),
                                "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Distribution No.");
            }
        }

        addafter(MoveNegativeLines)
        {
            action("BET FN Get Items From Quote")
            {
                ApplicationArea = All;
                Caption = 'Get items from quote';
                ToolTip = 'Get items from quote';
                Image = GetLines;
                ShortcutKey = 'Shift+F11';

                trigger OnAction()
                begin
                    BETFNGetQuoteLines(Rec);
                end;
            }
        }

        addlast("F&unctions")
        {
            action("BET FN Order Split Single Sizes")
            {
                ApplicationArea = All;
                Caption = 'Create Order Split';
                ToolTip = 'Create an order split to transfer remaining quantities of single sizes to a new purchase order.';
                Image = Splitlines;

                trigger OnAction()
                var
                    OrderSplitMgt_LC: Codeunit "BET FN Purchase Order Spt Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    OrderSplitMgt_LC.CallOrderSplit(Rec);
                end;
            }
        }

        addafter("F&unctions")
        {
            action("BET FN Create Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the purchase order will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "BET FN Label Print Job Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // beterna THK 17.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromPurchaseOrder(Rec, false, false, false, true);
                end;
            }
            action("BET FN Create OUT ORDERS Manual")
            {
                ApplicationArea = All;
                Caption = 'Create OUT ORDERS (Manual)';
                ToolTip = 'Create OUT ORDERS (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    // BEDAV CZ 10.03.16
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header", Rec."Document Type".AsInteger(), Rec."No.", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }

            action("BET FN Process Chain")
            {
                ApplicationArea = All;
                Caption = 'Process chain';
                ToolTip = 'Process chain';
                Image = Shipment;

                trigger OnAction()
                var
                    ProcessChainHeader_LT: Record "BET FN Process Chain Header";
                begin
                    // [licensing]
                    CheckLicence();

                    ProcessChainHeader_LT.Reset();
                    ProcessChainHeader_LT.SetCurrentKey("Assigned Order No.");
                    ProcessChainHeader_LT.SetRange("Assigned Order No.", Rec."No.");
                    if not ProcessChainHeader_LT.FindFirst() then begin
                        ProcessChainHeader_LT.Init();
                        ProcessChainHeader_LT."No." := '';
                        ProcessChainHeader_LT."Assigned Order No." := Rec."No.";
                        ProcessChainHeader_LT.Insert(true);
                    end;
                    Commit();
                    Page.RunModal(Page::"BET FN Process Chain List", ProcessChainHeader_LT);
                end;
            }
            group("BET FN Cancel")
            {
                Caption = 'Cancel';
                Image = CancelAllLines;
                action("BET FN Activate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Activate cancel';
                    ToolTip = 'Activate cancel';
                    Image = Start;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        CurrPage.PurchLines.Page.BETFNCancelSelectedLines(true);
                        CurrPage.Update(false);
                    end;
                }
                action("BET FN Deactivate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Deactivate cancel';
                    ToolTip = 'Deactivate cancel';
                    Image = Stop;

                    trigger OnAction()
                    begin
                        // [licensing]
                        CheckLicence();

                        CurrPage.PurchLines.Page.BETFNCancelSelectedLines(false);
                        CurrPage.Update(false);
                    end;
                }
            }
            action("BET FN Create &Keep In Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Create Keep in Stock Qties.';
                ToolTip = 'Create Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    KeepInStockMgt_LC: Codeunit "BET FN Keep In Stock Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';
                begin
                    // [licensing]
                    CheckLicence();

                    // Fashion BEDAV YB 29.11.16 ...
                    if not ConfirmManagement.GetResponse(CreateKeepInStockQtyQst, false) then
                        exit;

                    KeepInStockMgt_LC.CreateKeepInStockQtyFromPurchOrder(Rec, true);
                    // ... Fashion BEDAV YB 29.11.16
                end;
            }
            action("BET FN Update Bom List")
            {
                ApplicationArea = All;
                Caption = 'Update the purchase components.';
                ToolTip = 'Update the purchase components. \Existing purchase components are deleted.';
                Image = UpdateDescription;

                trigger OnAction()
                var
                    BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
                begin
                    BETFNPurchaseComponentMgt.UpdatePurchaseComponentFromT38(Rec, true);
                end;
            }
            action("BET FN Create Identification Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                ToolTip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "BET FN Identification No Mgt";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';
                begin
                    // [licensing]
                    CheckLicence();

                    IdentNoMgt_LC.CreateIdentNoFromPurchOrder(Rec);
                    Message(IdentNumbersCreatedMsg);
                end;
            }
        }

        addlast(Print)
        {
            action("BET FN E-Mail Confirmation")
            {
                ApplicationArea = All;
                Caption = 'Send PDF as E-Mail';
                ToolTip = 'Send PDF directly as email';
                Image = Email;

                trigger OnAction()
                var
                    DocumentPrintFunctions_LC: Codeunit "BET FN Document Print Funcs";
                begin
                    // [licensing]
                    CheckLicence();

                    DocumentPrintFunctions_LC.EmailPurchOrderDirectly(Rec);  // beterna CLI 10.05.19
                end;
            }
        }

        addlast(processing)
        {
            action("BET FN &Distribute By Branch")
            {
                ApplicationArea = All;
                Caption = 'Distribute by Branches';
                ToolTip = 'Distribute by Branches';
                Image = OrderTracking;

                trigger OnAction()
                var
                    DistributionHeader_LT: Record "BET FN Distribution Hdr Purch";
                    ItemDistributionMgt_LC: Codeunit "BET FN Item Distribution Mgt";
                    DirectOrderCannotDistributeErr: Label 'Direct order can not distribute %1once more.', Comment = '%1';
                begin
                    // [licensing]
                    CheckLicence();

                    if Rec."BET FN Direct Order" then
                        Error(DirectOrderCannotDistributeErr, Rec."No.");

                    // CurrPage.PurchLines.Page.CreateItem();   // BEDAV MTH 29.06.15 ausk.
                    Clear(ItemDistributionMgt_LC);
                    ItemDistributionMgt_LC.CreateDistribHeaderFromPurchOrder(Rec);
                    Commit();

                    DistributionHeader_LT.Reset();
                    DistributionHeader_LT.SetRange("Allocation Type", DistributionHeader_LT."Allocation Type"::Purchase);
                    DistributionHeader_LT.SetRange("Source Document No.", Rec."No.");
                    Page.RunModal(Page::"BET FN Item Distribution List", DistributionHeader_LT)
                end;
            }
        }
        addlast("O&rder")
        {
            action("BET FN Order Split List")
            {
                ApplicationArea = All;
                Caption = 'Order Splits';
                ToolTip = 'Order Splits';
                Image = ShowList;
                RunObject = page "BET FN Purchase Order Split Lt";
                RunPageLink = "Source Document No." = field("No.");
            }
            action("BET FN Splited Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Split Orders';
                ToolTip = 'Show the attached purchase split orders for this purchase order.';
                Image = ShowList;
                RunObject = page "Purchase Order List";
                RunPageLink = "BET FN Attached To Order" = field("No.");
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Statistic_Promoted"; "BET FN Statistic")
            {
            }
            actionref("BET FN Extended Statistics_Promoted"; "BET FN Extended Statistics")
            {
            }
            actionref("BET FN &External Procedures_Promoted"; "BET FN &External Procedures")
            {
            }
            actionref("BET FN &Distribute By Branch_Promoted"; "BET FN &Distribute By Branch")
            {
            }
#pragma warning disable AL0432
            actionref("BET FN Create &Whse. Receipt_Promoted"; "BET FN Create &Whse. Receipt")
            {
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#31289 - Will be removed in the future';
                ObsoleteTag = '24.0';
            }
#pragma warning restore AL0432
        }
        addafter(Category_Category8)
        {
            group(BETFNOrderSplit)
            {
                Caption = 'Order Split';
                actionref("BET FN Order Split Single Sizes_Promoted"; "BET FN Order Split Single Sizes")
                {
                }
                actionref("BET FN Order Split List_Promoted"; "BET FN Order Split List")
                {
                }
                actionref("BET FN Splited Purchase Orders_Promoted"; "BET FN Splited Purchase Orders")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.PurchLines.Page.BETFNSetVendorColourVisible(Rec."Buy-from Vendor No.");  // BEDAV USC 05.11.15
        CurrPage."BET FN ICDS Factbox".Page.SetSourceRecord(Rec);
    end;

    trigger OnOpenPage()
    var
        ProvidingSetup_LT: Record "BET FN Providing Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        ShowAllColours_G := true;

        // beterna MTH 25.07.18...
        if not ProvidingSetup_LT.Get() then
            Clear(ProvidingSetup_LT);

        ProductionSubVisibile_G := ProvidingSetup_LT."Component Providing active";
        // ...beterna MTH 25.07.18

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        ShowExpRecDateMandatory := BETFNFashionSetup."Check PO Exp. Rec. Date";

        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsCompleteDocument_G: Boolean;
        ProductionSubVisibile_G: Boolean;
        ShowAllColours_G: Boolean;
        ShowExpRecDateMandatory: Boolean;

    /// <summary>
    /// BETFNGetQuoteLines.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure BETFNGetQuoteLines(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchLinSel_LP: Page "BET FN Purchase Lines Selctn";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromPurchaseOrder(PurchaseHeader_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        UseAssignedColours: Boolean;
}
