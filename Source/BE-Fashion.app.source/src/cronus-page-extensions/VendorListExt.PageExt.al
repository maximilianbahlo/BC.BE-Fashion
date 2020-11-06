/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079223 "Vendor List Ext" extends "Vendor List"
{
    layout
    {
        modify(Control1)
        {
            FreezeColumn = Name;
        }

        addafter(Name)
        {
            field("Vendor Type"; "Vendor Type")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Type.';
            }
        }

        addafter("Post Code")
        {
            field(City; City)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the City.';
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

        addafter("Fin. Charge Terms Code")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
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

        addafter("Base Calendar Code")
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
        addafter(ApprovalEntries)
        {
            action(Agencies)
            {
                ApplicationArea = All;
                Caption = 'Agencies';
                Tooltip = 'Agencies';
                Image = CalculateRemainingUsage;
                RunObject = Page "Agencies Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
            }
            action(Factories)
            {
                ApplicationArea = All;
                Caption = 'Factories';
                Tooltip = 'Factories';
                Image = Production;
                RunObject = Page "Factories Assigned";
                RunPageLink = "Vendor No." = FIELD("No.");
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
                    PurchaseHeader.Validate("Buy-from Vendor No.", "No.");
                    PurchaseHeader.Modify(true);
                    Page.Run(Page::"Purchase Order", PurchaseHeader);
                end;
            }
        }

        addfirst(processing)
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
                    Promoted = true;
                    PromotedCategory = Category4;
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
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Purchase Lines Selection";
                    RunPageLink = "Buy-from Vendor No." = FIELD("No.");
                }
                action("<Action1117300022>")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Inventory Matrix";
                    RunPageLink = "Vendor Filter" = FIELD("No.");
                }
            }
        }

        addafter("Vendor - Detail Trial Balance")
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
        }
    }
}
