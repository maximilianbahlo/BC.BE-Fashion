pageextension 5079222 "Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addafter(Control16)
        {
            field("Def. Condition"; "Def. Condition")
            {
            }
            field("Sanction Template No."; "Sanction Template No.")
            {
            }
        }

        addafter("Address & Contact")
        {
            group(Fashion)
            {
                Caption = 'Fashion';
                field("Vendor Type"; "Vendor Type")
                {
                    Importance = Promoted;
                }
                field("No. of Agencies Assigned"; "No. of Agencies Assigned")
                {
                }
                field("No. of Factories Assigned"; "No. of Factories Assigned")
                {
                }
                field("Supplier of Goods"; "Supplier of Goods")
                {
                }
                field("Factory Certified"; "Factory Certified")
                {
                }
                field("Certification No."; "Certification No.")
                {
                }
                field("Use Vendor Colours"; "Use Vendor Colours")
                {
                }
                field("Unified Vendor Colour List"; "Unified Vendor Colour List")
                {
                }
                field("Purchase only allowed Variants"; "Purchase only allowed Variants")
                {
                }
                field("Prod. Component Location Code"; "Prod. Component Location Code")
                {
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                field("Retail Consigment Type"; "Retail Consigment Type")
                {
                }
                field("Retail Consigment Net Margin"; "Retail Consigment Net Margin")
                {
                }
                field("Process POS Return Sale per"; "Process POS Return Sale per")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("No. of Vendor GLN"; "No. of Vendor GLN")
                {
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }

        addafter("Delivery Reminder Terms")
        {
            field("Shipping Agent Code"; "Shipping Agent Code")
            {
            }
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
            }
        }
    }

    actions
    {
        addafter(VendorReportSelections)
        {
            action("&External Procedures")
            {
                Caption = '&External Procedures';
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
                Caption = 'Agencies';
                Image = CalculateRemainingUsage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Agencies Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
            action(Factories)
            {
                Caption = 'Factories';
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
                    Caption = 'Pu&rchase Order Statistic';
                    Ellipsis = true;
                    Image = Statistics;
                    Promoted = false;
                    RunObject = Page "Purchase Order Statistic Filt.";
                    RunPageLink = "Buy-from Vendor No. Filter" = FIELD("No.");
                }
                action("<Action1117300021>")
                {
                    Caption = 'Purchase Lines Selection';
                    Ellipsis = true;
                    Image = GetLines;
                    Promoted = false;
                    RunObject = Page "Purchase Lines Selection";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("<Action1117300022>")
                {
                    Caption = 'Inventory Information Matrix';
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
                    Caption = 'Posted Invoice';
                    RunObject = Page "Posted Purchase Invoices";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Receipts")
                {
                    Caption = 'Posted Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Credit Memos")
                {
                    Caption = 'Posted Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("Posted Return Shipment")
                {
                    Caption = 'Posted Return Shipment';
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
                Caption = 'Purchase Order Archiv';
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
                Caption = 'Colours';
                Enabled = "Use Vendor Colours";
                Image = Category;
                RunObject = Page "Vendor Colours";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Vendor Colour Code");
            }
            action("Supplier Condition")
            {
                Caption = 'Supplier Condition';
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
                Caption = 'Oversizes';
                Image = Segment;
                RunObject = Page "Vendor Oversizes";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Size Run", Size);
            }
            action(Brands)
            {
                Caption = 'Brands';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Brands Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Brand Code");
            }
            action("Vendors Item Categories")
            {
                Caption = 'Vendors Item Categories';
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
                Caption = 'Init OUT SLSRPT Entries';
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
                Caption = 'Outstanding Orders';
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
