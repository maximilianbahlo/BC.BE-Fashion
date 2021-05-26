/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079223 "BET FN Vendor List Ext" extends "Vendor List"
{
    layout
    {
        modify(Control1)
        {
            FreezeColumn = Name;
        }

        addafter(Name)
        {
            field("BET FN Vendor Type"; Rec."BET FN Vendor Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Type.';
            }
        }

        addafter("Post Code")
        {
            field("BET FN City"; Rec.City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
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

        addafter("Fin. Charge Terms Code")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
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

        addafter("Base Calendar Code")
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
        addafter(ApprovalEntries)
        {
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

        addafter(NewPurchaseInvoice)
        {
            action("BET FN NewPurchaseInvoice_FN")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoice';
                Image = NewPurchaseInvoice;
                Promoted = true;
                PromotedCategory = Category4;
                RunPageMode = Create;
                ToolTip = 'Create a new purchase invoice for items or services.';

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
                PromotedCategory = Category4;
                RunPageMode = Create;
                ToolTip = 'Create a new purchase order.';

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

        addfirst(processing)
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
                    Promoted = true;
                    PromotedCategory = Category4;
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
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Purchase Lines Selctn";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "BET FN Inventory Matrix";
                    RunPageLink = "Vendor Filter" = FIELD("No.");
                }
            }
        }

        addafter("Vendor - Detail Trial Balance")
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
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }
    }
}
