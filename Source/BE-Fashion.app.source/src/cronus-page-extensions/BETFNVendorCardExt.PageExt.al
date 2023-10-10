/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079222 "BET FN Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addafter(Blocked)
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
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = 'Pending removal - replaced by field BET FN Deficiency Tmplt No';
                ObsoleteTag = '20.2';
            }
            field("BET FN Deficiency Tmplt No"; Rec."BET FN Deficiency Tmplt No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Deficiency Template No.';
            }
        }

        addafter("Address & Contact")
        {
            group("BET FN Fashion")
            {
                Caption = 'BE-terna Fashion';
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
                    Tooltip = 'Specifies the Retail Consignment Type.';
                }
                field("BET FN Retail Consgt Net Marg"; Rec."BET FN Retail Consgt Net Marg")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Retail Consignment Net Margin.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22038 Pending removal - field will be replaced with table "BET FN Vendor Consgt Condition"';
                    ObsoleteTag = '21.1';
                    Visible = false;
                }
                field("BET FN Procs POS Ret Sale Per"; Rec."BET FN Procs POS Ret Sale Per")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the processing type of returned sales at the POS.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22038 Pending removal - field will be replaced with table "BET FN Vendor Consgt Condition"';
                    ObsoleteTag = '21.1';
                    Visible = false;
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
                Caption = 'External Documents';
                ToolTip = 'External Documents';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action("BET FN Agencies")
            {
                ApplicationArea = All;
                Caption = 'Agencies';
                Tooltip = 'Agencies';
                Image = CalculateRemainingUsage;
                RunObject = Page "BET FN Agencies Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
            action("BET FN Factories")
            {
                ApplicationArea = All;
                Caption = 'Factories';
                Tooltip = 'Factories';
                Image = Production;
                RunObject = Page "BET FN Factories Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
        }


        addafter(Documents)
        {
            group("BET FN Information")
            {
                Caption = 'Information';
                action("BET FN Pu&rchase Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Statistic';
                    ToolTip = 'Purchase Order Statistic';
                    Ellipsis = true;
                    Image = Statistics;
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
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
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
                    Caption = 'Posted Invoices';
                    Tooltip = 'Posted Invoices';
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
                    Caption = 'Posted Return Shipments';
                    Tooltip = 'Posted Return Shipments';
                    Image = PostedReturnReceipt;
                    RunObject = Page "Posted Return Shipments";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                    RunPageView = SORTING("Buy-from Vendor No.");
                }
            }
            action("BET FN Purchase Order Archive")
            {
                ApplicationArea = All;
                Caption = 'Purchase Order Archives';
                Tooltip = 'Purchase Order Archives';
                Image = Archive;
                RunObject = Page "Purchase Order Archives";
                RunPageLink = "Buy-from Vendor No." = FIELD("No.");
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

        addafter("Item References")
        {
            action("BET FN Vendor Consignment Condition")
            {
                ApplicationArea = All;
                Caption = 'Consignment Condition';
                Tooltip = 'Consignment Condition';
                Image = VendorLedger;
                RunObject = Page "BET FN Vendor Consgt Condition";
                RunPageLink = "Vendor No." = FIELD("No.");
                Visible = ConsignmentVendor;
            }
        }

        addlast(Category_Process)
        {
            actionref("BET FN &External Documents_Promoted"; "BET FN &External Documents")
            {
            }
            actionref("BET FN Agencies_Promoted"; "BET FN Agencies")
            {
            }
            actionref("BET FN Factories_Promoted"; "BET FN Factories")
            {
            }
            actionref("BET FN Supplier Condition_Promoted"; "BET FN Supplier Condition")
            {
            }
            actionref("BET FN Brands_Promoted"; "BET FN Brands")
            {
            }
        }

        addlast(Category_Process)
        {
            actionref("BET FN Items_Promoted"; Items)
            {
            }
        }

        addlast(Category_Category9)
        {
            actionref("BET FN Vendor Consignment Condition_Promoted"; "BET FN Vendor Consignment Condition")
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        IsOfficeAddin_G := OfficeMgt_GC.IsAvailable();
    end;

    trigger OnAfterGetCurrRecord()
    var
        Vendor: Record Vendor;
    begin
        Vendor.Get(Rec."No.");
        if (Vendor."BET FN Retail Consignment Type" = Vendor."BET FN Retail Consignment Type"::" ") then
            ConsignmentVendor := false
        else
            ConsignmentVendor := true;
    end;

    var
        OfficeMgt_GC: Codeunit "Office Management";
        IsOfficeAddin_G: Boolean;
        ConsignmentVendor: Boolean;
}
