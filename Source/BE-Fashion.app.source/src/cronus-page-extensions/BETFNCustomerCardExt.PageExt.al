/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407696 "BET FN Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("Customer Block Reason Code"; "BET FN Customer Block Rsn Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies a code, that indicates if a customer is blocked for specific processes.';
            }
            field("Customer Block Reason Descript"; "BET FN Customer Block Rsn Desc")
            {
                ApplicationArea = All;
                Importance = Additional;
                ToolTip = 'Specifies the description for the selected block reason code.';
            }
        }
        addlast(General)
        {
            group(Structure)
            {
                Caption = 'Structure';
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
                    Tooltip = 'Specifies the Head Establishment No.';
                    Importance = Promoted;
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
                    Importance = Promoted;
                }
                field("Division No."; "BET FN Division No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division No.';
                }
            }
        }
        addlast(Invoicing)
        {
            field("Agent No."; "BET FN Agent No")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Agent No.';
            }
        }
        addfirst(Payments)
        {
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
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }
        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }
        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
        }
        addlast(Shipping)
        {
            field("Package List"; "BET FN Package List")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Package List.';
            }
        }
        addafter(Statistics)
        {
            group(BeFashion)
            {
                Caption = 'BE-Fashion';
                field("Agent No.2"; "BET FN Agent No")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No. 2.';
                }
                field("Customer Type"; "BET FN Customer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Type.';
                }
                field("Business Type"; "BET FN Business Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Business Type.';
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
                field("Get Invoice from"; "BET FN Get Invoice From")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of customers where this customer is defined as Bill-to Customer.';
                }
                field("No. of Ship-To-Addresses"; "BET FN No Of Ship To Addresses")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of of Ship-To-Addresses.';
                }
                field("Def. Ship-To-Address"; "BET FN Def Ship To Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Ship-To-Address.';
                }
                field("Def. Condition"; "BET FN Def Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Condition.';
                }
                field("Block Order"; "BET FN Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Orders are blocked.';
                }
                field("No. of  Branches"; "BET FN No Of Branches")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Branches.';
                }
                field(Ring; "BET FN Ring")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ring.';
                }
                field("Collective Delivery"; "BET FN Collective Delivery")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Collective Delivery is used.';
                }
                field("Per Order one Whs.Shipment"; "BET FN Per Order One Whse Shpt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a single Warehouse Shipment is used per Sales Order.';
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                field("EDI Partner Code"; "BET FN EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("No. of Customer GLN"; "BET FN No Of Customer GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN Participants for this customer.';
                }
            }
            group(Transfer)
            {
                Caption = 'Transfer';
                field("Transfer Customer"; "BET FN Transfer Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer is used as a Transfer Customer.';
                }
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
            }
        }
    }

    actions
    {
        addafter(Contact)
        {
            action("BET FN Condition")
            {
                ApplicationArea = All;
                Caption = 'Condition';
                Tooltip = 'Condition';
                Image = ApplicationWorksheet;
                RunObject = Page "BET FN Supplier Conditions";
                RunPageLink = "Source No." = FIELD("No.");
                RunPageView = SORTING(Type, "Source No.", Code)
                                  WHERE(Type = CONST(Customer));
            }
        }
        addlast("&Customer")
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
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                Tooltip = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "BET FN Customer Structure List";
            }
        }
        addlast(History)
        {
            action("BET FN Customer Block Changelog Entries")
            {
                ApplicationArea = All;
                Caption = 'Customer Block Changelog Entries';
                Tooltip = 'Customer Block Changelog Entries';
                Image = ChangeLog;
                RunObject = Page "BET FN Cust Blk Chglog Entrs";
                RunPageLink = "Customer No." = FIELD("No.");
            }
        }
        addlast(Documents)
        {
            action("BET FN Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Whs. Shipments';
                Tooltip = 'Whs. Shipments';
                Image = Shipment;
                RunObject = Page "Warehouse Shipment List";
                RunPageLink = "BET FN Destination Type" = CONST(Customer),
                                  "BET FN Destination No" = FIELD("No.");
            }
        }
        addlast("Issued Documents")
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("BET FN Posted Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoices';
                    Tooltip = 'Posted Invoices';
                    Image = PostedTaxInvoice;
                    RunObject = Page "Posted Sales Invoices";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipments';
                    Tooltip = 'Posted Whs. Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Whse. Shipment List";
                    RunPageLink = "BET FN Destination Type" = CONST(Customer),
                                      "BET FN Destination No" = FIELD("No.");
                }
                action("BET FN Posted Sales Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipment';
                    Tooltip = 'Posted Sales Shipment';
                    Image = SalesShipment;
                    RunObject = Page "Posted Sales Shipments";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    Tooltip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Sales Credit Memos";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Return Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipt';
                    Tooltip = 'Posted Return Receipt';
                    Image = PostedReturnReceipt;
                    RunObject = Page "Posted Return Receipts";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "External Document No.");
                }
            }
            action("BET FN Sales Order Archive")
            {
                ApplicationArea = All;
                Caption = 'Sales Order Archive';
                Tooltip = 'Sales Order Archive';
                Image = Archive;
                RunObject = Page "Sales Order Archives";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageView = SORTING("Sell-to Customer No.", "No.");
            }
        }
    }
}
