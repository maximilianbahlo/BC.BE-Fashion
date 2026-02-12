/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407697 "BET FN Customer List Ext" extends "Customer List"
{
    layout
    {
        addafter(Name)
        {
            field("BET FN Address"; Rec.Address)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Address.';
            }
            field("BET FN Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Address 2.';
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
        addafter("Phone No.")
        {
            field("BET FN Fax No."; Rec."Fax No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Fax No.';
                Visible = false;
            }
        }
        addafter(Contact)
        {
            field("BET FN Is Head Establishment"; Rec."BET FN Is Head Establishment")
            {
                ApplicationArea = All;
            }
            field("BET FN Is Organization Unit"; Rec."BET FN Is Organization Unit")
            {
                ApplicationArea = All;
            }
            field("BET FN Is Customer"; Rec."BET FN Is Customer")
            {
                ApplicationArea = All;
            }
            field("BET FN Head Establishment No"; Rec."BET FN Head Establishment No")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Head Establishment.';
            }
            field("BET FN Organization Unit No"; Rec."BET FN Organization Unit No")
            {
                ApplicationArea = All;
            }
            field("BET FN Branch No"; Rec."BET FN Branch No")
            {
                ApplicationArea = All;
            }
            field("BET FN Division No"; Rec."BET FN Division No")
            {
                ApplicationArea = All;
            }
            field("BET FN Customer Group"; Rec."BET FN Customer Group")
            {
                ApplicationArea = All;
            }
            field("BET FN Customer Group Desc"; Rec."BET FN Customer Group Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN VAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the VAT Registration No.';
            }
        }
        addafter("Salesperson Code")
        {
            field("BET FN Sales Person Name"; Rec."BET FN Sales Person Name")
            {
                ApplicationArea = All;
            }
        }
        addafter("Customer Price Group")
        {
            field("BET FN Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Global Dimension 1 Code.';
            }
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the Prices include VAT.';
            }
            field("BET FN Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Bill-to Customer No.';
            }
            field("BET FN Def Condition"; Rec."BET FN Def Condition")
            {
                ApplicationArea = All;
            }
            field("BET FN Def Ship To Address"; Rec."BET FN Def Ship To Address")
            {
                Visible = false;
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#47584: Obsolete field, replaced by MS Base App Field "Ship-to Code". Use that field instead.';
                ObsoleteTag = '27.2';
            }
        }
        addafter("Payment Terms Code")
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
        addafter("Combine Shipments")
        {
            field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
            {
                ApplicationArea = All;
                Importance = Promoted;
            }
            field("BET FN Transfer Cust Loc Desc"; Rec."BET FN Transfer Cust Loc Desc")
            {
                ApplicationArea = All;
            }
            field("BET FN Type Of Send Invoice"; Rec."BET FN Type Of Send Invoice")
            {
                ApplicationArea = All;
            }
            field("BET FN Type Of Send Cr Memo"; Rec."BET FN Type Of Send Cr Memo")
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipping Agent Code")
        {
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast("&Customer")
        {
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                ToolTip = 'Customer Structure List';
                Image = Hierarchy;

                trigger OnAction()
                var
                    BETFNCustomerStructList: Page "BET FN Customer Struct List";
                begin
                    BETFNCustomerStructList.SetCustomerNoFilter(Rec."No.");
                    BETFNCustomerStructList.Run();
                end;
            }
            action("BET FN &External Procedures")
            {
                ApplicationArea = All;
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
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
            action("BET FN Combine Documents Planning")
            {
                ApplicationArea = All;
                Caption = 'Combine Documents Planning';
                ToolTip = 'View or set up Combine Documents intervals for the Customer.';
                Image = BlanketOrder;
                RunObject = page "BET FN Combine Doc. Plan. List";
                RunPageLink = "Customer No." = field("No.");
                RunPageMode = View;
            }
        }
        addafter(Service)
        {
            group("BET FN Information")
            {
                Caption = 'Information';
                action("BET FN Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Order Statistic';
                    ToolTip = 'Order Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Sales Order Stats Fltr";
                    RunPageLink = "Sell-to Customer No. Filter" = field("No.");
                    RunPageView = sorting("Sell-to Customer No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = '#39647 Pending removal - whole functionality obsolete(will be removed in Version 29)';
                    ObsoleteTag = '26.5';
                }
                action("BET FN Sales Orders To Ship Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders To Ship Statistic';
                    ToolTip = 'Sales Orders To Ship Statistic';
                    Image = Statistics;
                    RunObject = page "BET FN Sales Ords Shp Stats";
                    RunPageLink = "Sell-to Customer No. Filter" = field("No.");
                    RunPageView = sorting("Sell-to Customer No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matrix';
                    ToolTip = 'Inventory Matrix';
                    Image = ItemTrackingLines;
                    trigger OnAction()
                    var
                        BETFNInventoryMatrix: Page "BET FN Inventory Matrix";
                        LocationFilter: Code[250];
                    begin
                        if (Rec."BET FN Transfer Cust Loc Code" <> '') or (Rec."BET FN Transfer Cust Loc Code" <> '') then begin
                            if (Rec."BET FN Transfer Cust Loc Code" <> '') then
                                LocationFilter := Rec."BET FN Transfer Cust Loc Code";
                            if (Rec."BET FN Shadow Location Code" <> '') then
                                LocationFilter := Rec."BET FN Shadow Location Code";
                            BETFNInventoryMatrix.SetLocationFilter(LocationFilter);
                            BETFNInventoryMatrix.SetOnlyItemWithInv(true);
                        end;
                        BETFNInventoryMatrix.Run();
                    end;
                }
                action("BET FN Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    ToolTip = 'Item Availability Matrix';
                    Image = CalculateLines;
                    RunObject = page "BET FN Item Availability Mtx";
                }
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN &External Procedures_Promoted"; "BET FN &External Procedures")
            {
            }
        }
        addlast(Category_Category8)
        {
#pragma warning disable AL0432
            actionref("BET FN Order Statistic_Promoted"; "BET FN Order Statistic")
#pragma warning restore AL0432
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#39647 Pending removal - whole functionality obsolete(will be removed in Version 29)';
                ObsoleteTag = '26.5';
            }
            actionref("BET FN Sales Orders To Ship Statistic_Promoted"; "BET FN Sales Orders To Ship Statistic")
            {
            }
            actionref("BET FN Inventory Information Matrix_Promoted"; "BET FN Inventory Information Matrix")
            {
            }
            actionref("BET FN Item Availability Matrix_Promoted"; "BET FN Item Availability Matrix")
            {
            }
        }
    }

}