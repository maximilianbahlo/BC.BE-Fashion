/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079222 "Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addafter(Control16)
        {
            field("Def. Condition"; "Def. Condition")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Condition.';
            }
            field("Sanction Template No."; "Sanction Template No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sanction Template No.';
            }
        }

        addafter("Address & Contact")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field("Vendor Type"; "Vendor Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Type.';
                    Importance = Promoted;
                }
                field("No. of Agencies Assigned"; "No. of Agencies Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Agencies Assigned.';
                }
                field("No. of Factories Assigned"; "No. of Factories Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Factories Assigned.';
                }
                field("Supplier of Goods"; "Supplier of Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier of Goods.';
                }
                field("Factory Certified"; "Factory Certified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the factory is certified.';
                }
                field("Certification No."; "Certification No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Certification No.';
                }
                field("Use Vendor Colours"; "Use Vendor Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Vendor Colours are used.';
                }
                field("Unified Vendor Colour List"; "Unified Vendor Colour List")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a unified vendor colour list is used.';
                }
                field("Purchase only allowed Variants"; "Purchase only allowed Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only allowed item variants can be purchased.';
                }
                field("Prod. Component Location Code"; "Prod. Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Component Location Code.';
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Type.';
                }
                field("Retail Consigment Net Margin"; "Retail Consigment Net Margin")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Net Margin.';
                }
                field("Process POS Return Sale per"; "Process POS Return Sale per")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing type of returned sales at the POS.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("No. of Vendor GLN"; "No. of Vendor GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Vendor GLN.';
                }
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

        addafter("Delivery Reminder Terms")
        {
            field("Shipping Agent Code"; "Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
        }
    }

    actions
    {
        addafter(VendorReportSelections)
        {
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
            action(Agencies)
            {
                ApplicationArea = All;
                Caption = 'Agencies';
                Tooltip = 'Agencies';
                Image = CalculateRemainingUsage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Agencies Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
            action(Factories)
            {
                ApplicationArea = All;
                Caption = 'Factories';
                Tooltip = 'Factories';
                Image = Production;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Factories Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
        }

        modify(Items)
        {
            Promoted = true;
            PromotedCategory = Process;
        }

        modify(Prices)
        {
            Promoted = true;
            PromotedCategory = Process;
        }

        addafter(Documents)
        {
            group("<Action1117300019>")
            {
                Caption = 'Information';
                action("<Action1117300020>")
                {
                    ApplicationArea = All;
                    Caption = 'Pu&rchase Order Statistic';
                    Tooltip = 'Pu&rchase Order Statistic';
                    Ellipsis = true;
                    Image = Statistics;
                    Promoted = false;
                    RunObject = Page "Purchase Order Statistic Filt.";
                    RunPageLink = "Buy-from Vendor No. Filter" = FIELD("No.");
                }
                action("<Action1117300021>")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Tooltip = 'Purchase Lines Selection';
                    Ellipsis = true;
                    Image = GetLines;
                    Promoted = false;
                    RunObject = Page "Purchase Lines Selection";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("<Action1117300022>")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    Promoted = false;
                    RunObject = Page "Inventory Matrix";
                    RunPageLink = "Vendor Filter" = FIELD("No.");
                }
            }
        }

        addafter("Item &Tracking Entries")
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("Posted Invoice")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoice';
                    Tooltip = 'Posted Invoice';
                    Image = PostedTaxInvoice;
                    RunObject = Page "Posted Purchase Invoices";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Receipts';
                    Tooltip = 'Posted Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    Tooltip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Purchase Credit Memos";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Return Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipment';
                    Tooltip = 'Posted Return Shipment';
                    Image = PostedReturnReceipt;
                    RunObject = Page "Posted Return Shipments";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
            }
            separator(Action5079338)
            {
            }
            action("Purchase Order Archiv")
            {
                ApplicationArea = All;
                Caption = 'Purchase Order Archiv';
                Tooltip = 'Purchase Order Archiv';
                Image = Archive;
                RunObject = Page "Purchase Order Archives";
                RunPageLink = "Buy-from Vendor No." = FIELD("No.");
            }
        }

        addafter(NewPurchaseInvoice)
        {
            action(NewPurchaseInvoice_FN)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoice';
                Image = NewPurchaseInvoice;
                Promoted = true;
                PromotedCategory = Category6;
                RunPageMode = Create;
                ToolTip = 'Create a new purchase invoice for items or services.';
                Visible = NOT IsOfficeAddin_G;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    PurchaseHeader.Init();
                    PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Invoice);
                    PurchaseHeader.Insert(true);
                    PurchaseHeader.Validate("Buy-from Vendor No.", "No.");
                    PurchaseHeader.Modify(true);
                    Page.Run(Page::"Purchase Invoice", PurchaseHeader);
                end;
            }
        }

        addafter(NewPurchaseOrder)
        {
            action(NewPurchaseOrder_FN)
            {
                ApplicationArea = Suite;
                Caption = 'Purchase Order';
                Image = Document;
                Promoted = true;
                PromotedCategory = Category6;
                RunPageMode = Create;
                ToolTip = 'Create a new purchase order.';
                Visible = NOT IsOfficeAddin_G;

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                begin
                    PurchaseHeader.Init();
                    PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Order);
                    PurchaseHeader.Insert(true);
                    PurchaseHeader.Validate("Buy-from Vendor No.", "No.");
                    PurchaseHeader.Modify(true);
                    Page.Run(Page::"Purchase Order", PurchaseHeader);
                end;
            }
        }

        addafter(Templates)
        {
            action(Colours)
            {
                ApplicationArea = All;
                Caption = 'Colours';
                Tooltip = 'Colours';
                Enabled = "Use Vendor Colours";
                Image = Category;
                RunObject = Page "Vendor Colours";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Vendor Colour Code");
            }
            action("Supplier Condition")
            {
                ApplicationArea = All;
                Caption = 'Supplier Condition';
                Tooltip = 'Supplier Condition';
                Image = SetupPayment;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Supplier Conditions";
                RunPageLink = Type = CONST(Vendor),
                                  "Source No." = FIELD("No.");
                RunPageView = SORTING(Type, "Source No.", Code);
            }
            action(Oversizes)
            {
                ApplicationArea = All;
                Caption = 'Oversizes';
                Tooltip = 'Oversizes';
                Image = Segment;
                RunObject = Page "Vendor Oversizes";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Size Run", Size);
            }
            action(Brands)
            {
                ApplicationArea = All;
                Caption = 'Brands';
                Tooltip = 'Brands';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Brands Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Brand Code");
            }
            action("Vendors Item Categories")
            {
                ApplicationArea = All;
                Caption = 'Vendors Item Categories';
                Tooltip = 'Vendors Item Categories';
                Image = ItemGroup;
                RunObject = Page "Item Category Vendor";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Sort Field");
            }
        }

        addafter("Purchase Journal")
        {
            action("Init OUT SLSRPT Entries")
            {
                ApplicationArea = All;
                Caption = 'Init OUT SLSRPT Entries';
                Tooltip = 'Init OUT SLSRPT Entries';
                Image = InsertBalanceAccount;

                trigger OnAction()
                var
                    OUTSLSRPTMgt_LC: Codeunit "OUT SLSRPT Mgt.";
                begin
                    OUTSLSRPTMgt_LC.InitializeOutSlsrptEntry("No.");
                end;
            }
        }

        addafter("Vendor - Balance to Date")
        {
            action("Outstanding Orders")
            {
                ApplicationArea = All;
                Caption = 'Outstanding Orders';
                Tooltip = 'Outstanding Orders';
                Image = "Report";
                RunObject = Report "Outstanding Orders";
            }
        }
    }

    trigger OnOpenPage()
    begin
        IsOfficeAddin_G := OfficeMgt_GC.IsAvailable();
    end;

    var
        OfficeMgt_GC: Codeunit "Office Management";
        IsOfficeAddin_G: Boolean;
}
