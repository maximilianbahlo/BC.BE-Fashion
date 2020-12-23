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
            field(Address; Address)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address.';
            }
            field("Address 2"; "Address 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Address 2.';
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
        addafter("Phone No.")
        {
            field("Fax No."; "Fax No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Fax No.';
                Visible = false;
            }
        }
        addafter(Contact)
        {
            field("Is Head Establishment"; "BET FN Is Head Establishment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Customer is a Head Establishment.';
            }
            field("Is Organization Unit"; "BET FN Is Organization Unit")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer is a Organization Unit.';
            }
            field("Is Customer"; "BET FN Is Customer")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the record is a Customer.';
            }
            field("Head Establishment"; "BET FN Head Establishment No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Head Establishment.';
            }
            field("Organization Unit No."; "BET FN Organization Unit No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Organization Unit No.';
            }
            field("Branch No."; "BET FN Branch No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Branch No.';
            }
            field("Division No."; "BET FN Division No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Division No.';
            }
            field("Customer Group"; "BET FN Customer Group")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Group.';
            }
            field("Customer Group Description"; "BET FN Customer Group Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Customer Group Description.';
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the VAT Registration No.';
            }
        }
        addafter("Salesperson Code")
        {
            field("Sales Person Name"; "BET FN Sales Person Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Sales Person Name.';
            }
        }
        addafter("Customer Price Group")
        {
            field("Global Dimension 1 Code"; "Global Dimension 1 Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Global Dimension 1 Code.';
            }
            field("Prices Including VAT"; "Prices Including VAT")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the Prices include VAT.';
            }
            field("Bill-to Customer No."; "Bill-to Customer No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Bill-to Customer No.';
            }
            field("Def. Condition"; "BET FN Def Condition")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Condition.';
            }
            field("Def. Ship-To-Address"; "BET FN Def Ship To Address")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the default Ship-To-Address.';
            }
        }
        addafter("Payment Terms Code")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Code.';
            }
            field("Payment Method Description"; "BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
        addafter("Combine Shipments")
        {
            field("Transfer Cust. Location Code"; "BET FN Transfer Cust Loc Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Code of the Transfer Customer.';
                Importance = Promoted;
            }
            field("Transfer Cust. Location Descr."; "BET FN Transfer Cust Loc Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Location Description of the Transfer Customer.';
            }
            field("Collective Delivery"; "BET FN Collective Delivery")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if Collective Delivery is used.';
            }
            field("Type of Send Invoice"; "BET FN Type Of Send Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the invoice is issued.';
            }
            field("Type of Send Cr.Memo"; "BET FN Type Of Send Cr Memo")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the Cr. Memo is issued.';
            }
        }
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
            field("Shipment Method Code"; "Shipment Method Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Code.';
            }
            field("Shipment Method Description"; "BET FN Shipment Method Desc")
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
        addafter(Service)
        {
            group(Information)
            {
                Caption = 'Information';
                action("BET FN Order Statistic")
                {
                    ApplicationArea = All;
                    Caption = 'Order Statistic';
                    Tooltip = 'Order Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Category8;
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
                    Promoted = true;
                    PromotedCategory = Category8;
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
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "BET FN Inventory Matrix";
                }
                action("BET FN Item Availability Matrix")
                {
                    ApplicationArea = All;
                    Caption = 'Item Availability Matrix';
                    Tooltip = 'Item Availability Matrix';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "BET FN Item Availability Mtx";
                }
            }
        }
    }
}
