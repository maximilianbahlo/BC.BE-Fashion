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
            field("BET FN Customer Block Rsn Code"; Rec."BET FN Customer Block Rsn Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies a code, that indicates if a customer is blocked for specific processes.';
            }
            field("BET FN Customer Block Rsn Desc"; Rec."BET FN Customer Block Rsn Desc")
            {
                ApplicationArea = All;
                Importance = Additional;
                ToolTip = 'Specifies the description for the selected block reason code.';
            }
        }
        addlast(General)
        {
            group("BET FN Structure")
            {
                Caption = 'Structure';
                field("BET FN Is Head Establishment"; Rec."BET FN Is Head Establishment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the Customer is a Head Establishment.';
                }
                field("BET FN Is Organization Unit"; Rec."BET FN Is Organization Unit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer is a Organization Unit.';
                }
                field("BET FN Is Customer"; Rec."BET FN Is Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the record is a Customer.';
                }
                field("BET FN Head Establishment No"; Rec."BET FN Head Establishment No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Head Establishment No.';
                    Importance = Promoted;
                }
                field("BET FN Organization Unit No"; Rec."BET FN Organization Unit No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Organization Unit No.';
                }
                field("BET FN Branch No"; Rec."BET FN Branch No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Branch No.';
                    Importance = Promoted;
                }
                field("BET FN Division No"; Rec."BET FN Division No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Division No.';
                }
            }
        }
        addfirst(Payments)
        {
            field("BET FN Type Of Send Invoice"; Rec."BET FN Type Of Send Invoice")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies how the invoice is issued.';
            }
            field("BET FN Type Of Send Cr Memo"; Rec."BET FN Type Of Send Cr Memo")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies how the Cr. Memo is issued.';
            }
        }
        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Terms Description.';
            }
        }
        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Payment Method Description.';
            }
        }
        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipment Method Description.';
            }
        }
        addafter("Shipping Agent Code")
        {
            field("BET FN Shipping Agent Name"; Rec."BET FN Shipping Agent Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Shipping Agent Name.';
            }
        }
        addlast(Shipping)
        {
            field("BET FN Package List"; Rec."BET FN Package List")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Package List.';
            }
        }
        addafter("Combine Shipments")
        {
            field("BET FN Next Combine Doc. Date"; Rec."BET FN Next Combine Doc. Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the next execution time for the Combine Documents function.';
            }
        }
        addafter(Statistics)
        {
            group("BET FN BeFashion")
            {
                Caption = 'BE-terna Fashion';
                field("BET FN Agent No"; Rec."BET FN Agent No")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Agent No.';
                }
                field("BET FN Customer Type"; Rec."BET FN Customer Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Type.';
                }
                field("BET FN Business Type"; Rec."BET FN Business Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Business Type.';
                }
                field("BET FN Customer Group"; Rec."BET FN Customer Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Group.';
                }
                field("BET FN Customer Group Desc"; Rec."BET FN Customer Group Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Customer Group Description.';
                }
                field("BET FN Get Invoice From"; Rec."BET FN Get Invoice From")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of customers where this customer is defined as Bill-to Customer.';
                }
                field("BET FN No Of Ship To Addresses"; Rec."BET FN No Of Ship To Addresses")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of of Ship-To-Addresses.';
                }
                field("BET FN Def Ship To Address"; Rec."BET FN Def Ship To Address")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Ship-To-Address.';
                }
                field("BET FN Def Condition"; Rec."BET FN Def Condition")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default Condition.';
                }
                #region [distribution]
                field("BET FN Block Order"; Rec."BET FN Block Order")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the customer uses block orders.';
                }
                #endregion [distribution]
                field("BET FN No Of Branches"; Rec."BET FN No Of Branches")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of Branches.';
                }
                field("BET FN Ring"; Rec."BET FN Ring")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Ring.';
                }
                field("BET FN Per Order One Whse Shpt"; Rec."BET FN Per Order One Whse Shpt")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a single Warehouse Shipment is used per Sales Order.';
                }
                field(BETFNValueAddedServGrCod; Rec."BET FN Value Added ServGr. Cod")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Value Added Service Group Code.';
                }
            }
            group("BET FN EDI")
            {
                Caption = 'EDI';
                field("BET FN EDI Partner Code"; Rec."BET FN EDI Partner Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("BET FN No Of Customer GLN"; Rec."BET FN No Of Customer GLN")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of GLN Participants for this customer.';
                }
            }
            group("BET FN Transfer")
            {
                Caption = 'Transfer Customer';
                field("BET FN Transfer Customer"; Rec."BET FN Transfer Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the customer is used as a Transfer Customer.';
                }
                field("BET FN Transfer Cust Loc Code"; Rec."BET FN Transfer Cust Loc Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code of the Transfer Customer.';
                    Importance = Promoted;
                }
                field("BET FN Transfer Cust Loc Desc"; Rec."BET FN Transfer Cust Loc Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Description of the Transfer Customer.';
                }
            }
            group("BET FN Shadow Stock")
            {
                Caption = 'Shadow Stock';
                field("BET FN Shadow Loc Customer"; Rec."BET FN Shadow Loc Customer")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location Customer.';
                }
                field("BET FN Shadow Location Code"; Rec."BET FN Shadow Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location Code.';
                }
                field("BET FN Shadow Location Desc"; Rec."BET FN Shadow Location Desc")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Shadow Location Description.';
                }
            }
        }
        addafter("Disable Search by Name")
        {
            field("BET FN Automatic Ext Texts";Rec."BET FN Automatic Ext Texts")
            {
                ApplicationArea = All;
                Importance = Additional;
                Tooltip = 'Specifies whether extended texts should be added automatically.';
            }
        }
    }

    actions
    {
        addafter("Item References")
        {
            action("BET FN AdvancedTexts")
            {
                ApplicationArea = All;
                Caption = 'Advanced Texts';
                ToolTip = 'Advanced Texts';
                Image = Text;

                trigger OnAction()
                var
                    AdvancedTextMgt_LC: Codeunit "BET FN Advanced Text Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    AdvancedTextMgt_LC.EditAdvancedText(RecordRef_LRR, true);
                end;
            }
        }
        addafter(Contact)
        {
            action("BET FN Condition")
            {
                ApplicationArea = All;
                Caption = 'Condition';
                ToolTip = 'Condition';
                Image = ApplicationWorksheet;
                RunObject = page "BET FN Supplier Conditions";
                RunPageLink = "Source No." = field("No.");
                RunPageView = sorting(Type, "Source No.", Code)
                                  where(Type = const(Customer));
            }
            action("BET FN Value Added Services")
            {
                ApplicationArea = All;
                Caption = 'Value Added Services';
                ToolTip = 'Value Added Services';
                Image = ServiceAccessories;

                trigger OnAction()
                var
                    ValueAddedServicesMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
                    RecRef_LRR: RecordRef;
                begin
                    // beterna FD 02.11.2021
                    RecRef_LRR.GetTable(Rec);
                    ValueAddedServicesMgt_LC.EditValueAddedServices(RecRef_LRR, true, true);
                end;
            }
        }
        addlast("&Customer")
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
                    // [fashion-documents]
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
            action("BET FN Customer Structure List")
            {
                ApplicationArea = All;
                Caption = 'Customer Structure List';
                ToolTip = 'Customer Structure List';
                Image = Hierarchy;
                RunObject = page "BET FN Customer Struct List";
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
        addlast(History)
        {
            action("BET FN Customer Block Changelog Entries")
            {
                ApplicationArea = All;
                Caption = 'Customer Block Changelog Entries';
                ToolTip = 'Customer Block Changelog Entries';
                Image = ChangeLog;
                RunObject = page "BET FN Cust Blk Chglog Entrs";
                RunPageLink = "Customer No." = field("No.");
            }
        }
        addlast(Documents)
        {
            action("BET FN Warehouse Shipments")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                ToolTip = 'View the list of ongoing warehouse shipments.';
                Image = Shipment;
                RunObject = page "Warehouse Shipment List";
                RunPageLink = "BET FN Destination Type" = const(Customer),
                                  "BET FN Destination No" = field("No.");
            }
        }
        addlast("Issued Documents")
        {
            group("BET FN Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = PostedOrder;
                action("BET FN Posted Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Invoices';
                    ToolTip = 'Posted Invoices';
                    Image = PostedTaxInvoice;
                    RunObject = page "Posted Sales Invoices";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whs. Shipments';
                    ToolTip = 'Posted Whs. Shipments';
                    Image = PostedShipment;
                    RunObject = page "Posted Whse. Shipment List";
                    RunPageLink = "BET FN Destination Type" = const(Customer),
                                      "BET FN Destination No" = field("No.");
                }
                action("BET FN Posted Sales Shipment")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Shipment';
                    ToolTip = 'Posted Sales Shipment';
                    Image = SalesShipment;
                    RunObject = page "Posted Sales Shipments";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Credit Memos")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Credit Memos';
                    ToolTip = 'Posted Credit Memos';
                    Image = PostedCreditMemo;
                    RunObject = page "Posted Sales Credit Memos";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "No.");
                }
                action("BET FN Posted Return Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Return Receipt';
                    ToolTip = 'Posted Return Receipt';
                    Image = PostedReturnReceipt;
                    RunObject = page "Posted Return Receipts";
                    RunPageLink = "Sell-to Customer No." = field("No.");
                    RunPageView = sorting("Sell-to Customer No.", "External Document No.");
                }
            }
            action("BET FN Sales Order Archive")
            {
                ApplicationArea = All;
                Caption = 'Sales Order Archive';
                ToolTip = 'Sales Order Archive';
                Image = Archive;
                RunObject = page "Sales Order Archives";
                RunPageLink = "Sell-to Customer No." = field("No.");
                RunPageView = sorting("Sell-to Customer No.", "No.");
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN &External Documents_Promoted"; "BET FN &External Documents")
            {
            }
            actionref("BET FN AdvancedTexts_Promoted"; "BET FN AdvancedTexts")
            {
            }
        }
    }
}
