pageextension 5407696 "Customer Card Ext" extends "Customer Card"
{
    layout
    {
        addafter(Name)
        {
            field("Name 2"; "Name 2")
            {
            }
        }
        addafter(Blocked)
        {
            field("Customer Block Reason Code"; "Customer Block Reason Code")
            {
                ToolTip = 'Specifies a code, that indicates if a customer is blocked for specific processes.';
            }
            field("Customer Block Reason Descript"; "Customer Block Reason Descript")
            {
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
                }
                field("Is Organization Unit"; "Is Organization Unit")
                {
                }
                field("Is Customer"; "Is Customer")
                {
                }
                field("Head Establishment"; "Head Establishment")
                {
                    Importance = Promoted;
                }
                field("Organization Unit No."; "Organization Unit No.")
                {
                }
                field("Branch No."; "Branch No.")
                {
                    Importance = Promoted;
                }
                field("Division No."; "Division No.")
                {
                }
            }
        }
        addlast(Invoicing)
        {
            field("Agent No."; "Agent No.")
            {
            }
        }
        addfirst(Payments)
        {
            field("Type of Send Invoice"; "Type of Send Invoice")
            {
            }
            field("Type of Send Cr.Memo"; "Type of Send Cr.Memo")
            {
            }
        }
        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
            }
        }
        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
            }
        }
        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
            {
            }
        }
        addafter("Shipping Agent Code")
        {
            field("Shipping Agent Name"; "Shipping Agent Name")
            {
            }
        }
        addlast(Shipping)
        {
            field("Package List"; "Package List")
            {
            }
        }
        addafter(PriceAndLineDisc)
        {
            group(BeFashion)
            {
                Caption = 'BE-Fashion';
                field("Agent No.2"; "Agent No.")
                {
                }
                field("Customer Type"; "Customer Type")
                {
                }
                field("Business Type"; "Business Type")
                {
                }
                field("Customer Group"; "Customer Group")
                {
                }
                field("Customer Group Description"; "Customer Group Description")
                {
                }
                field("Get Invoice from"; "Get Invoice from")
                {
                }
                field("No. of Ship-To-Addresses"; "No. of Ship-To-Addresses")
                {
                }
                field("Def. Ship-To-Address"; "Def. Ship-To-Address")
                {
                }
                field("Def. Condition"; "Def. Condition")
                {
                }
                field("Block Order"; "Block Order")
                {
                }
                field("No. of  Branches"; "No. of  Branches")
                {
                }
                field(Ring; Ring)
                {
                }
                field("Collective Delivery"; "Collective Delivery")
                {
                }
                field("Per Order one Whs.Shipment"; "Per Order one Whs.Shipment")
                {
                }
            }
            group(EDI)
            {
                Caption = 'EDI';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("No. of Customer GLN"; "No. of Customer GLN")
                {
                }
            }
            group(Transfer)
            {
                Caption = 'Transfer';
                field("Transfer Customer"; "Transfer Customer")
                {
                }
                field("Transfer Cust. Location Code"; "Transfer Cust. Location Code")
                {
                    Importance = Promoted;
                }
                field("Transfer Cust. Location Descr."; "Transfer Cust. Location Descr.")
                {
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
                Caption = 'Condition';
                Image = ApplicationWorksheet;
                RunObject = Page "Supplier Conditions";
                RunPageLink = "Source No." = FIELD("No.");
                RunPageView = SORTING(Type, "Source No.", Code)
                                  WHERE(Type = CONST(Customer));
            }
        }
        addlast("&Customer")
        {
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
                    // Fashion FDOC ...
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                    // ...Fashion FDOC
                end;
            }
            action("Customer Structure List")
            {
                Caption = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = Page "Customer Structure List";
            }
        }
        addlast(History)
        {
            action("Customer Block Changelog Entries")
            {
                Caption = 'Customer Block Changelog Entries';
                Image = ChangeLog;
                RunObject = Page "Cust. Block Changelog Entries";
                RunPageLink = "Customer No." = FIELD("No.");
            }
        }
        addlast(Documents)
        {
            action("Whs. Shipments")
            {
                Caption = 'Whs. Shipments';
                Image = Shipment;
                RunObject = Page "Warehouse Shipment List";
                RunPageLink = "Destination Type" = CONST(Customer),
                                  "Destination No." = FIELD("No.");
                RunPageView = SORTING("Destination Type", "Destination No.");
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
                    Caption = 'Posted Invoices';
                    RunObject = Page "Posted Sales Invoices";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Whs. Shipments")
                {
                    Caption = 'Posted Whs. Shipments';
                    RunObject = Page "Posted Whse. Shipment List";
                    RunPageLink = "Destination Type" = CONST(Customer),
                                      "Destination No." = FIELD("No.");
                    RunPageView = SORTING("Destination No.", "Destination Type");
                }
                action("Posted Sales Shipment")
                {
                    Caption = 'Posted Sales Shipment';
                    RunObject = Page "Posted Sales Shipments";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Credit Memos")
                {
                    Caption = 'Posted Credit Memos';
                    RunObject = Page "Posted Sales Credit Memos";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "No.");
                }
                action("Posted Return Receipt")
                {
                    Caption = 'Posted Return Receipt';
                    RunObject = Page "Posted Return Receipts";
                    RunPageLink = "Sell-to Customer No." = FIELD("No.");
                    RunPageView = SORTING("Sell-to Customer No.", "External Document No.");
                }
            }
            action("Sales Order Archive")
            {
                Caption = 'Sales Order Archive';
                Image = Archive;
                RunObject = Page "Sales Order Archives";
                RunPageLink = "Sell-to Customer No." = FIELD("No.");
                RunPageView = SORTING("Sell-to Customer No.", "No.");
            }
        }
    }
}
