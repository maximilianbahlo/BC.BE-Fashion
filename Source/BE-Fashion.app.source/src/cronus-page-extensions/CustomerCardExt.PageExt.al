/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407696 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("Customer Block Reason Code"; "Customer Block Reason Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies a code, that indicates if a customer is blocked for specific processes.';
            }
            field("Customer Block Reason Descript"; "Customer Block Reason Descript")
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
                field("Is Head Establishment"; "Is Head Establishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Customer is a Head Establishment.';
                }
                field("Is Organization Unit"; "Is Organization Unit")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer is a Organization Unit.';
                }
                field("Is Customer"; "Is Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the record is a Customer.';
                }
                field("Head Establishment"; "Head Establishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Head Establishment No.';
                    Importance = Promoted;
                }
                field("Organization Unit No."; "Organization Unit No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Organization Unit No.';
                }
                field("Branch No."; "Branch No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Branch No.';
                    Importance = Promoted;
                }
                field("Division No."; "Division No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division No.';
                }
            }
        }
        addlast(Invoicing)
        {
            field("Agent No."; "Agent No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Agent No.';
            }
        }
        addfirst(Payments)
        {
            field("Type of Send Invoice"; "Type of Send Invoice")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the invoice is issued.';
            }
            field("Type of Send Cr.Memo"; "Type of Send Cr.Memo")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies how the Cr. Memo is issued.';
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
        addafter("Payment Method Code")
        {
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
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipping Agent Name.';
            }
        }
        addlast(Shipping)
        {
            field("Package List"; "Package List")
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
                field("Agent No.2"; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No. 2.';
                }
                field("Customer Type"; "Customer Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Type.';
                }
                field("Business Type"; "Business Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Business Type.';
                }
                field("Customer Group"; "Customer Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Group.';
                }
                field("Customer Group Description"; "Customer Group Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Group Description.';
                }
                field("Get Invoice from"; "Get Invoice from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of customers where this customer is defined as Bill-to Customer.';
                }
                field("No. of Ship-To-Addresses"; "No. of Ship-To-Addresses")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of of Ship-To-Addresses.';
                }
                field("Def. Ship-To-Address"; "Def. Ship-To-Address")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Ship-To-Address.';
                }
                field("Def. Condition"; "Def. Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Condition.';
                }
                field("Block Order"; "Block Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Sales Orders are blocked.';
                }
                field("No. of  Branches"; "No. of  Branches")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Branches.';
                }
                field(Ring; Ring)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ring.';
                }
                field("Collective Delivery"; "Collective Delivery")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Collective Delivery is used.';
                }
                field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a single Warehouse Shipment is used per Sales Order.';
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("No. of Customer GLN"; "No. of Customer GLN")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of GLN Participants for this customer.';
                }
            }
            group(Transfer)
            {
                Caption = 'Transfer';
                field("Transfer Customer"; "Transfer Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the customer is used as a Transfer Customer.';
                }
                field("Transfer Cust. Location Code"; "Transfer Cust. Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code of the Transfer Customer.';
                    Importance = Promoted;
                }
                field("Transfer Cust. Location Descr."; "Transfer Cust. Location Descr.")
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
            action(Condition)
            {
                ApplicationArea = All;
                Caption = 'Condition';
                Tooltip = 'Condition';
                Image = ApplicationWorksheet;
                RunObject = Page "Supplier Conditions";
                RunPageLink = "Source No." = FIELD("No.");
                RunPageView = SORTING(Type, "Source No.", Code)
                                  WHERE(Type = CONST(Customer));
            }
        }
        addlast("&Customer")
        {
            action("&External Documents")
            {
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
                Image = ExternalDocument;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                    RecordRef_LRR: RecordRef;
                begin
                    // Fashion FDOC
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
            action("Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                Tooltip = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "Customer Structure List";
            }
        }
        addlast(History)
        {
            action("Customer Block Changelog Entries")
            {
                ApplicationArea = All;
                Caption = 'Customer Block Changelog Entries';
                Tooltip = 'Customer Block Changelog Entries';
                Image = ChangeLog;
                RunObject = Page "Cust. Block Changelog Entries";
                RunPageLink = "Customer No." = FIELD("No.");
            }
        }
        addlast(Documents)
        {
            action("Whs. Shipments")
            {
                ApplicationArea = All;
                Caption = 'Whs. Shipments';
                Tooltip = 'Whs. Shipments';
                Image = Shipment;
                RunObject = Page "Warehouse Shipment List";
                RunPageLink = "Destination Type" = CONST(Customer),
                                  "Destination No." = FIELD("No.");
            }
        }
        addlast("Issued Documents")
        {
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("Posted Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoices';
                    Tooltip = 'Posted Invoices';
                    Image = PostedTaxInvoice;
                    RunObject = Page "Posted Sales Invoices";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Whs. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipments';
                    Tooltip = 'Posted Whs. Shipments';
                    Image = PostedShipment;
                    RunObject = Page "Posted Whse. Shipment List";
                    RunPageLink = "Destination Type" = CONST(Customer),
                                      "Destination No." = FIELD("No.");
                }
                action("Posted Sales Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipment';
                    Tooltip = 'Posted Sales Shipment';
                    Image = SalesShipment;
                    RunObject = Page "Posted Sales Shipments";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    Tooltip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = Page "Posted Sales Credit Memos";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Return Receipt")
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
            action("Sales Order Archive")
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
