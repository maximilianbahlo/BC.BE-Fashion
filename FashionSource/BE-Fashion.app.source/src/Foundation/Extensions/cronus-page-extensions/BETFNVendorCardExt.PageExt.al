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
                AccessByPermission = tabledata "BET FN Supplier Condition" = r;
                ApplicationArea = All;
            }
            field("BET FN Deficiency Tmplt No"; Rec."BET FN Deficiency Tmplt No")
            {
                AccessByPermission = tabledata "BET FN Deficiency Header" = r;
                ApplicationArea = All;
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
                    Importance = Promoted;
                }
                field("BET FN No Of Agencies Assigned"; Rec."BET FN No Of Agencies Assigned")
                {
                    AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                    ApplicationArea = All;
                }
                field("BET FN No Of Factories Assgd"; Rec."BET FN No Of Factories Assgd")
                {
                    AccessByPermission = tabledata "BET FN Factories Assigned" = r;
                    ApplicationArea = All;
                }
                field("BET FN No. of Vendors"; BETFNNoOfVendorsForAgencyOrFactory)
                {
                    Caption = 'No. of Vendors';
                    ApplicationArea = All;
                    ToolTip = 'No. of Vendors for Agency or Factory is assigned.';
                    Editable = false;
                    BlankZero = true;
                    trigger OnDrillDown()
                    var
                        FashionPurchaseMgt: Codeunit "BET FN Fashion Purchase Mgt";
                    begin
                        FashionPurchaseMgt.ShowOrCountVendorForAgencyOrFactory(0, Rec);
                    end;

                }
                field("BET FN Supplier Of Goods"; Rec."BET FN Supplier Of Goods")
                {
                    ApplicationArea = All;
                }
                field("BET FN Factory Certified"; Rec."BET FN Factory Certified")
                {
                    ApplicationArea = All;
                }
                field("BET FN Certification No"; Rec."BET FN Certification No")
                {
                    ApplicationArea = All;
                }
                field("BET FN Use Vendor Colours"; Rec."BET FN Use Vendor Colours")
                {
                    ApplicationArea = All;
                }
                field("BET FN Unified Vend Colour Lt"; Rec."BET FN Unified Vend Colour Lt")
                {
                    ApplicationArea = All;
                }
                field("BET FN Purch Only Allowd Vrnts"; Rec."BET FN Purch Only Allowd Vrnts")
                {
                    ApplicationArea = All;
                }
                field("BET FN Prodctn Comp Loc Code"; Rec."BET FN Prodctn Comp Loc Code")
                {
                    AccessByPermission = tabledata Location = r;
                    ApplicationArea = All;
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN Retail Consignment Type"; Rec."BET FN Retail Consignment Type")
                {
                    ApplicationArea = All;
                }
                field("BET FN EDI Partner Code"; Rec."BET FN EDI Partner Code")
                {
                    AccessByPermission = tabledata "BET FN EDI Partner" = r;
                    ApplicationArea = All;
                }
                field("BET FN No Of Vendor GLN"; Rec."BET FN No Of Vendor GLN")
                {
                    AccessByPermission = tabledata "BET FN GLN Participants" = r;
                    ApplicationArea = All;
                }
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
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

        addafter("Delivery Reminder Terms")
        {
            field("BET FN Shipping Agent Code"; Rec."Shipping Agent Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Agent Code.';
            }
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(VendorReportSelections)
        {
            action("BET FN &External Documents")
            {
                AccessByPermission = tabledata "BET FN Fashion Document" = r;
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

            action("BET FN Vendors")
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                ToolTip = 'Vendors Agency or Factory is assigned to';
                Image = Vendor;
                Visible = BETFNAgencyOrFactoryVendor;
                trigger OnAction()
                var
                    FashionPurchaseMgt: Codeunit "BET FN Fashion Purchase Mgt";

                begin
                    Clear(FashionPurchaseMgt);
                    FashionPurchaseMgt.ShowOrCountVendorForAgencyOrFactory(0, Rec);

                end;
            }
            action("BET FN Agencies")
            {
                AccessByPermission = tabledata "BET FN Agencies Assigned" = r;
                ApplicationArea = All;
                Caption = 'Agencies';
                ToolTip = 'Agencies';
                Image = CalculateRemainingUsage;
                Visible = BETFNNonAgencyOrFactoryVendor;
                RunObject = page "BET FN Agencies Assigned";
                RunPageLink = "Vendor No." = field("No.");
            }
            action("BET FN Factories")
            {
                AccessByPermission = tabledata "BET FN Factories Assigned" = r;
                ApplicationArea = All;
                Caption = 'Factories';
                ToolTip = 'Factories';
                Image = Production;
                Visible = BETFNNonAgencyOrFactoryVendor;
                RunObject = page "BET FN Factories Assigned";
                RunPageLink = "Vendor No." = field("No.");
            }
        }


        addafter(Documents)
        {
            group("BET FN Information")
            {
                Caption = 'Information';
                action("BET FN Purchase Lines Selection")
                {
                    AccessByPermission = tabledata "Purchase Line" = r;
                    ApplicationArea = All;
                    Caption = 'Purchase Lines Selection';
                    ToolTip = 'Purchase Lines Selection';
                    Ellipsis = true;
                    Image = GetLines;
                    RunObject = page "BET FN Purchase Lines Selctn";
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    ToolTip = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Inventory Matrix";
                    RunPageLink = "Vendor Filter" = field("No.");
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
                    ToolTip = 'Posted Invoices';
                    Image = PostedTaxInvoice;
                    RunObject = page "Posted Purchase Invoices";
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    RunPageView = sorting("Buy-from Vendor No.");
                }
                action("BET FN Posted Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Receipts';
                    ToolTip = 'Posted Receipts';
                    Image = PostedReceipts;
                    RunObject = page "Posted Purchase Receipts";
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    RunPageView = sorting("Buy-from Vendor No.");
                }
                action("BET FN Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    ToolTip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = page "Posted Purchase Credit Memos";
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    RunPageView = sorting("Buy-from Vendor No.");
                }
                action("BET FN Posted Return Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Shipments';
                    ToolTip = 'Posted Return Shipments';
                    Image = PostedReturnReceipt;
                    RunObject = page "Posted Return Shipments";
                    RunPageLink = "Buy-from Vendor No." = field("No.");
                    RunPageView = sorting("Buy-from Vendor No.");
                }
            }
            action("BET FN Purchase Order Archive")
            {
                ApplicationArea = All;
                Caption = 'Purchase Order Archives';
                ToolTip = 'Purchase Order Archives';
                Image = Archive;
                RunObject = page "Purchase Order Archives";
                RunPageLink = "Buy-from Vendor No." = field("No.");
            }
        }

        addafter(Templates)
        {
            action("BET FN Colours")
            {
                AccessByPermission = tabledata "BET FN Vendor Colour" = r;
                ApplicationArea = All;
                Caption = 'Colours';
                ToolTip = 'Colours';
                Enabled = Rec."BET FN Use Vendor Colours";
                Image = Category;
                RunObject = page "BET FN Vendor Colours";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.", "Vendor Colour Code");
            }
            action("BET FN Supplier Condition")
            {
                AccessByPermission = tabledata "BET FN Supplier Condition" = r;
                ApplicationArea = All;
                Caption = 'Supplier Condition';
                ToolTip = 'Supplier Condition';
                Image = SetupPayment;
                RunObject = page "BET FN Supplier Conditions";
                RunPageLink = Type = const(Vendor),
                                  "Source No." = field("No.");
                RunPageView = sorting(Type, "Source No.", Code);
            }
            action("BET FN Oversizes")
            {
                AccessByPermission = tabledata "BET FN Vendor Oversizes" = r;
                ApplicationArea = All;
                Caption = 'Oversizes';
                ToolTip = 'Oversizes';
                Image = Segment;
                RunObject = page "BET FN Vendor Oversizes";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.", "Size Run", Size);
            }
            action("BET FN Brands")
            {
                AccessByPermission = tabledata "BET FN Brands Assigned" = r;
                ApplicationArea = All;
                Caption = 'Brands';
                ToolTip = 'Brands';
                Image = Relationship;
                RunObject = page "BET FN Brands Assigned";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.", "Brand Code");
            }
            action("BET FN Vendors Item Categories")
            {
                AccessByPermission = tabledata "BET FN Item Category Vendor" = r;
                ApplicationArea = All;
                Caption = 'Vendors Item Categories';
                ToolTip = 'Vendors Item Categories';
                Image = ItemGroup;
                RunObject = page "BET FN Item Category Vendor";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.", "Sort Field");
            }
        }

        addafter("Vendor - Balance to Date")
        {
            action("BET FN Outstanding Orders")
            {
                ApplicationArea = All;
                Caption = 'Outstanding Orders';
                ToolTip = 'Outstanding Orders';
                Image = "Report";
                RunObject = report "BET FN Outstanding Orders";
            }
        }

        addafter("Item References")
        {
            action("BET FN Vendor Consignment Condition")
            {
                AccessByPermission = tabledata "BET FN Vendor Consgt Condition" = r;
                ApplicationArea = All;
                Caption = 'Consignment Condition';
                ToolTip = 'Consignment Condition';
                Image = VendorLedger;
                RunObject = page "BET FN Vendor Consgt Condition";
                RunPageLink = "Vendor No." = field("No.");
                Visible = BETFNConsignmentVendor;
            }
        }

        addlast(processing)
        {
            action("BET FN Vendor Consignment Cleanup")
            {
                ApplicationArea = All;
                Caption = 'Consignment Cleanup';
                Image = "Report";
                ToolTip = 'Start the consignment cleanup process.';

                trigger OnAction()
                var
                    BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
                begin
                    Rec.TestField("No.");

                    BETFNConsCleanupMgt.StartConsignmentCleanupFromVendor(Rec."No.", true);
                end;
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
            actionref("BET FN Vendor Consignment Cleanup_Promoted"; "BET FN Vendor Consignment Cleanup")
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

    trigger OnAfterGetCurrRecord()
    var
        BETFNFashionPurchaseMgt: Codeunit "BET FN Fashion Purchase Mgt";
    begin
        BETFNConsignmentVendor := Rec."BET FN Retail Consignment Type" <> Rec."BET FN Retail Consignment Type"::" ";
        BETFNAgencyOrFactoryVendor := Rec."BET FN Vendor Type" in [Rec."BET FN Vendor Type"::Agency, Rec."BET FN Vendor Type"::Factory];
        BETFNNonAgencyOrFactoryVendor := Rec."BET FN Vendor Type" in [Rec."BET FN Vendor Type"::Vendor];
        BETFNNoOfVendorsForAgencyOrFactory := BETFNFashionPurchaseMgt.ShowOrCountVendorForAgencyOrFactory(1, Rec);
    end;

    protected var
        BETFNConsignmentVendor: Boolean;
        BETFNAgencyOrFactoryVendor: Boolean;
        BETFNNonAgencyOrFactoryVendor: Boolean;
        BETFNNoOfVendorsForAgencyOrFactory: Integer;
}
