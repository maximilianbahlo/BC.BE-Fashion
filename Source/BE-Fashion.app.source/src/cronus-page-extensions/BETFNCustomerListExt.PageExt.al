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
                Tooltip = 'Specifies the Address.';
            }
            field("BET FN Address 2"; Rec."Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address 2.';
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
        addafter("Phone No.")
        {
            field("BET FN Fax No."; Rec."Fax No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Fax No.';
                Visible = false;
            }
        }
        addafter(Contact)
        {
            field("BET FN Is Head Establishment"; Rec."BET FN Is Head Establishment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Customer is a Head Establishment.';
            }
            field("BET FN Is Organization Unit"; Rec."BET FN Is Organization Unit")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer is a Organization Unit.';
            }
            field("BET FN Is Customer"; Rec."BET FN Is Customer")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the record is a Customer.';
            }
            field("BET FN Head Establishment No"; Rec."BET FN Head Establishment No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Head Establishment.';
            }
            field("BET FN Organization Unit No"; Rec."BET FN Organization Unit No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Organization Unit No.';
            }
            field("BET FN Branch No"; Rec."BET FN Branch No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Branch No.';
            }
            field("BET FN Division No"; Rec."BET FN Division No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division No.';
            }
            field("BET FN Customer Group"; Rec."BET FN Customer Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Group.';
            }
            field("BET FN Customer Group Desc"; Rec."BET FN Customer Group Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Group Description.';
            }
            field("BET FN VAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT Registration No.';
            }
        }
        addafter("Salesperson Code")
        {
            field("BET FN Sales Person Name"; Rec."BET FN Sales Person Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sales Person Name.';
            }
        }
        addafter("Customer Price Group")
        {
            field("BET FN Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Global Dimension 1 Code.';
            }
            field("BET FN Prices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Prices include VAT.';
            }
            field("BET FN Bill-to Customer No."; Rec."Bill-to Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill-to Customer No.';
            }
            field("BET FN Def Condition"; Rec."BET FN Def Condition")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Condition.';
            }
            field("BET FN Def Ship To Address"; Rec."BET FN Def Ship To Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Ship-To-Address.';
            }
        }
        addafter("Payment Terms Code")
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
        addafter("Combine Shipments")
        {
            field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code of the Transfer Customer.';
                Importance = Promoted;
            }
            field("BET FN Transfer Cust Loc Desc"; Rec."BET FN Transfer Cust Loc Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Description of the Transfer Customer.';
            }
            field("BET FN Type Of Send Invoice"; Rec."BET FN Type Of Send Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the invoice is issued.';
            }
            field("BET FN Type Of Send Cr Memo"; Rec."BET FN Type Of Send Cr Memo")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the Cr. Memo is issued.';
            }
        }
        addafter("Shipping Agent Code")
        {
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
            field("BET FN Shipment Method Code"; Rec."Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
            }
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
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
                Tooltip = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "BET FN Customer Structure List";
            }
            action("BET FN &External Procedures")
            {
                ApplicationArea = All;
                Caption = '&External Procedures';
                Tooltip = '&External Procedures';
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
                RunObject = Page "BET FN Combine Doc. Plan. List";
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
                    Tooltip = 'Order Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Order Stats Fltr";
                    RunPageLink = "Sell-to Customer No. Filter" = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.");
                }
                action("BET FN Sales Orders To Ship Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Orders To Ship Statistic';
                    Tooltip = 'Sales Orders To Ship Statistic';
                    Image = Statistics;
                    RunObject = Page "BET FN Sales Ords Shp Stats";
                    RunPageLink = "Sell-to Customer No. Filter" = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.");
                }
                action("BET FN Inventory Information Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Information Matrix';
                    Tooltip = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Inventory Matrix";
                }
                action("BET FN Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Tooltip = 'Item Availability Matrix';
                    Image = CalculateLines;
                    RunObject = Page "BET FN Item Availability Mtx";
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
            actionref("BET FN Order Statistic_Promoted"; "BET FN Order Statistic")
            {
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
