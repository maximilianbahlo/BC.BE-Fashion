/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079222 "BET FN Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addafter(Control16)
        {
            field("BET FN Def Condition"; Rec."BET FN Def Condition")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Condition.';
            }
            field("BET FN Sanction Template No"; Rec."BET FN Sanction Template No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sanction Template No.';
            }
        }

        addafter("Address & Contact")
        {
            group("BET FN Fashion")
            {
                Caption = 'Fashion';
                field("BET FN Vendor Type"; Rec."BET FN Vendor Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Type.';
                    Importance = Promoted;
                }
                field("BET FN No Of Agencies Assigned"; Rec."BET FN No Of Agencies Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Agencies Assigned.';
                }
                field("BET FN No Of Factories Assgd"; Rec."BET FN No Of Factories Assgd")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Factories Assigned.';
                }
                field("BET FN Supplier Of Goods"; Rec."BET FN Supplier Of Goods")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Supplier of Goods.';
                }
                field("BET FN Factory Certified"; Rec."BET FN Factory Certified")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the factory is certified.';
                }
                field("BET FN Certification No"; Rec."BET FN Certification No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Certification No.';
                }
                field("BET FN Use Vendor Colours"; Rec."BET FN Use Vendor Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Vendor Colours are used.';
                }
                field("BET FN Unified Vend Colour Lt"; Rec."BET FN Unified Vend Colour Lt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a unified vendor colour list is used.';
                }
                field("BET FN Purch Only Allowd Vrnts"; Rec."BET FN Purch Only Allowd Vrnts")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if only allowed item variants can be purchased.';
                }
                field("BET FN Prodctn Comp Loc Code"; Rec."BET FN Prodctn Comp Loc Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Product Component Location Code.';
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN Retail Consignment Type"; Rec."BET FN Retail Consignment Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Type.';
                }
                field("BET FN Retail Consgt Net Marg"; Rec."BET FN Retail Consgt Net Marg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consigment Net Margin.';
                }
                field("BET FN Procs POS Ret Sale Per"; Rec."BET FN Procs POS Ret Sale Per")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing type of returned sales at the POS.';
                }
                field("BET FN EDI Partner Code"; Rec."BET FN EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("BET FN No Of Vendor GLN"; Rec."BET FN No Of Vendor GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Vendor GLN.';
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }

        addafter("Delivery Reminder Terms")
        {
            field("BET FN Shipping Agent Code"; Rec."Shipping Agent Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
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
            action("BET FN &External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
            action("BET FN Agencies")
            {
                ApplicationArea = All;
                Caption = 'Agencies';
                Tooltip = 'Agencies';
                Image = CalculateRemainingUsage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Agencies Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
            action("BET FN Factories")
            {
                ApplicationArea = All;
                Caption = 'Factories';
                Tooltip = 'Factories';
                Image = Production;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Factories Assigned";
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
            group("BET FN Information")
            {
                Caption = 'Information';
                action("BET FN Pu&rchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Pu&rchase Order Statistic';
                    Tooltip = 'Pu&rchase Order Statistic';
                    Ellipsis = true;
                    Image = Statistics;
                    Promoted = false;
                    RunObject = Page "BET FN Purchase Ord Stats Fltr";
                    RunPageLink = "Buy-from Vendor No. Filter" = FIELD("No.");
                }
                action("BET FN Purchase Lines Selection")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    Tooltip = 'Purchase Lines Selection';
                    Ellipsis = true;
                    Image = GetLines;
                    Promoted = false;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    Promoted = false;
                    RunObject = Page "BET FN Inventory Matrix";
                    RunPageLink = "Vendor Filter" = FIELD("No.");
                }
            }
        }

        addafter("Item &Tracking Entries")
        {
            group("BET FN Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("BET FN Posted Invoice")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoice';
                    Tooltip = 'Posted Invoice';
                    Image = PostedTaxInvoice;
                    RunObject = Page "Posted Purchase Invoices";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("BET FN Posted Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Receipts';
                    Tooltip = 'Posted Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Purchase Receipts";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("BET FN Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    Tooltip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Purchase Credit Memos";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
                action("BET FN Posted Return Shipment")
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
            action("BET FN Purchase Order Archive")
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
            action("BET FN NewPurchaseInvoice_FN")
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
                    PurchaseHeader.Validate("Buy-from Vendor No.", Rec."No.");
                    PurchaseHeader.Modify(true);
                    Page.Run(Page::"Purchase Invoice", PurchaseHeader);
                end;
            }
        }

        addafter(NewPurchaseOrder)
        {
            action("BET FN NewPurchaseOrder_FN")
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
                    PurchaseHeader.Validate("Buy-from Vendor No.", Rec."No.");
                    PurchaseHeader.Modify(true);
                    Page.Run(Page::"Purchase Order", PurchaseHeader);
                end;
            }
        }

        addafter(Templates)
        {
            action("BET FN Colours")
            {
                ApplicationArea = All;
                Caption = 'Colours';
                Tooltip = 'Colours';
                Enabled = Rec."BET FN Use Vendor Colours";
                Image = Category;
                RunObject = Page "BET FN Vendor Colours";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Vendor Colour Code");
            }
            action("BET FN Supplier Condition")
            {
                ApplicationArea = All;
                Caption = 'Supplier Condition';
                Tooltip = 'Supplier Condition';
                Image = SetupPayment;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Supplier Conditions";
                RunPageLink = Type = CONST(Vendor),
                                  "Source No." = FIELD("No.");
                RunPageView = SORTING(Type, "Source No.", Code);
            }
            action("BET FN Oversizes")
            {
                ApplicationArea = All;
                Caption = 'Oversizes';
                Tooltip = 'Oversizes';
                Image = Segment;
                RunObject = Page "BET FN Vendor Oversizes";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Size Run", Size);
            }
            action("BET FN Brands")
            {
                ApplicationArea = All;
                Caption = 'Brands';
                Tooltip = 'Brands';
                Image = Relationship;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Brands Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Brand Code");
            }
            action("BET FN Vendors Item Categories")
            {
                ApplicationArea = All;
                Caption = 'Vendors Item Categories';
                Tooltip = 'Vendors Item Categories';
                Image = ItemGroup;
                RunObject = Page "BET FN Item Category Vendor";
                RunPageLink = "Vendor No." = FIELD("No.");
                RunPageView = SORTING("Vendor No.", "Sort Field");
            }
        }

        addafter("Purchase Journal")
        {
            action("BET FN Init OUT SLSRPT Entries")
            {
                ApplicationArea = All;
                Caption = 'Init OUT SLSRPT Entries';
                Tooltip = 'Init OUT SLSRPT Entries';
                Image = InsertBalanceAccount;

                trigger OnAction()
                var
                    OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
                begin
                    OUTSLSRPTMgt_LC.InitializeOutSlsrptEntry(Rec."No.");
                end;
            }
        }

        addafter("Vendor - Balance to Date")
        {
            action("BET FN Outstanding Orders")
            {
                ApplicationArea = All;
                Caption = 'Outstanding Orders';
                Tooltip = 'Outstanding Orders';
                Image = "Report";
                RunObject = Report "BET FN Outstanding Orders";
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
