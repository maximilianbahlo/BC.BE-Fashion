pageextension 5407697 "Customer List Ext" extends "Customer List"
{
    layout
    {
        addafter(Name)
        {
            field("Name 2"; "Name 2")
            {
            }
            field(Address; Address)
            {
            }
            field("Address 2"; "Address 2")
            {
            }
        }
        addafter("Post Code")
        {
            field(City; City)
            {
            }
        }
        addafter("Phone No.")
        {
            field("Fax No."; "Fax No.")
            {
                Visible = false;
            }
        }
        addafter(Contact)
        {
            field("Is Head Establishment"; "Is Head Establishment")
            {
            }
            field("Is Organization Unit"; "Is Organization Unit")
            {
            }
            field("Is Customer"; "Is Customer")
            {
            }
            field("Head Establishment"; "Head Establishment")
            {
            }
            field("Organization Unit No."; "Organization Unit No.")
            {
            }
            field("Branch No."; "Branch No.")
            {
            }
            field("Division No."; "Division No.")
            {
            }
            field("Customer Group"; "Customer Group")
            {
            }
            field("Customer Group Description"; "Customer Group Description")
            {
            }
            field("VAT Registration No."; "VAT Registration No.")
            {
            }
        }
        addafter("Salesperson Code")
        {
            field("Sales Person Name"; "Sales Person Name")
            {
            }
        }
        addafter("Customer Price Group")
        {
            field("Global Dimension 1 Code"; "Global Dimension 1 Code")
            {
            }
            field("Prices Including VAT"; "Prices Including VAT")
            {
            }
            field("Bill-to Customer No."; "Bill-to Customer No.")
            {
            }
            field("Def. Condition"; "Def. Condition")
            {
            }
            field("Def. Ship-To-Address"; "Def. Ship-To-Address")
            {
            }
        }
        addafter("Payment Terms Code")
        {
            field("Payment Method Code"; "Payment Method Code")
            {
            }
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }
        addafter("Combine Shipments")
        {
            field("Transfer Cust. Location Code"; "Transfer Cust. Location Code")
            {
                Importance = Promoted;
            }
            field("Transfer Cust. Location Descr."; "Transfer Cust. Location Descr.")
            {
            }
            field("Collective Delivery"; "Collective Delivery")
            {
            }
            field("Type of Send Invoice"; "Type of Send Invoice")
            {
            }
            field("Type of Send Cr.Memo"; "Type of Send Cr.Memo")
            {
            }
        }
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
            }
            field("Shipment Method Code"; "Shipment Method Code")
            {
            }
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }
    }

    actions
    {
        addlast("&Customer")
        {
            action("Customer Structure List")
            {
                Caption = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "Customer Structure List";
            }
            action("&External Procedures")
            {
                Caption = '&External Procedures';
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
        addafter(Service)
        {
            group(Information)
            {
                Caption = 'Information';
                action("Order Statistic")
                {
                    Caption = 'Order Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "Sales Order Statistic Filter";
                    RunPageLink = "Sell-to Customer No. Filter" = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.");
                }
                action("Sales Orders To Ship Statistic")
                {
                    Caption = 'Sales Orders To Ship Statistic';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "Sales Orders To Ship Statistic";
                    RunPageLink = "Sell-to Customer No. Filter" = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.");
                }
                action("Inventory Information Matrix")
                {
                    Caption = 'Inventory Information Matrix';
                    Image = ItemTrackingLines;
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "Inventory Matrix";
                }
                action("Item Availability Matrix")
                {
                    Caption = 'Item Availability Matrix';
                    Image = CalculateLines;
                    Promoted = true;
                    PromotedCategory = Category8;
                    RunObject = Page "Item Availability Matrix";
                }
            }
        }
    }
}
