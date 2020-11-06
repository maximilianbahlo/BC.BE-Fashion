/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079403 "Purchase Order Ext" extends "Purchase Order"
{
    // beterna SKe 27.02.2020 AttachmentPreviewPart mit ItemPicturePart ersetzt. Client crashed sonst in BC15.

    layout
    {

        modify(Status)
        {
            Importance = Standard;
        }

        modify("Vendor Invoice No.")
        {
            Visible = false;
        }

        addafter("Buy-from")
        {
            field("Order Season"; "Order Season")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Season.';
            }
            field("Order Type (variable)"; "Order Type (variable)")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Order Type (variable).';
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addlast(General)
        {
            group(Control5079303)
            {
                ShowCaption = false;
                field("Shipment Date Ex Work"; "Shipment Date Ex Work")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Shipment Date Ex Work".';
                }
                field("Component Providing Date"; "Component Providing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Providing Date.';
                }
            }
        }

        addafter(PurchLines)
        {
            part(Control5079353; "Purchase Component SubPage")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "Document Type" = FIELD("Document Type"),
                              "Document No." = FIELD("Document No."),
                              "Document Line No." = FIELD("Line No.");
                SubPageView = SORTING("Document Type", "Document No.", "Document Line No.", "Line No.");
                Visible = ProductionSubVisibile_G;
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addfirst(Control95)
        {
            field("Pay-to Vendor No."; "Pay-to Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Pay-to Vendor No.';
                Importance = Promoted;
            }
        }

        addafter("Shipping and Payment")
        {
            group(EDI)
            {
                Caption = 'EDI';
                field("EDI Number Order Verification"; "EDI Number Order Verification")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "EDI Number Order Verification".';
                    Editable = false;
                }
                field("EDI Order No. Vendor"; "EDI Order No. Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "EDI Order No. Vendor".';
                    Editable = false;
                }
                field("Send as EDI"; "Send as EDI")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document is exported as an EDI-document.';
                    Importance = Additional;
                    Visible = false;
                }
            }
            group(Assignment)
            {
                Caption = 'Assignment';
                group(Agency)
                {
                    Caption = 'Agency';
                    field("Agency No."; "Agency No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency No.';
                        Importance = Promoted;
                    }
                    field("Agency Name"; "Agency Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Name.';
                        Importance = Promoted;
                    }
                    field("Agency Name 2"; "Agency Name 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Name 2.';
                    }
                    field("Agency Address"; "Agency Address")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Address.';
                    }
                    field("Agency Address 2"; "Agency Address 2")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Address 2.';
                    }
                    field("Agency City"; "Agency City")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency City.';
                    }
                    field("Agency Post Code"; "Agency Post Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Post Code.';
                    }
                    field("Agency County"; "Agency County")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency County.';
                    }
                    field("Agency Country/Region Code"; "Agency Country/Region Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Country/Region Code.';
                        Importance = Promoted;
                    }
                }
                group(Factory)
                {
                    Caption = 'Factory';
                    field("Factory No."; "Factory No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Factory No.';
                        Importance = Promoted;
                    }
                    field("Factory Name"; "Factory Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Factory Name.';
                        Importance = Promoted;
                    }
                }
            }
            group("Misc.")
            {
                Caption = 'Misc.';
                field("Purchase Type"; "Purchase Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Type.';
                    Importance = Promoted;
                }
                field("Order Type (fix)"; "Order Type (fix)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (fix).';
                }
                field(OrderSeason; "Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Supplier Condition"; "Supplier Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier Condition.';
                }
                field("Valuta Days"; "Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Valuta Date"; "Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field(IsCompleteDocument_G; IsCompleteDocument_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the document is complete.';
                    Caption = 'Complete document';
                }
                field(ShowAllColours_G; ShowAllColours_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the document contains all colours.';
                    Caption = 'All Colours';
                }
                field(ShippingagentCode; "Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; "Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Discount Type"; "Discount Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Type.';
                }
                field("1. Discount %"; "1. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1. Discount %.';
                }
                field("2. Discount %"; "2. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2. Discount %.';
                }
                field("3. Discount %"; "3. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3. Discount %.';
                }
                field("4. Discount %"; "4. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4. Discount %.';
                }
                field("5. Discount %"; "5. Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5. Discount %.';
                }
                field("Total Discount %"; "Total Discount %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Discount %.';
                }
                field(OrderTypeVariable; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Importance = Promoted;
                }
                field("Replenishment No."; "Replenishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment No.';
                }
                field("NOS Order"; "NOS Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the order is a NOS-Order.';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
            }
        }

        addlast("Foreign Trade")
        {
            field("Language Code"; "Language Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Language Code.';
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
            part(ItemPicturePart; "Item Picture Part")
            {
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "No." = FIELD("No.");
                SubPageView = SORTING("No.");
            }
        }
    }

    actions
    {
        addafter(Statistics)
        {
            action("OTB Statistic")
            {
                ApplicationArea = All;
                Caption = 'OTB Statistic';
                Tooltip = 'OTB Statistic';
                Image = CalculatePlan;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    PurchHead_LT: Record "Purchase Header";
                begin
                    PurchHead_LT.Reset();
                    PurchHead_LT.SetRange("Document Type", "Document Type");
                    PurchHead_LT.SetRange("No.", "No.");
                    if PurchHead_LT.FindFirst() then
                        Page.Run(Page::"OTB Statistic", PurchHead_LT);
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
            action("&External Procedures")
            {
                ApplicationArea = All;
                Caption = '&External Procedures';
                Tooltip = '&External Procedures';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }

        addafter(Receipts)
        {
            action("Receipt Lines")
            {
                ApplicationArea = All;
                Caption = 'Receipt Lines';
                Tooltip = 'Receipt Lines';
                Image = ReceiptLines;
                RunObject = Page "Whse. Receipt Lines";
                RunPageLink = "Source Type" = CONST(39),
                                  "Source Subtype" = FIELD("Document Type"),
                                  "Source No." = FIELD("No.");
                RunPageView = SORTING("Source Type", "Source Subtype", "Source No.", "Source Line No.");
            }
        }

        modify(Invoices)
        {
            trigger OnBeforeAction()
            var
                AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
            begin
                AvailabilityCalcMgt_LC.ShowPurchInvoicesFromOrder("No.");
            end;
        }

        addlast(Documents)
        {
            action(Action220)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Tooltip = 'Approvals';
                Image = Approvals;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                begin
                    ApprovalEntries.Setfilters(Database::"Purchase Header", "Document Type", "No.");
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
            action("Ident Nos.")
            {
                ApplicationArea = All;
                Caption = 'Ident Nos.';
                Tooltip = 'Ident Nos.';
                Image = NumberGroup;
                RunObject = Page "Ident Numbers List";
                RunPageLink = "Document No." = FIELD("No.");
                RunPageView = SORTING("Document No.");
                Visible = false;
            }
            action("Label Print Jobs")
            {
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = Page "Label Print Jobs";
                RunPageLink = "Source Type" = CONST(38),
                                  "Source Subtype" = CONST(1),
                                  "Source No." = FIELD("No.");
                ToolTip = 'Shows all label print jobs that were created from this purchase order.';
            }
            action("OUT ORDERS")
            {
                ApplicationArea = All;
                Caption = 'OUT ORDERS';
                Tooltip = 'OUT ORDERS';
                Image = Document;
                RunObject = Page "EDI Export Handler List";
                RunPageLink = "Source Type" = CONST(38),
                                  "Source Subtype" = FIELD("Document Type"),
                                  "Source No." = FIELD("No.");
                RunPageView = SORTING("Source No.", "Source Type", "Source Subtype");
            }
            action(Advices)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                Tooltip = 'Advices';
                Image = ViewOrder;
                RunObject = Page "Advice List";
                RunPageLink = "First Order No." = FIELD("No.");
                RunPageView = SORTING("No.");
            }
            action(Action5079328)
            {
                ApplicationArea = All;
                Caption = 'Advices';
                Tooltip = 'Advices';
                Image = ViewPostedOrder;
                RunObject = Page "Posted Advice List";
                RunPageLink = "First Order No." = FIELD("No.");
                RunPageView = SORTING("No.");
            }
            action("Quality Check Documents")
            {
                ApplicationArea = All;
                Caption = 'Quality Check Documents';
                Tooltip = 'Quality Check Documents';
                Image = Documents;
                RunObject = Page "Quality Checks";
                RunPageLink = "Order No." = FIELD("No.");
            }
            action("Component Providings")
            {
                ApplicationArea = All;
                Caption = 'Component Providings';
                Tooltip = 'Component Providings';
                Image = ItemVariant;

                trigger OnAction()
                var
                    PurchaseComponentMgt_LC: Codeunit "Purchase Component Mgt.";
                begin
                    // beterna MTH 16.08.18...
                    Clear(PurchaseComponentMgt_LC);
                    PurchaseComponentMgt_LC.GetComponentProvidings(Rec);
                    // ...beterna MTH 16.08.18
                end;
            }
        }

        addlast(navigation)
        {
            group("&Distribute")
            {
                Caption = '&Distribute';
                action("&Distribute by Branches")
                {
                    ApplicationArea = All;
                    Caption = '&Distribute by Branches';
                    Tooltip = '&Distribute by Branches';
                    Image = OrderTracking;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        DistributionHeader_LT: Record "Distribution Header Purchase";
                        ItemDistributionMgt_LC: Codeunit "Item Distribution Mgt.";
                        DirectOrderCannotDistributeErr: Label 'Direct order can not distribute %1once more.', Comment = '%1';
                    begin
                        if "Direct Order" then
                            Error(DirectOrderCannotDistributeErr, "No.");

                        // CurrPage.PurchLines.Page.CreateItem();   // BEDAV MTH 29.06.15 ausk.
                        Clear(ItemDistributionMgt_LC);
                        ItemDistributionMgt_LC.CreateDistribHeaderFromPurchOrder(Rec);
                        Commit();

                        DistributionHeader_LT.Reset();
                        DistributionHeader_LT.SetRange("Allocation Type", DistributionHeader_LT."Allocation Type"::Purchase);
                        DistributionHeader_LT.SetRange("Source Document No.", "No.");
                        Page.RunModal(Page::"Item Distribution List", DistributionHeader_LT)
                    end;
                }
                action(Verteilerposten)
                {
                    ApplicationArea = All;
                    Caption = 'Verteilerposten';
                    Tooltip = 'Verteilerposten';
                    Image = Entries;
                    RunObject = Page "Distribution Entry List";
                    RunPageLink = "Source Type" = CONST(39),
                                "Source Subtype" = FIELD("Document Type"),
                                "Source No." = FIELD("No.");
                    RunPageView = SORTING("Source No.", "Source Type", "Distribution No.");
                }
                action("Order Split Single Sizes")
                {
                    ApplicationArea = All;
                    Caption = 'Order Split Single Sizes';
                    Tooltip = 'Order Split Single Sizes';
                    Image = NewTimesheet;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        OrderSplitMgt_LC: Codeunit "Purch. Order Split Mgt.";
                    begin
                        Clear(OrderSplitMgt_LC);
                        OrderSplitMgt_LC.CallOrderSplit(Rec);
                    end;
                }
                action("Order Split List")
                {
                    ApplicationArea = All;
                    Caption = 'Order Split List';
                    Tooltip = 'Order Split List';
                    Image = Timesheet;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "Purch. Order Split List";
                    RunPageLink = "Source Document No." = FIELD("No.");
                }
                action("Splited Purchase Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Splited Purchase Orders';
                    Tooltip = 'Splited Purchase Orders';
                    Image = CreateLinesFromTimesheet;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "Purchase Order List";
                    RunPageLink = "Attached to Order" = FIELD("No.");
                }
            }
        }

        addafter(MoveNegativeLines)
        {
            action("Get items from quote")
            {
                ApplicationArea = All;
                Caption = 'Get items from quote';
                Tooltip = 'Get items from quote';
                Image = GetLines;
                ShortCutKey = 'Shift+F11';

                trigger OnAction()
                begin
                    GetQuoteLines_FN(Rec);
                end;
            }
        }

        addafter("F&unctions")
        {
            action("Create Label Print Job")
            {
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Description = 'FN,LPJ';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the purchase order will be created.';

                trigger OnAction()
                var
                    LabelPrintJobMgt_LC: Codeunit "Label Print Job Mgt.";
                begin
                    // beterna THK 17.04.20
                    LabelPrintJobMgt_LC.CreateLabelPrintJobFromPurchaseOrder(Rec, false, false, false, true);
                end;
            }
            action("Create OUT ORDERS (Manual)")
            {
                ApplicationArea = All;
                Caption = 'Create OUT ORDERS (Manual)';
                Tooltip = 'Create OUT ORDERS (Manual)';
                Image = NewDocument;

                trigger OnAction()
                var
                    EDIExportHandler_LT: Record "EDI Export Handler";
                    EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                begin
                    // BEDAV CZ 10.03.16
                    EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Purchase Header", "Document Type".AsInteger(), "No.", EDIExportHandler_LT."EDI Document Type"::"OUT ORDERS", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);
                end;
            }

            action("Process chain")
            {
                ApplicationArea = All;
                Caption = 'Process chain';
                Tooltip = 'Process chain';
                Image = Shipment;

                trigger OnAction()
                var
                    ProcessChainHeader_LT: Record "Process Chain Header";
                begin
                    ProcessChainHeader_LT.Reset();
                    ProcessChainHeader_LT.SetCurrentKey("Assigned Order No.");
                    ProcessChainHeader_LT.SetRange("Assigned Order No.", "No.");
                    if not ProcessChainHeader_LT.FindFirst() then begin
                        ProcessChainHeader_LT.Init();
                        ProcessChainHeader_LT."No." := '';
                        ProcessChainHeader_LT."Assigned Order No." := "No.";
                        ProcessChainHeader_LT.Insert(true);
                    end;
                    Commit();
                    Page.RunModal(Page::"Process Chain List", ProcessChainHeader_LT);
                end;
            }
            group(Cancel)
            {
                Caption = 'Cancel';
                Image = CancelAllLines;
                action("Activate cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Activate cancel';
                    Tooltip = 'Activate cancel';
                    Image = Start;

                    trigger OnAction()
                    begin
                        CurrPage.PurchLines.Page.CancelSelectedLines(true);
                        CurrPage.Update(false);
                    end;
                }
                action("Deactivate cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Deactivate cancel';
                    Tooltip = 'Deactivate cancel';
                    Image = Stop;

                    trigger OnAction()
                    begin
                        CurrPage.PurchLines.Page.CancelSelectedLines(false);
                        CurrPage.Update(false);
                    end;
                }
            }
            action("Create &Keep in Stock Qties.")
            {
                ApplicationArea = All;
                Caption = 'Create &Keep in Stock Qties.';
                Tooltip = 'Create &Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    KeepInStockMgt_LC: Codeunit "Keep In Stock Mgt.";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';
                begin
                    // Fashion BEDAV YB 29.11.16 ...
                    if not Confirm(CreateKeepInStockQtyQst) then
                        exit;

                    KeepInStockMgt_LC.CreateKeepInStockQtyFromPurchOrder(Rec, true);
                    // ... Fashion BEDAV YB 29.11.16
                end;
            }
            action("Create Ident Numbers")
            {
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                Tooltip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    IdentNoMgt_LC: Codeunit "Ident No. Mgmt.";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';
                begin
                    IdentNoMgt_LC.CreateIdentNoFromPurchOrder(Rec);
                    Message(IdentNumbersCreatedMsg);
                end;
            }
        }

        addlast(Print)
        {
            action("Email Confirmation")
            {
                ApplicationArea = All;
                Caption = 'Email Confirmation';
                Tooltip = 'Email Confirmation';
                Ellipsis = true;
                Image = Email;

                trigger OnAction()
                var
                    DocumentPrintFunctions_LC: Codeunit "Document Print Functions";
                begin
                    DocumentPrintFunctions_LC.EmailPurchOrder_FN(Rec);  // beterna CLI 10.05.19
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.PurchLines.Page.SetVendorColourVisible("Buy-from Vendor No.");  // BEDAV USC 05.11.15
    end;

    trigger OnOpenPage()
    var
        ProvidingSetup_LT: Record "Providing Setup";
    begin
        ShowAllColours_G := true;

        // beterna MTH 25.07.18...
        if not ProvidingSetup_LT.Get() then
            Clear(ProvidingSetup_LT);

        ProductionSubVisibile_G := ProvidingSetup_LT."Component Providing active";
        // ...beterna MTH 25.07.18
    end;

    var
        IsCompleteDocument_G: Boolean;
        ProductionSubVisibile_G: Boolean;
        ShowAllColours_G: Boolean;

    [Scope('OnPrem')]
    procedure GetQuoteLines_FN(PurchaseHeader_PT: Record "Purchase Header")
    var
        PurchLinSel_LP: Page "Purchase Lines Selection";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromPurchaseOrder(PurchaseHeader_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
    end;
}
