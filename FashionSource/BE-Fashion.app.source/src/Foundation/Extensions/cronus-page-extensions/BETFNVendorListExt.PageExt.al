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
            }
        }

        addafter("Post Code")
        {
            field("BET FN City"; Rec.City)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the City.';
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Fin. Charge Terms Code")
        {
            field("BET FN Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Code.';
            }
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

        addafter("Base Calendar Code")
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
        addafter(ApprovalEntries)
        {

            action("BET FN Vendors")
            {
                ApplicationArea = All;
                Caption = 'Vendors';
                ToolTip = 'Vendors Agency or Factory is assigned to';
                Image = Vendor;
                Visible = BETFNAgencyOrFactoryVendor;
                trigger OnAction()
                var
                    BETFNFashionPurchaseMgt: Codeunit "BET FN Fashion Purchase Mgt";

                begin
                    Clear(BETFNFashionPurchaseMgt);
                    BETFNFashionPurchaseMgt.ShowOrCountVendorForAgencyOrFactory(0, Rec);

                end;
            }
            action("BET FN Agencies")
            {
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
                ApplicationArea = All;
                Caption = 'Factories';
                ToolTip = 'Factories';
                Image = Production;
                Visible = BETFNNonAgencyOrFactoryVendor;
                RunObject = page "BET FN Factories Assigned";
                RunPageLink = "Vendor No." = field("No.");
            }
        }

        addfirst(processing)
        {
            group("BET FN Information")
            {
                Caption = 'Information';
                action("BET FN Purchase Lines Selection")
                {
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

        addafter("Vendor - Detail Trial Balance")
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
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }

        addafter("Item Refe&rences")
        {
            action("BET FN Vendor Consignment Condition")
            {
                ApplicationArea = All;
                Caption = 'Consignment Condition';
                ToolTip = 'Consignment Condition';
                Image = VendorLedger;
                RunObject = page "BET FN Vendor Consgt Condition";
                RunPageLink = "Vendor No." = field("No.");
                Visible = BETFNConsignmentVendor;
            }
        }

        addlast(Category_New)
        {
            actionref("BET FN Purchase Lines Selection_Promoted"; "BET FN Purchase Lines Selection")
            {
            }
            actionref("BET FN Inventory Information Matrix_Promoted"; "BET FN Inventory Information Matrix")
            {
            }
        }

        addlast(Category_Process)
        {
            actionref("BET FN &External Documents_Promoted"; "BET FN &External Documents")
            {
            }
        }

        addlast(Category_Category5)
        {
            actionref("BET FN Vendor Consignment Condition_Promoted"; "BET FN Vendor Consignment Condition")
            {
            }
        }
    }

    trigger OnAfterGetCurrRecord()

    begin
        BETFNConsignmentVendor := Rec."BET FN Retail Consignment Type" <> Rec."BET FN Retail Consignment Type"::" ";
        BETFNAgencyOrFactoryVendor := Rec."BET FN Vendor Type" in [Rec."BET FN Vendor Type"::Agency, Rec."BET FN Vendor Type"::Factory];
        BETFNNonAgencyOrFactoryVendor := Rec."BET FN Vendor Type" in [Rec."BET FN Vendor Type"::Vendor];

    end;

    protected var
        BETFNConsignmentVendor: Boolean;
        BETFNAgencyOrFactoryVendor: Boolean;
        BETFNNonAgencyOrFactoryVendor: Boolean;
}
