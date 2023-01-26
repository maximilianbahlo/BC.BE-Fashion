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

        addafter("Vendor - Detail Trial Balance")
        {
            action("BET FN &External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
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
                Tooltip = 'Consignment Condition';
                Image = VendorLedger;
                RunObject = Page "BET FN Vendor Consgt Condition";
                RunPageLink = "Vendor No." = FIELD("No.");
                Visible = ConsignmentVendor;
            }
        }

        addlast(Category_New)
        {
            actionref("BET FN Pu&rchase Order Statistic_Promoted"; "BET FN Pu&rchase Order Statistic")
            {
            }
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
        ConsignmentVendor: Boolean;
}
