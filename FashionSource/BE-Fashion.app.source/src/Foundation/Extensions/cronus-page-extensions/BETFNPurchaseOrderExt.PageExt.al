/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079403 "BET FN Purchase Order Ext" extends "Purchase Order"
{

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
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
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
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                }
            }
        }

        addafter(PurchLines)
        {
            part("BET FN Purchase Component Subp"; "BET FN Purchase Component Subp")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
                Provider = PurchLines;
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No."),
                              "Document Line No." = field("Line No.");
                SubPageView = sorting("Document Type", "Document No.", "Document Line No.", "Line No.");
                Visible = ProductionSubVisibile;
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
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
                    AccessByPermission = tabledata "BET FN EDI Setup" = r;
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN EDI Order No Vendor"; Rec."BET FN EDI Order No Vendor")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = r;
                    ApplicationArea = All;
                    Editable = false;
                }
                field("BET FN Send As EDI"; Rec."BET FN Send As EDI")
                {
                    AccessByPermission = tabledata "BET FN EDI Setup" = r;
                    ApplicationArea = All;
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
                        Importance = Promoted;
                    }
                    field("BET FN Agency Name"; Rec."BET FN Agency Name")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Agency Name 2"; Rec."BET FN Agency Name 2")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency Address"; Rec."BET FN Agency Address")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency Address 2"; Rec."BET FN Agency Address 2")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency City"; Rec."BET FN Agency City")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency Posting Code"; Rec."BET FN Agency Posting Code")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency County"; Rec."BET FN Agency County")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                    }
                    field("BET FN Agency Country Rgn Code"; Rec."BET FN Agency Country Rgn Code")
                    {
                        AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                }
                group("BET FN Factory")
                {
                    Caption = 'Factory';
                    field("BET FN Factory No"; Rec."BET FN Factory No")
                    {
                        ApplicationArea = All;
                        Importance = Promoted;
                    }
                    field("BET FN Factory Name"; Rec."BET FN Factory Name")
                    {
                        AccessByPermission = tabledata "BET FN Factories Assigned" = r;
                        ApplicationArea = All;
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
                    Importance = Promoted;
                }
                field("BET FN Order Season"; Rec."BET FN Order Season")
                {
                    ApplicationArea = All;
                }
                field("BET FN Supplier Condition"; Rec."BET FN Supplier Condition")
                {
                    ApplicationArea = All;
                }
                field("BET FN Value Date Days"; Rec."BET FN Value Date Days")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                    ObsoleteTag = '28.4';
                }
                field("BET FN Value Date Date"; Rec."BET FN Value Date Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                    ObsoleteTag = '28.4';
                }
                field("BET FN IsCompleteDocument"; IsCompleteDocument)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document is complete.';
                    Caption = 'Complete document';
                }
                field("BET FN ShowAllColours"; ShowAllColours)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the document contains all colours.';
                    Caption = 'All Colours';
                }
                field("BET FN Shipping Agent Code"; Rec."BET FN Shipping Agent Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Shipping Agt Serv Code"; Rec."BET FN Shipping Agt Serv Code")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount Type"; Rec."BET FN Discount Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 1 Pctg"; Rec."BET FN Discount 1 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 2 Pctg"; Rec."BET FN Discount 2 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 3 Pctg"; Rec."BET FN Discount 3 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 4 Pctg"; Rec."BET FN Discount 4 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Discount 5 Pctg"; Rec."BET FN Discount 5 Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Total Discount Pctg"; Rec."BET FN Total Discount Pctg")
                {
                    ApplicationArea = All;
                }
                field("BET FN Order Type Variable2"; Rec."BET FN Order Type Variable")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("BET FN Replenishment No"; Rec."BET FN Replenishment No")
                {
                    ApplicationArea = All;
                }
                field("BET FN NOS Order"; Rec."BET FN NOS Order")
                {
                    ApplicationArea = All;
                }
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Comp. Prov. Finished"; Rec."BET FN Comp. Prov. Finished")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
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
                AccessByPermission = tabledata "BET FN Intercompany Setup" = r;
                ApplicationArea = All;
                Visible = Rec."BET FN IC Drop Shipping";
            }
        }
    }

    actions
    {
        addafter(Dimensions)
        {
            action("BET FN Statistic")
            {
                AccessByPermission = tabledata "BET FN Planning Setup" = r;
                ApplicationArea = All;
                Caption = 'OTB Statistic';
                ToolTip = 'OTB Statistic';
                Image = CalculatePlan;

                trigger OnAction()
                var
                    PurchHeader: Record "Purchase Header";
                    BETFNOTBStatistic: Page "BET FN OTB Statistic";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    PurchHeader.Reset();
                    PurchHeader.SetRange("Document Type", Rec."Document Type");
                    PurchHeader.SetRange("No.", Rec."No.");
                    if PurchHeader.FindFirst() then begin
                        BETFNOTBStatistic.SetRecord(PurchHeader);
                        BETFNOTBStatistic.RunModal();
                    end;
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
                    BETFNExtendedDocumentStatistic: Page "BET FN Ext. Doc. Statistic";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNExtendedDocumentStatistic.SetSourceDoc(Rec);
                    BETFNExtendedDocumentStatistic.Run();
                end;
            }

            action("BET FN Visual Overview")
            {
                Caption = 'Visual Overview';
                Image = View;
                ApplicationArea = All;
                ToolTip = 'Opens a visual overview of the items ordered in the purchase lines.';

                trigger OnAction()
                var
                    VisualDocMgt: Codeunit "Visual Doc. Mgt.";
                    VisualDocSortingBy: Enum "Visual Doc. Sorting By";
                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    VisualDocMgt.ShowVisualDocOverview(Database::"Purchase Line", Rec."Document Type".AsInteger(), Rec."No.", VisualDocSortingBy::" ");
                end;
            }
        }

        addlast("O&rder")
        {
            action("BET FN &External Procedures")
            {
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
                ApplicationArea = All;
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef: RecordRef;

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    RecordRef.GetTable(Rec);
                    BETFNFashionDocumentMgt.EditDocuments(RecordRef);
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
                BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
            begin
                BETFNAvailabilityCalcMgt.ShowPurchInvoicesFromOrder(Rec."No.");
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
                    BETFNLicenseCheckMgt.CheckLicense();

                    ApprovalEntries.SetRecordFilters(Database::"Purchase Header", Rec."Document Type", Rec."No.");
                    ApprovalEntries.Run();
                end;
            }
            action("BET FN Identification Nos")
            {
                AccessByPermission = tabledata "BET FN Identification Card" = r;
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
                AccessByPermission = tabledata "BET FN Label Print Job Header" = r;
                ApplicationArea = All;
                Caption = 'Label Print Jobs';
                Image = PrintChecklistReport;
                RunObject = page "BET FN Label Print Jobs";
                RunPageLink = "Source Type" = const(38),
                                  "Source Subtype" = const(1),
                                  "Source No." = field("No.");
                ToolTip = 'Shows all label print jobs that were created from this purchase order.';
            }
            action("BET FN Advices2")
            {
                AccessByPermission = tabledata "BET FN Advice Header" = r;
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
                AccessByPermission = tabledata "BET FN Advice Header" = r;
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
                AccessByPermission = tabledata "BET FN Quality Check Setup" = r;
                ApplicationArea = All;
                Caption = 'Quality Checks';
                ToolTip = 'Quality Checks';
                Image = Documents;
                RunObject = page "BET FN Quality Checksum";
                RunPageLink = "Order No." = field("No.");
            }
            action("BET FN Component Providings")
            {
                AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                ApplicationArea = All;
                Caption = 'Component Providings';
                ToolTip = 'Component Providings';
                Image = ItemVariant;

                trigger OnAction()
                var
                    BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    Clear(BETFNPurchaseComponentMgt);
                    BETFNPurchaseComponentMgt.GetComponentProvidings(Rec);
                end;
            }
        }

        addlast(navigation)
        {
            action("BET FN Verteilerposten")
            {
                AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = r;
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
                AccessByPermission = tabledata "BET FN Purchase Order Spt Hdr" = rimd;
                ApplicationArea = All;
                Caption = 'Create Order Split';
                ToolTip = 'Create an order split to transfer remaining quantities of single sizes to a new purchase order.';
                Image = Splitlines;

                trigger OnAction()
                var
                    BETFNPurchaseOrderSplitMgt: Codeunit "BET FN Purchase Order Spt Mgt";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNPurchaseOrderSplitMgt.CallOrderSplit(Rec);
                end;
            }
        }

        addafter("F&unctions")
        {
            action("BET FN Create Label Print Job")
            {
                AccessByPermission = tabledata "BET FN Label Print Job Header" = rimd;
                ApplicationArea = All;
                Caption = 'Create Label Print Job';
                Image = PrintForm;
                ToolTip = 'One label print job per label type of the used items in the purchase order will be created.';

                trigger OnAction()
                var
                    BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    BETFNLabelPrintJobMgt.CreateLabelPrintJobFromPurchaseOrder(Rec, false, false, false, true);
                end;
            }
            group("BET FN Cancel")
            {
                Caption = 'Cancel';
                Image = CancelAllLines;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#47585 Pending removal - will be removed in future releases.';
                ObsoleteTag = '27.2';

                action("BET FN Activate Cancel")
                {
                    ApplicationArea = All;
                    Caption = 'Activate cancel';
                    ToolTip = 'Activate cancel';
                    Image = Start;

                    trigger OnAction()
                    var
                        PurchaseLine: Record "Purchase Line";
                        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";

                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        CurrPage.PurchLines.Page.SetSelectionFilter(PurchaseLine);
                        BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, true);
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
                    var
                        PurchaseLine: Record "Purchase Line";
                        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";

                    begin
                        // [licensing]
                        BETFNLicenseCheckMgt.CheckLicense();

                        CurrPage.PurchLines.Page.SetSelectionFilter(PurchaseLine);
                        BETFNPurchaseLineFunctions.BETFNCancelSelectedLines(PurchaseLine, false);
                        CurrPage.Update(false);
                    end;
                }
            }
            action("BET FN Create &Keep In Stock Qties.")
            {
                AccessByPermission = tabledata "BET FN Keep In Stock Qties" = rimd;
                ApplicationArea = All;
                Caption = 'Create Keep in Stock Qties.';
                ToolTip = 'Create Keep in Stock Qties.';
                Image = CreateForm;

                trigger OnAction()
                var
                    BETFNKeepInStockMgt: Codeunit "BET FN Keep In Stock Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CreateKeepInStockQtyQst: Label 'Would you like to create the keep in stock quantities?';

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();
                    if not ConfirmManagement.GetResponse(CreateKeepInStockQtyQst, false) then
                        exit;

                    BETFNKeepInStockMgt.CreateKeepInStockQtyFromPurchOrder(Rec, true);
                end;
            }


            group("BET FN Component Providing")
            {
                Caption = 'Component Providing';
                Image = Shipment;

                action("BET FN Show Component List")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Show Component List';
                    ToolTip = 'Shows a summary of all components included in this purchase order.';
                    Image = ShowList;
                    trigger OnAction()
                    var
                        TempBETFNPurchaseComponentLine: Record "BET FN Purchase Component Line" temporary;
                        PageManagement: Codeunit "Page Management";
                        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
                    begin
                        Clear(BETFNPurchaseComponentMgt);
                        BETFNPurchaseComponentMgt.CreateTempComponentSummary(TempBETFNPurchaseComponentLine, Rec);
                        PageManagement.PageRunModal(TempBETFNPurchaseComponentLine);
                    end;
                }


                action("BET FN Update Bom List")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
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

                action("BET FNFinish Production Order")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Finish Purchase Order';
                    ToolTip = 'Purchase order will be finished and the remaining provided quantities will be posted out of the producer location.';
                    Image = Completed;

                    trigger OnAction()
                    var
                        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
                    begin
                        BETFNPurchaseComponentMgt.ManualFinishComponentProviding(Rec);
                    end;
                }
                action("BET FN Cancel Component Providing")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Cancel Component Providing';
                    ToolTip = 'Cancel Component Providing';
                    Image = Cancel;

                    trigger OnAction()
                    var
                        BETFNCompProvCancelMgt: Codeunit "BET FN Comp. Prov. Cancel Mgt.";
                    begin
                        BETFNCompProvCancelMgt.CancelComponentProviding(Rec);
                    end;
                }
                action("BET FN Comp. Prov. Posting Entries")
                {
                    AccessByPermission = tabledata "BET FN Component Providing Hdr" = r;
                    ApplicationArea = All;
                    Caption = 'Component Providing Posting Entries';
                    ToolTip = 'Open the posting evidence entries for this purchase order.';
                    Image = Entries;

                    trigger OnAction()
                    var
                        BETFNPostingCompProvMgt: Codeunit "BET FN Posting Comp Prov Mgt";
                    begin
                        BETFNPostingCompProvMgt.ShowPostingEntriesForPurchaseOrder(Rec);
                    end;
                }
            }

            action("BET FN Create Identification Numbers")
            {
                AccessByPermission = tabledata "BET FN Identification Card" = rim;
                ApplicationArea = All;
                Caption = 'Create Ident Numbers';
                ToolTip = 'Create Ident Numbers';
                Image = CreateSerialNo;

                trigger OnAction()
                var
                    BETFNIdentNoMgt: Codeunit "BET FN Identification No Mgt";
                    IdentNumbersCreatedMsg: Label 'Ident Numbers created';

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNIdentNoMgt.CreateIdentNoFromPurchOrder(Rec);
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
                    BETFNDocumentPrintFunctions: Codeunit "BET FN Document Print Funcs";

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    BETFNDocumentPrintFunctions.EmailPurchOrderDirectly(Rec);
                end;
            }
        }

        addlast(processing)
        {
            action("BET FN &Distribute By Branch")
            {
                AccessByPermission = tabledata "BET FN Distribution Hdr Purch" = rim;
                ApplicationArea = All;
                Caption = 'Distribute by Branches';
                ToolTip = 'Distribute by Branches';
                Image = OrderTracking;

                trigger OnAction()
                var
                    BETFNDistributionHeader: Record "BET FN Distribution Hdr Purch";
                    BETFNItemDistributionMgt: Codeunit "BET FN Item Distribution Mgt";
                    DirectOrderCannotDistributeErr: Label 'Direct order can not distribute %1once more.', Comment = '%1';

                begin
                    // [licensing]
                    BETFNLicenseCheckMgt.CheckLicense();

                    if Rec."BET FN Direct Order" then
                        Error(DirectOrderCannotDistributeErr, Rec."No.");
                    Clear(BETFNItemDistributionMgt);
                    BETFNItemDistributionMgt.CreateDistribHeaderFromPurchOrder(Rec);
                    Commit(); // persist the created changes before opening the page
                    BETFNDistributionHeader.Reset();
                    BETFNDistributionHeader.SetRange("Allocation Type", BETFNDistributionHeader."Allocation Type"::Purchase);
                    BETFNDistributionHeader.SetRange("Source Document No.", Rec."No.");
                    Page.RunModal(Page::"BET FN Item Distribution List", BETFNDistributionHeader)
                end;
            }

            action("BET FN Fill Original Quantity")
            {
                ApplicationArea = All;
                Caption = 'Fill Original Quantity';
                ToolTip = 'Updates Original Quantity with Quantity for item lines and overwrites previous values.';
                Image = UpdateDescription;

                trigger OnAction()
                var
                    BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
                    UpdatedLines: Integer;
                    OriginalQtyFilledMsg: Label '%1 purchase lines updated.', Comment = '%1 is the number of lines that have been updated.';
                begin

                    UpdatedLines := BETFNPurchaseLineFunctions.FillOriginalQuantityFromHeader(Rec);
                    Message(OriginalQtyFilledMsg, UpdatedLines);
                end;
            }
        }
        addlast("O&rder")
        {
            action("BET FN Order Split List")
            {
                AccessByPermission = tabledata "BET FN Purchase Order Spt Hdr" = r;
                ApplicationArea = All;
                Caption = 'Order Splits';
                ToolTip = 'Order Splits';
                Image = ShowList;
                RunObject = page "BET FN Purchase Order Split Lt";
                RunPageLink = "Source Document No." = field("No.");
            }
            action("BET FN Splited Purchase Orders")
            {
                AccessByPermission = tabledata "BET FN Purchase Order Spt Hdr" = r;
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
            actionref("BET FN Visual Overview_Promoted"; "BET FN Visual Overview")
            {
            }
            actionref("BET FN &External Procedures_Promoted"; "BET FN &External Procedures")
            {
            }
            actionref("BET FN &Distribute By Branch_Promoted"; "BET FN &Distribute By Branch")
            {
            }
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
        CurrPage.PurchLines.Page.BETFNSetVendorColourVisible(Rec."Buy-from Vendor No.");
        CurrPage."BET FN ICDS Factbox".Page.SetSourceRecord(Rec);
    end;

    trigger OnOpenPage()
    var
        BETFNPurchaseHeaderFuncs: Codeunit "BET FN Purchase Header Funcs";
    begin
        BETFNPurchaseHeaderFuncs.PreparePageSettings_FN(ShowAllColours, ProductionSubVisibile, ShowExpRecDateMandatory, UseAssignedColours);
    end;

    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        IsCompleteDocument: Boolean;
        ProductionSubVisibile: Boolean;
        ShowAllColours: Boolean;
        ShowExpRecDateMandatory: Boolean;

    /// <summary>
    /// BETFNGetQuoteLines.
    /// </summary>
    /// <param name="PurchaseHeader_PT">Record "Purchase Header".</param>
    procedure BETFNGetQuoteLines(PurchaseHeader_PT: Record "Purchase Header")
    var
        BETFNPurchaseLinesSelection: Page "BET FN Purchase Lines Selctn";
    begin
        Clear(BETFNPurchaseLinesSelection);
        BETFNPurchaseLinesSelection.SetValuesFromPurchaseOrder(PurchaseHeader_PT);
        BETFNPurchaseLinesSelection.LookupMode(true);
        BETFNPurchaseLinesSelection.RunModal();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal -Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt1: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt1.CheckLicense();
    end;

    var
        UseAssignedColours: Boolean;
}
